-- @description REAPER Notator 5.0: Native Musical Notation & Engraving Suite
-- @author A-intheCode
-- @version 5.0
-- @changelog
--   + v5.0:
--     - Print Designer & Pure-Lua Vector PDF 1.4 Publishing (Ctrl+P): Complete 4-zone WYSIWYG orchestral score & part publisher (.rn editions, OS fonts, 36 vector score symbols, classical ornaments, multi-measure rests, combined parts, batch PDF export & default-open Annotations panel) + Guitar & Bass TAB / Fretboard Engraving (auto-detection, 1-click TAB toggles & Staff-Handle Inspector).
--     - GPU-Cached Stereo Audio Waveforms & Studio Track Bouncing: Hardware GPU texture tile-cached audio tracks (View Wave, Auto Stereo L/R & Mono, 3px default, fades, clipping, spectral peaks & cross-platform fallback) + 1-click Bounce Selected / All Tracks with persistent Include Track FX, Pre-Fader, Include Master FX & Add to Project controls.
--     - Piano Roll Alt + Drag Direct Velocity Scaling: Hold Alt and drag any note to scale velocity directly with an in-note horizontal bar, live delta readout & synchronized temporary 3-stop velocity coloring across Piano Roll, Velocity Lane & Score Canvas.
--     - Smart Undo Coalescing, Select to End Preservation & Atomic Delete: Rapid pitch/grid/duration nudges coalesce into 1 Undo step, Select to End multi-selections (including playback halos) survive Ctrl+Z, and deleting mixed selections executes in 1 atomic Undo block.
--     - Workflow Polish & Refreshed v5.0 Illustrated User Manual: Added Shift+K shortcut for Key & Time Signatures, taller default Track Delay Modal, and a fully refreshed 47-figure PDF User Manual.
-- @about
--   # REAPER Notator 5.0 (Exclusive Edition)
--   Proprietary native musical notation, score editing, and engraving environment for Cockos REAPER.
--   Requires REAPER v7.0+ (Lua 5.4), ReaImGui v0.10+ (Dear ImGui for REAPER by cfillion) and Reaticulate.
--   Note: Master Acoustic Studio VST3 ('Notator Acoustic Master') is supported on Windows (x64) and macOS (Universal2) only — Linux not supported.
--   Copyright (C) 2026 A-intheCode. All Rights Reserved.
-- @provides
--   [nomain] notator_3_core.bin
--   [nomain] Bravura.otf
--   [nomain] patterns.zip
--   [nomain] LICENSE
--   [nomain] README.md
--   [nomain] modules/bin/notator_timer_x64.dll
--   [nomain] data/icons/ReaperNotator_UI_Badge_1x.png
--   [nomain] data/icons/ReaperNotator_UI_Badge_2x.png
--   [nomain] data/icons/ReaperNotator_Settings_Banner_1x.png
--   [nomain] data/icons/ReaperNotator_Settings_Banner_2x.png
--   [nomain] data/icons/toolbar_icons/toolbar_reaper_notator.png
--   [nomain] data/icons/toolbar_icons/150/toolbar_reaper_notator.png
--   [nomain] data/icons/toolbar_icons/200/toolbar_reaper_notator.png
--   [data] data/icons/toolbar_icons/toolbar_reaper_notator.png > toolbar_icons/toolbar_reaper_notator.png
--   [data] data/icons/toolbar_icons/150/toolbar_reaper_notator.png > toolbar_icons/150/toolbar_reaper_notator.png
--   [data] data/icons/toolbar_icons/200/toolbar_reaper_notator.png > toolbar_icons/200/toolbar_reaper_notator.png
--   [nomain] effects/notator_auto_divisi_input.jsfx
--   [nomain] effects/notator_audition_router.jsfx
--   [nomain] effects/Notator_Attack_Detector.jsfx
--   [nomain] effects/Notator_Articulation_Delay.jsfx
--   [nomain] effects/Notator_Drum_Scanner.jsfx
--   [nomain] effects/Notator_SynthV_MIDI_Mute.jsfx
--   [nomain] effects/Notator_Acoustic_Master.vst3
--   [nomain] effects/Notator_Acoustic_Master_macOS.zip
--   [nomain] docs/reaper_notator_user_manual.pdf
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
    local _m = "REAPER Notator 5.0 requires REAPER v7.0 or newer (Lua 5.4).\nDetected Lua runtime: " .. tostring(_ver_chk)
    if reaper and reaper.MB and not rawget(_G, "__NOTATOR_HEADLESS_PRELOAD_ONLY") then
        reaper.MB(_m, "REAPER Notator 5.0 - Unsupported REAPER Version", 0)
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
        reaper.MB(_msg, "REAPER Notator 5.0 - Integrity Error", 0)
        return nil
    end
    error(_msg, 0)
end

local _fp = rawget(_G, "__NOTATOR_BOOT_OVERRIDE_BIN") or (_0x2b .. "notator_3_core.bin")
local _fh = io.open(_fp, "rb")
if not _fh then
    return _abort("REAPER Notator 5.0 Core Binary ('notator_3_core.bin') is missing!\nPlease synchronize or reinstall via ReaPack.")
end
local _raw = _fh:read("*a")
_fh:close()
if not _raw or #_raw < 80 or _raw:sub(1, 4) ~= "RN30" then
    return _abort("Corrupted or invalid REAPER Notator 5.0 core binary.")
end

local _u, _p, _sb_fn = string.unpack, string.pack, string.byte
local _, _cv, _cf, _sa, _sb, _s2o, _s2e, _m2a, _m2b, _vo, _vma, _vmb = _u("<c4I4I4I8I8I4I4I8I8I4I8I8", _raw, 1)
if _cv ~= 400 or _s2e < 8 or (_s2e & 7) ~= 0 or _s2o > _s2e or (72 + _s2e) >= #_raw or ((#_raw - 72 - _s2e) & 7) ~= 0 then
    return _abort("Corrupted or incompatible REAPER Notator 5.0 core binary (v" .. tostring(_cv) .. ").")
end

local _k1, _k2 = (function(_h) local _z=(_h~_h); return ((function()local _w1t={115,107,251,174,108,133,37,66,13,202,7,206,147,97,16,35,62,102,77,213,95,242,228,98,236,109,7,172,108,23,80,156};local _w1b={};for _i=1,32 do _w1b[_i]=string.char(_w1t[_i]~((220+(_i-1)*161)&255)) end;local _a,_b,_c,_d=string.unpack("<I8I8I8I8",table.concat(_w1b));return ((((_a<<46)|(_a>>18))~_b)+_c)~((_d<<35)|(_d>>29))end)())~_z, ((function()local _w2t={6,60,157,190,53,245,101,16,199,105,113,123,150,30,22,67,69,40,58,15,14,5,240,115,98,14,219,252,116,9,12,172};local _w2b={};for _i=1,32 do _w2b[_i]=string.char(_w2t[_i]~((222+(_i-1)*217)&255)) end;local _a,_b,_c,_d=string.unpack("<I8I8I8I8",table.concat(_w2b));return ((((_a<<35)|(_a>>29))~_b)+_c)~((_d<<29)|(_d>>35))end)())~_z end)(_sa ~ _sb)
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
    return _abort("Integrity verification failed for REAPER Notator 5.0 core binary.\nPlease synchronize or reinstall via ReaPack.")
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
