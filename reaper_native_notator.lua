-- @description Rea-Notator 5.05 (Compatibility Redirect -> rea_notator.lua)
-- @author A-intheCode
-- @version 5.05
-- @noindex
-- Deprecated compatibility redirect to `rea_notator.lua`.
-- Kept temporarily so existing ReaPack installations, custom toolbar buttons,
-- keyboard shortcuts, and the v5.01 auto-updater continue launching Rea-Notator seamlessly.

local _src = (debug and debug.getinfo and debug.getinfo(1, "S").source:sub(2):gsub("\\", "/")) or ""
local _dir = _src:match("(.*/)") or ""
local _target = _dir .. "rea_notator.lua"
if _dir ~= "" then
    rawset(_G, "__NOTATOR_SCRIPT_DIR", _dir:gsub("/$", ""))
end
rawset(_G, "__NOTATOR_ENTRY_FILE", _target)
return dofile(_target)
