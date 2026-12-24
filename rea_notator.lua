-- @description Rea-Notator 5.03: Native Musical Notation & Engraving Suite
-- @author A-intheCode
-- @version 5.03
-- @changelog
--   + v5.03:
--     - Official Rebranding to Rea-Notator: Renamed from REAPER-Notator to Rea-Notator in coordination with Cockos to avoid any confusion about whether it is an independent extension or an official Cockos product — updated across UI, Splash Screen, Settings Banner, JSFX headers, VST3 vendor, PDF/MusicXML metadata, Synthesizer V Bridge scripts, and User Manual, while keeping the iconic golden RN monogram logo and 100% backward compatibility with all existing .rpp projects, settings, shortcuts, and toolbars.
--     - Seamless Transition Entry Script (`rea_notator.lua`): Added clean `rea_notator.lua` primary Action alongside a lightweight compatibility redirect in `reaper_native_notator.lua` so existing ReaPack installations and custom toolbar buttons continue launching seamlessly.
--     - Post-Update Note (Synthesizer V Studio Pro 2): Click 'Update SynthV v2 Bridge Scripts' in the Lyrics panel and run 'Scripts -> Rescan' in Synthesizer V Studio Pro 2 (old bridge files are cleaned up automatically).
--     - Optional Clean Folder Migration (Existing ReaPack Users): ReaPack keeps your existing local folder name (Scripts/REAPER-Notator/) during normal Synchronize packages so existing REAPER actions stay intact. To also switch your local folder to Scripts/Rea-Notator/, remove the legacy repository once in ReaPack -> Manage repositories and import https://raw.githubusercontent.com/A-intheCode/Rea-Notator/main/index.xml — your calibrated delays, overlaps, custom instrument ranges, and Melodic Profiles migrate automatically!
-- @about
--   # Rea-Notator 5.03 (Exclusive Edition)
--   Proprietary native musical notation, score editing, and engraving environment for Cockos REAPER.
--   Requires REAPER v7.0+ (Lua 5.4), ReaImGui v0.10+ (Dear ImGui for REAPER by cfillion) and Reaticulate.
--   Note: Master Acoustic Studio VST3 ('Notator Acoustic Master') is supported on Windows (x64) and macOS (Universal2) only — Linux not supported.
--   Copyright (C) 2026 A-intheCode. All Rights Reserved.
-- @provides
--   [main] reaper_native_notator.lua
--   [nomain] notator_3_core.bin
--   [nomain] Bravura.otf
--   [nomain] patterns.zip
--   [nomain] LICENSE
--   [nomain] README.md
--   [nomain] modules/bin/notator_timer_x64.dll
--   [nomain] data/icons/ReaNotator_UI_Badge_1x.png
--   [nomain] data/icons/ReaNotator_UI_Badge_2x.png
--   [nomain] data/icons/ReaNotator_Settings_Banner_1x.png
--   [nomain] data/icons/ReaNotator_Settings_Banner_2x.png
--   [nomain] data/icons/toolbar_icons/toolbar_rea_notator.png
--   [nomain] data/icons/toolbar_icons/150/toolbar_rea_notator.png
--   [nomain] data/icons/toolbar_icons/200/toolbar_rea_notator.png
--   [data] data/icons/toolbar_icons/toolbar_rea_notator.png > toolbar_icons/toolbar_rea_notator.png
--   [data] data/icons/toolbar_icons/150/toolbar_rea_notator.png > toolbar_icons/150/toolbar_rea_notator.png
--   [data] data/icons/toolbar_icons/200/toolbar_rea_notator.png > toolbar_icons/200/toolbar_rea_notator.png
--   [nomain] effects/notator_auto_divisi_input.jsfx
--   [nomain] effects/notator_audition_router.jsfx
--   [nomain] effects/Notator_Attack_Detector.jsfx
--   [nomain] effects/Notator_Articulation_Delay.jsfx
--   [nomain] effects/Notator_Drum_Scanner.jsfx
--   [nomain] effects/Notator_SynthV_MIDI_Mute.jsfx
--   [nomain] effects/Notator_Acoustic_Master.vst3
--   [nomain] effects/Notator_Acoustic_Master_macOS.zip
--   [nomain] docs/rea_notator_user_manual.pdf
-- @license Proprietary (All Rights Reserved - Copyright (C) 2026 A-intheCode)
--
-- ==============================================================================
-- PROPRIETARY SOFTWARE — ALL RIGHTS RESERVED
-- Copyright (C) 2026 A-intheCode. All Rights Reserved.
--
-- LEGAL NOTICE:
-- This software and its binary core (notator_3_core.bin) are proprietary and
-- confidential. Any copying, reproduction, modification, reverse-engineering,
-- decompilation, decryption, unpacking, redistribution, or commercial sale is
-- strictly prohibited without an express prior written license agreement signed
-- by the author (A-intheCode). See LICENSE for complete terms.
-- ==============================================================================

local _ver_chk = rawget(_G, "__NOTATOR_FORCE_LUA_VERSION") or _VERSION
if _ver_chk ~= "Lua 5.4" then
    local _m = "Rea-Notator 5.03 requires REAPER v7.0 or newer (Lua 5.4).\nDetected Lua runtime: " .. tostring(_ver_chk)
    if reaper and reaper.MB and not rawget(_G, "__NOTATOR_HEADLESS_PRELOAD_ONLY") then
        reaper.MB(_m, "Rea-Notator 5.03 - Unsupported REAPER Version", 0)
        return
    end
    error(_m, 0)
end

local _0x1a = (debug and debug.getinfo and debug.getinfo(1, "S").source:sub(2):gsub("\\", "/")) or ""
local _0x2b = _0x1a:match("(.*/)") or ""
local _ov = rawget(_G, "__NOTATOR_BOOT_OVERRIDE_DIR")
if type(_ov) == "string" and _ov ~= "" then _0x2b = _ov:gsub("\\", "/") end
if _0x2b ~= "" and _0x2b:sub(-1) ~= "/" then _0x2b = _0x2b .. "/" end
rawset(_G, "__NOTATOR_SCRIPT_DIR", _0x2b:gsub("/$", ""))
rawset(_G, "__NOTATOR_ENTRY_FILE", _0x1a)
if reaper and reaper.get_action_context then
    local _ok_c, _, _afn, _asec, _acmd = pcall(reaper.get_action_context)
    if _ok_c then
        if type(_afn) == "string" and _afn ~= "" then rawset(_G, "__NOTATOR_ENTRY_FILE", _afn) end
        if type(_asec) == "number" then rawset(_G, "__NOTATOR_SECTION_ID", _asec) end
        if type(_acmd) == "number" and _acmd > 0 then rawset(_G, "__NOTATOR_CMD_ID", _acmd) end
    end
end

local function _abort(_msg)
    if reaper and reaper.MB and not rawget(_G, "__NOTATOR_HEADLESS_PRELOAD_ONLY") then
        reaper.MB(_msg, "Rea-Notator 5.03 - Integrity Error", 0)
        return nil
    end
    error(_msg, 0)
end

local _fp = rawget(_G, "__NOTATOR_BOOT_OVERRIDE_BIN") or (_0x2b .. "notator_3_core.bin")
local _fh = io.open(_fp, "rb")
if not _fh then
    return _abort("Rea-Notator 5.03 Core Binary ('notator_3_core.bin') is missing!\nPlease synchronize or reinstall via ReaPack.")
end
local _raw = _fh:read("*a")
_fh:close()
if not _raw or #_raw < 80 or _raw:sub(1, 4) ~= "RN30" then
    return _abort("Corrupted or invalid Rea-Notator 5.03 core binary.")
end

local _u, _p, _sb_fn = string.unpack, string.pack, string.byte
local _, _cv, _cf, _sa, _sb, _s2o, _s2e, _m2a, _m2b, _vo, _vma, _vmb = _u("<c4I4I4I8I8I4I4I8I8I4I8I8", _raw, 1)
if _cv ~= 400 or _s2e < 8 or (_s2e & 7) ~= 0 or _s2o > _s2e or (72 + _s2e) >= #_raw or ((#_raw - 72 - _s2e) & 7) ~= 0 then
    return _abort("Corrupted or incompatible Rea-Notator 5.03 core binary (v" .. tostring(_cv) .. ").")
end

local _k1, _k2 = (function(_h) local _z=(_h~_h); return ((function()local _w1t={43,132,51,114,7,188,123,87,16,117,186,131,17,205,22,185,214,202,13,242,92,169,200,27,196,205,98,86,218,35,1,227};local _w1b={};for _i=1,32 do _w1b[_i]=string.char(_w1t[_i]~((145+(_i-1)*161)&255)) end;local _a,_b,_c,_d=string.unpack("<I8I8I8I8",table.concat(_w1b));return ((((_a<<8)|(_a>>56))~_b)+_c)~((_d<<46)|(_d>>18))end)())~_z, ((function()local _w2t={168,18,141,101,168,62,23,165,168,24,146,251,193,63,88,209,140,184,221,156,19,59,66,137,112,175,231,150,59,224,109,120};local _w2b={};for _i=1,32 do _w2b[_i]=string.char(_w2t[_i]~((46+(_i-1)*111)&255)) end;local _a,_b,_c,_d=string.unpack("<I8I8I8I8",table.concat(_w2b));return ((((_a<<33)|(_a>>31))~_b)+_c)~((_d<<22)|(_d>>42))end)())~_z end)(_sa ~ _sb)
local _mb = _raw:sub(1, 36) .. _raw:sub(73, 72 + _s2e)
local _v0, _v1, _v2, _v3 = _k1 ~ 0x736F6D6570736575, _k2 ~ 0x646F72616E646F6D, _k1 ~ 0x6C7967656E657261, _k2 ~ 0x7465646279746573
local _ml, _mp = #_mb, 1
local _mlim = _ml - 7
while _mp <= _mlim do
    local _w; _w, _mp = _u("<I8", _mb, _mp)
    _v3 = _v3 ~ _w
    for _ = 1, 2 do
        _v0 = _v0 + _v1; _v1 = ((_v1 << 13) | (_v1 >> 51)) ~ _v0; _v0 = (_v0 << 32) | (_v0 >> 32)
        _v2 = _v2 + _v3; _v3 = ((_v3 << 16) | (_v3 >> 48)) ~ _v2
        _v0 = _v0 + _v3; _v3 = ((_v3 << 21) | (_v3 >> 43)) ~ _v0
        _v2 = _v2 + _v1; _v1 = ((_v1 << 17) | (_v1 >> 47)) ~ _v2; _v2 = (_v2 << 32) | (_v2 >> 32)
    end
    _v0 = _v0 ~ _w
end
local _rem = _ml - _mp + 1
local _tb = (_ml & 255) << 56
for _i = 0, _rem - 1 do _tb = _tb | (_sb_fn(_mb, _mp + _i) << (8 * _i)) end
_v3 = _v3 ~ _tb
for _ = 1, 2 do
    _v0 = _v0 + _v1; _v1 = ((_v1 << 13) | (_v1 >> 51)) ~ _v0; _v0 = (_v0 << 32) | (_v0 >> 32)
    _v2 = _v2 + _v3; _v3 = ((_v3 << 16) | (_v3 >> 48)) ~ _v2
    _v0 = _v0 + _v3; _v3 = ((_v3 << 21) | (_v3 >> 43)) ~ _v0
    _v2 = _v2 + _v1; _v1 = ((_v1 << 17) | (_v1 >> 47)) ~ _v2; _v2 = (_v2 << 32) | (_v2 >> 32)
end
_v0 = _v0 ~ _tb
_v3 = _v3 ~ _ml
for _ = 1, 2 do
    _v0 = _v0 + _v1; _v1 = ((_v1 << 13) | (_v1 >> 51)) ~ _v0; _v0 = (_v0 << 32) | (_v0 >> 32)
    _v2 = _v2 + _v3; _v3 = ((_v3 << 16) | (_v3 >> 48)) ~ _v2
    _v0 = _v0 + _v3; _v3 = ((_v3 << 21) | (_v3 >> 43)) ~ _v0
    _v2 = _v2 + _v1; _v1 = ((_v1 << 17) | (_v1 >> 47)) ~ _v2; _v2 = (_v2 << 32) | (_v2 >> 32)
end
_v0 = _v0 ~ _ml
_v1 = _v1 ~ 0xEE
for _ = 1, 4 do
    _v0 = _v0 + _v1; _v1 = ((_v1 << 13) | (_v1 >> 51)) ~ _v0; _v0 = (_v0 << 32) | (_v0 >> 32)
    _v2 = _v2 + _v3; _v3 = ((_v3 << 16) | (_v3 >> 48)) ~ _v2
    _v0 = _v0 + _v3; _v3 = ((_v3 << 21) | (_v3 >> 43)) ~ _v0
    _v2 = _v2 + _v1; _v1 = ((_v1 << 17) | (_v1 >> 47)) ~ _v2; _v2 = (_v2 << 32) | (_v2 >> 32)
end
local _cma = _v0 ~ _v1 ~ _v2 ~ _v3
_v1 = _v1 ~ 0xDD
for _ = 1, 4 do
    _v0 = _v0 + _v1; _v1 = ((_v1 << 13) | (_v1 >> 51)) ~ _v0; _v0 = (_v0 << 32) | (_v0 >> 32)
    _v2 = _v2 + _v3; _v3 = ((_v3 << 16) | (_v3 >> 48)) ~ _v2
    _v0 = _v0 + _v3; _v3 = ((_v3 << 21) | (_v3 >> 43)) ~ _v0
    _v2 = _v2 + _v1; _v1 = ((_v1 << 17) | (_v1 >> 47)) ~ _v2; _v2 = (_v2 << 32) | (_v2 >> 32)
end
local _cmb = _v0 ~ _v1 ~ _v2 ~ _v3
_mb = nil
if _cma ~= _m2a or _cmb ~= _m2b then
    return _abort("Integrity verification failed for Rea-Notator 5.03 core binary.\nPlease synchronize or reinstall via ReaPack.")
end

local _s1, _s2 = _k1 ~ _sa ~ 0x6A09E667F3BCC908, _k2 ~ _sb ~ 0xBB67AE8584CAA73B
for _ = 1, 4 do
    _s1 = _s1 + 0x9E3779B97F4A7C15
    _s2 = ((_s2 << 17) | (_s2 >> 47)) ~ _s1
    _s1 = ((_s1 << 29) | (_s1 >> 35)) + _s2
end
local _o2, _j2, _q2, _e2 = {}, 1, 73, 72 + _s2e
while _q2 <= _e2 - 7 do
    local _c; _c, _q2 = _u("<I8", _raw, _q2)
    _s1 = _s1 + 0x9E3779B97F4A7C15
    _s2 = ((_s2 << 13) | (_s2 >> 51)) ~ _s1
    local _z = _s1 ~ _s2
    _z = (_z ~ (_z >> 30)) * 0xBF58476D1CE4E5B9
    _z = (_z ~ (_z >> 27)) * 0x94D049BB133111EB
    _o2[_j2] = _p("<I8", _c ~ (_z ~ (_z >> 31))); _j2 = _j2 + 1
    _s1 = _s1 ~ ((_c >> 19) | (_c << 45))
    _s2 = (_s2 + _c) ~ ((_s1 << 7) | (_s1 >> 57))
end
local _bc2 = table.concat(_o2):sub(1, _s2o)
_o2 = nil
if _bc2:sub(1, 4) ~= "\x1bLua" then
    return _abort("Core binary Stage-2 signature verification failed.")
end
local _fn2, _er2 = load(_bc2, "=rn", "b")
_bc2 = nil
if not _fn2 then
    return _abort("Core binary Stage-2 load failed: " .. tostring(_er2))
end
return _fn2(_raw, _0x2b, _sa, _sb, _s2e, _vo, _vma, _vmb)
