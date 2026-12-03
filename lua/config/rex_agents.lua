-- AI agents (claude, codex, ...) in Rex floating panes instead of Neovim's :terminal.
--
-- Inside :terminal an agent is invisible to Rex: the tab only says "Neovim".
-- In its own Rex pane the agent's status (working / waiting for you / done)
-- shows on the tab, in Activity (Cmd+.) and in notifications.
--
-- toggle(name, command): first call opens a floating pane over this Neovim,
-- next calls minimize it / bring it back. The pane is found by its label
-- (`name`) among the floating layers of the Rex window this Neovim is in.
-- Inside the pane, Ctrl+\ hides it (bound in ~/.config/rex/init.lua).

local M = {}

local FLAVOR = "com.superlogical.terminal.shell"
local BOUNDS = { 0.05, 0.05, 0.9, 0.9 }

function M.available()
  return vim.env.REX_BLOCK ~= nil and vim.env.REX_BLOCK ~= "" and vim.fn.executable("rex") == 1
end

local function rex(args)
  local cmd = vim.list_extend({ "rex" }, args)
  local res = vim.system(cmd, { text = true, timeout = 5000 }):wait()
  if res.code ~= 0 then
    local msg = vim.trim((res.stderr or "") ~= "" and res.stderr or (res.stdout or ""))
    return nil, msg ~= "" and msg or ("rex exited with code " .. res.code)
  end
  if res.stdout == nil or vim.trim(res.stdout) == "" then
    return {}
  end
  local ok, data = pcall(vim.json.decode, res.stdout)
  if not ok then
    return nil, "cannot parse rex output: " .. tostring(data)
  end
  return data
end

local function api(method, args)
  return rex({ "api", "call", "-s", vim.env.REX_BLOCK, method, vim.json.encode(args) })
end

-- Returns the Rex window that holds this Neovim, and the floating layer labelled `name` in it.
local function find(name)
  local view, err = rex({ "session", "inspect", vim.env.REX_BLOCK, "--json" })
  if not view then
    return nil, nil, err
  end
  for _, w in ipairs(view.windows or {}) do
    local mine, found = false, nil
    for _, layer in ipairs(w.layers or {}) do
      for _, b in ipairs(layer.blocks or {}) do
        if b.block_id == vim.env.REX_BLOCK then
          mine = true
        end
        if layer.kind == "floating" and b.label == name then
          found = found or layer
        end
      end
    end
    if mine then
      return w, found
    end
  end
  return nil, nil, "this Neovim's pane was not found in the Rex session"
end

-- name: pane label, e.g. "claude"; command: argv list; env: optional table of variables.
function M.toggle(name, command, env)
  local window, layer, err = find(name)
  if not window then
    vim.notify("rex: " .. tostring(err), vim.log.levels.ERROR)
    return
  end

  if layer then
    local state = layer.state == "minimized" and "normal" or "minimized"
    local _, e = api("session.set_layer_state", {
      layer_id = layer.layer_id,
      state = state,
      focus = state == "normal" or nil,
    })
    if e then
      vim.notify("rex: " .. e, vim.log.levels.ERROR)
    end
    return
  end

  local options = { cwd = vim.fn.getcwd(), command = command }
  if env and next(env) then
    options.env = env
  end
  local _, e = api("session.new_layer", {
    window_id = window.window_id,
    bounds = BOUNDS,
    focus = true,
    layout = { block = { flavor = FLAVOR, label = name, options = options } },
  })
  if e then
    vim.notify("rex: " .. e, vim.log.levels.ERROR)
  end
end

return M
