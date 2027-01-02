# Rea-Notator 5.10 (Exclusive Release)

[![License: Proprietary](https://img.shields.io/badge/License-Proprietary%20(All%20Rights%20Reserved)-red.svg)](LICENSE)
[![Version: 5.10](https://img.shields.io/badge/Version-5.10-gold.svg)](#)
[![REAPER](https://img.shields.io/badge/REAPER-v7.0+-orange.svg)](https://www.reaper.fm/)
[![ReaImGui](https://img.shields.io/badge/ReaImGui-v0.10%2B%20Required-brightgreen.svg)](https://github.com/cfillion/reaimgui)
[![Reaticulate](https://img.shields.io/badge/Reaticulate-Required-blueviolet.svg)](https://reaticulate.com/)

> **Rea-Notator 5.10** is a native, professional music notation, score editing, and engraving suite built directly for Cockos REAPER using ReaImGui and standard SMuFL vector glyphs.

> [!NOTE]
> **Platform Compatibility — Master Acoustic Studio (`Notator Acoustic Master` VST3):**
> - **Rea-Notator 5.10 (Score Editing, Engraving, Playback & Recording)** runs natively across **Windows, macOS, and Linux** (`REAPER v7.0+`, `ReaImGui v0.10+`, `Reaticulate`).
> - The built-in **Master Acoustic Studio (`Notator Acoustic Master` 64-bit VST3)** works **exclusively on Windows (x64) and macOS Universal2 (Intel & Apple Silicon)**. **Linux is not supported** (on Linux, the Mastering button in the Tools drawer is greyed out with the tooltip `"Linux not supported"`).

---

## What's New in v5.10

- **Harmonic Adapt (Fit Notes to Target Harmony), Keyboard Navigation, Piano Roll Stencil Quick-Switch & Preview/Validator Polish (v5.10):**
  - **New `🎯 Harmonic Adapt (Fit to Harmony)...` Tool (Tools Drawer):** Adapts selected notes (1 or multiple tracks simultaneously) inside their exact `Bar X – Bar Y` frame to the real sounding tonal harmony of user-chosen target instruments (tracking modulations, chromatic mediants, slash inversions & passage-context bass pedals). Includes Viterbi contour preservation, 6 musical modes (*Balanced*, *Consonant Smooth*, *Chord Tones Only*, *Lyrical 3rds & 6ths*, *Open 5ths & Roots*, *Counterpoint*), a release-committed **Minor ↔ Major Harmonic Color Bias** slider (`-100%`..`+100%`) + 1-click presets, Visual MIDI Roll Diff Preview, Spacebar live audition, drift-free Snapshot Apply, 1-click Revert & full EN / DE / FR localization.
  - **Keyboard Grid Cursor, `Alt+Arrows` Audition & Staff/Layer Switching:** Move the empty Edit Cursor left/right along the active grid with plain Arrow keys (Select/Draw/Step); step between existing notes with `Alt + Left/Right` for live Audio Preview with key-repeat & dual Canvas/Piano Roll centering; switch staves & Piano Roll editable/stencil layers with `Ctrl + Alt + Up/Down` (even with Layer Lock ON).
  - **Piano Roll Stencil Quick-Switch (`F + Left-Click`) & Centered Auto-Scroll:** Hold `F` (customizable) and click any background stencil note to switch that instrument to the editable foreground without vertical jump (with Step-Input hover protection); selecting notes in Piano Roll with Auto-Scroll ON centers the note horizontally and vertically in the Score Canvas (Smooth & Page views).
  - **Natural Audio Preview Decay, Unified Red Validator & Hairpin Fix:** Auditioned notes ring out naturally with full reverb/decay tails without early cutoff; Score Validator warnings use consistent Red highlights (distinct from yellow selection), and stuck yellow Hairpin highlights are resolved.

- **Fix Playback (Selective & Global) & Last Resort Ornament Purge Hotfix (v5.09):**
  - Fixed `Fix of Last Resort` to completely purge all Ornament articulations (`Trills tr~~~`, `Stem Tremolos 1/2/3/Buzz Z`, `Turns`, `Mordents`, `Double-Stroke`, and `Down-Bow`/`Up-Bow`), losslessly restoring every host note's full original duration, velocity, and mute state and re-blending bowing curves.
  - Added a 3-way scope selector (`Selected Item` / `Whole Track` / `Entire Project`) directly inside the `Fix of Last Resort` modal (plus right-click access on `Fix Playback (Global)`), fixing the scope bug where Global Last Resort previously purged only the selected item.
  - Protected Tier-1 Reaticulate ornament PCs (`NOTATOR_ORN_PC`) during standard `Fix Playback` and added idempotent bank-switch ornament reconciliation (Tier 1 ↔ Tier 2).

- **Trill & Ornament Move / Drag / Copy-Paste Hotfix (v5.08):**
  - Trill spans (`tr~~~`) now move automatically with horizontal and cross-track MIDI item moves in REAPER Arrange (including 0% overlap) as well as note moves, and can be dragged directly in the Score Canvas (body move across notes/staves + dual start/end resize handles with grid snap or `Shift` free drag).
  - Fixed post-item-move ornament removal/toggling (PPQ-based owner discovery), mouse note dragging (same-staff & cross-staff / `Ctrl+Drag`), adjacent-staff transfer, and Copy/Cut/Paste (`Ctrl+C`/`X`/`V`) across Trills, Stem Tremolos (`1`/`2`/`3`/`Buzz Z`), Turns, Mordents, Double-Stroke, and Bowing (`Down-Bow`/`Up-Bow`).

- **Tier-2 Trill & Ornament Note Truncation Hotfix (v5.07):**
  - Rebuilt Tier-2 Dual-Reality MIDI realization across Trills (`tr~~~`), Stem Tremolos (`1`/`2`/`3` & Buzz `Z`), Mordents, Double-Stroke, and Turns with strict **zero-overlap** MIDI streams so REAPER's `MIDI_Sort()` never shortens host notes to 32nd notes + rests or collides with Step #0.
  - Persists exact original duration, velocity, and mute state in `NOTATOR_ORN_HOST`, automatically **auto-heals** legacy saved `.rpp` projects, and keeps delete / duration / transpose / move operations 100% synchronized with zero orphaned steps.

- **New "Write Chords" Input Mode (v5.06):**
  - Added a dedicated **`🔤 Write Chords`** input mode in the Left Sidebar (directly below **Circle of Fifths**) for typing chord symbols directly on any staff — even on empty tracks without existing MIDI clips — to generate clef- and Grand-Staff-aware MIDI chords snapped to the active Grid with live Audio Preview and 1-step Undo.
  - Supports triads, 7ths, extensions, alterations (`Amaj7`, `F#m7b5`, `Dm9`, `G7sus4`, `C6/9`), slash chords (`Amaj7/E`), German `H`, Unicode `♯`/`♭`/`Δ`/`ø`/`°`, and space-separated progressions (`Amaj7 F#m7 Bm7 E7`) with `Enter` / `Tab` / `Shift+Tab` / `Esc` workflow.
  - Renamed the top chord-transposition lane to **`🎵 Transpose Chords`** and matched toolbar vector icon brightness & stroke weights to the UI font palette.

- **Missing Icon Hotfix for Mac OS (v5.05)**

- **UpdateModal ImGui ID Conflict Fix & Hardened Auto-Update Relauncher (v5.04):**
  - Eliminated Lua ternary button traps in `UpdateModal` (`##SyncAndRestartNotatorBtn`), `HumanizeModal`, `ScaleModal`, and `MidiEditorDrawer` so action buttons render cleanly once per frame with zero duplicate ImGui ID conflicts.
  - Added live session tracking (`IS_RUNNING_SESSION`) and validated top-level window detection (`JS_Window_FindTop`) so the ReaPack auto-update helper waits cleanly for Rea-Notator to exit before syncing, relaunches promptly after synchronous ReaPack runs, and never triggers REAPER's *"ReaScript task control: script is running in background"* popup.

- **Official Rebranding to Rea-Notator (v5.03):**
  - Renamed from REAPER-Notator to **Rea-Notator** in coordination with Cockos to avoid any confusion about whether it is an independent extension or an official Cockos product — updated across the entire UI, Splash Screen, Settings Banner, JSFX headers, VST3 vendor (`Notator Acoustic Master`), PDF/MusicXML export metadata, Synthesizer V Studio Pro 2 Bridge scripts (`ReaNotator_Bridge_Panel.lua` / `ReaNotator_Sync_Action.lua`), and the illustrated PDF User Manual.
  - Keeps the signature golden **RN** monogram logo and **100% backward compatibility** with all existing `.rpp` projects, settings, keyboard shortcuts, and custom toolbars (via the new `rea_notator.lua` primary script + temporary compatibility redirect in `reaper_native_notator.lua`).
  - **Synthesizer V Studio Pro 2 users:** Click **Update SynthV v2 Bridge Scripts** in the Lyrics panel and run **Scripts → Rescan** inside Synthesizer V Studio Pro 2 (legacy bridge script files are cleaned up automatically).

> [!TIP]
> **Existing ReaPack Users — Local Folder Name (`Scripts/REAPER-Notator/` vs. `Scripts/Rea-Notator/`):**
> - **Automatic Update Works Out of the Box:** ReaPack stores each repository's local folder name in its own `reapack.ini` and intentionally does **not** rename existing folders during `Synchronize packages` so none of your existing REAPER Actions, shortcuts, or toolbar buttons break. Your installation updates seamlessly to **Rea-Notator v5.10**.
> - **Optional Clean Folder Rename:** If you also want your local Scripts folder to be cleanly named `Scripts/Rea-Notator/`, open **Extensions → ReaPack → Manage repositories...**, remove the old repository once, and re-import `https://raw.githubusercontent.com/A-intheCode/Rea-Notator/main/index.xml`. On first launch from `Scripts/Rea-Notator/`, Rea-Notator **automatically migrates** all your calibrated negative delays (`articulation_delays.json`), articulation overlaps (`articulation_overlaps.json`), custom instrument ranges (`instrument_ranges.json`), and saved `MelodicProfiles` with zero data loss!
- **Signal-Green Update Badge & Race-Free Zero-Overhead Update Detection (v5.01):** Restored high-visibility Signal Green styling (Dark & Light UI contrast-safe) on the TopBar update button & Update Modal button, and hardened startup/manual update polling with complete `</index>` / `</html>` verification so the green update badge activates immediately (~0.35 s) with strictly 0% idle background overhead.
- **Print Designer & Vector PDF 1.4 Publishing, Guitar TAB Engraving, GPU Audio Waveforms, Studio Track Bouncing, Piano Roll `Alt + Drag` Velocity & Smart Undo (v5.0 — Major Release):**
  - **Print Designer & Pure-Lua Vector PDF 1.4 Publishing (`Ctrl+P`):** Full 4-zone WYSIWYG orchestral score & part publisher with `.rn` editions, OS font embedding, 36 vector orchestral symbols, classical ornaments & Askenfelt string bowing, multi-measure rests, combined parts, batch PDF export, default-open **Annotations** panel, and **Guitar & Bass TAB / Fretboard Engraving** (auto-detection, 1-click `TAB` toggles & Staff-Handle Inspector).
  - **GPU-Cached Stereo Audio Waveforms & Studio Track Bouncing:** Hardware GPU texture tile-cached audio tracks (`👁 View Wave`, Auto Stereo L/R & Mono, 3 px default, fade-in/out curves, clipping, spectral peaks & cross-platform software fallback) + 1-click **Bounce Selected / All Tracks** with persistent `Include Track FX`, `Pre-Fader`, `Include Master FX` & `Add to Project` checkboxes.
  - **Piano Roll `Alt + Drag` Direct Velocity Scaling & Temporary Velocity Coloring:** Hold `Alt` and drag any note to scale velocity directly with an in-note horizontal bar, live delta readout & synchronized 3-stop velocity coloring across Piano Roll, Velocity Lane & Score Canvas.
  - **Smart Undo Coalescing, `Select to End` Preservation & Atomic Delete:** Rapid pitch/grid/duration nudges coalesce into 1 Undo step, `Select to End` selections (including playback halos) survive `Ctrl+Z`, and deleting mixed selections executes in 1 atomic Undo block.
  - **Workflow Polish & Refreshed v5.0 Illustrated User Manual (47 High-Res Figures):** Added `Shift+K` shortcut for Key & Time Signatures, taller default Track Delay Modal, and a fully refreshed 47-figure PDF User Manual.
- **Major Performance Improvement (Synthesizer V Pro Bridge v21, Negative Delay JSFX v2.0 & Zero-Scan Playback), Instrument Name-Match Playable Ranges & Live Performance Profiler HUD (v4.1.2):**
  - **Major Performance Improvement:** Zero-Scan pure playback across Score Canvas, Piano Roll, Lyrics & Synthesizer V Pro Bridge (v21 playback pause guard), compact-queue `Notator_Articulation_Delay.jsfx` v2.0 & O(log K) playback timeline eliminating articulation-switch micro-stutters.
  - **Track-Name Match Instrument Playable Ranges:** Automatic instrument detection by REAPER track name (62 built-in orchestral, choir & guitar instruments + Custom Instruments in `data/instrument_ranges.json`) with optional Difficult (Yellow) & Unplayable (Red) warnings across Score Canvas & Piano Roll.
  - **Live Performance Profiler HUD:** Opt-in always-on-top HUD (**Settings → Performance**) showing live FPS, Notator Lua vs. REAPER/VSTi frame times (`ms`) and 3-second spike peaks (0% overhead when off).
  - **Important after updating:** Restart REAPER once to load the updated Negative Delay JSFX v2.0, and click **Update SynthV v2 Bridge Scripts** + **Scripts → Rescan** inside Synthesizer V Studio Pro 2.
- **Synthesizer V Studio 2 Pro Synchronization & SATB Voice-Assignment Hotfix (v4.1.1):** Fixed Synthesizer V Studio 2 Pro synchronization mechanics (Bridge v20) to prevent incorrect SATB voice assignments and keep MIDI items mirrored 1:1 per track.
- **Synthesizer V Studio 2 Pro Single-Instance SATB Choir Hub, Multi-Out Audio, Color-Coded Lyrics Panel, Audio Bounce & Lyric Lane Marquee Copy/Paste (v4.1 — Major Release):**
  - **Single-Instance SATB Choir Hub (`Bridge v18`) & 1-Click SATB Creator (`🎼 + Create SATB Choir`)**: Run entire multi-voice choirs inside **ONE** shared Synthesizer V Studio 2 Pro VST3i instance (shared AI Voicebank RAM, unified thread pool, Zero-ReRender 1:1 per-item clips, REAPER Mute/Solo → SynthV `TrackMixer` sync, crash-proof 1-click project migration, strict Elaine Gould **SATB** track sorting, Link/Unlink, and automatic missing-plugin guard).
  - **Optional Multi-Out Audio Routing (`🔊 Multi-Out Audio -> Choir Tracks`, up to 16 Stereo Pairs / 32ch)**: Automatically expands Hub channels, configures 1:1 VST3i output pins, disables Hub Master Send, and routes audio-only (`MIDI = None`, zero feedback loop) back onto each REAPER choir track for per-voice EQ, Reverb, Compressor, Pan & Volume! *(One-time setting in Synthesizer V Studio 2 Pro: **`Settings → Audio & MIDI → Plugin Channel Layout → Track Combined`**.)*
  - **Redesigned Color-Coded Collapsible Lyrics Panel (+15% Wider)**: 5 distinct color-coded collapsible sub-panels (*Amber* `Text & Notes`, *Royal Blue* `Lyric Lane`, *Deep Violet* `Synthesizer V Pro v2 Sync` [open by default], *Emerald Teal* `Single-Instance Choir Hub`, *Burnt Orange* `Bounce SynthV -> Audio`) with `▼`/`▶` Expand/Collapse All & persistent state.
  - **Bounce SynthV -> Audio & RAM/CPU Sleep/Wake Saver**: Single-item & batch exact-length stereo audio bouncing (Stereo Hub auto-solo & Multi-Out direct post-FX), Auto-Mute MIDI & SynthV clip, 1-click Unmute for non-destructive re-editing, Auto-Offline & manual Sleep/Wake controls.
  - **Lyric Lane Marquee Selection & Syllable Copy/Cut/Paste**: Drag-marquee directly on the Lyric Lane to select syllables without touching melody notes (`Ctrl+C`/`Ctrl+X`/`Delete`), then click any slot in the Lyric Lane and press **`Ctrl+V`** to reuse entire verses sequentially on the same track, across choir voices (e.g. Soprano → Alto/Tenor/Bass), or across multiple staves at once.
  - **Updated Illustrated User Manual (PDF)**: Comprehensive documentation and 4 new high-resolution screenshots (including Dreamtonics Synthesizer V Studio 2 Pro v2.3.1 Bridge Update `Scripts → Rescan` & Multi-Out `Track Combined` setup guides). *(Important: click **✓ Update SynthV v2 Bridge Scripts** in the Lyrics panel and run **Scripts → Rescan** inside Synthesizer V Studio 2 Pro after updating!)*
- **View Controls Stability Fix for Mouse Navigation (v4.0.5)**
- **Hotfix (v4.0.4)**
- **Automated Drum Map Key Scanner (`Sound 1..X`), Global Input Hotkey Isolation, Mute Notes & Dynamics/Validator Fixes (v4.0.3):**
  - **Automated Drum Map Key Scanner (`🔍 Auto-Scan Active Drum Keys`)**: Built directly into the **🥁 Drum Map Manager** with sample-accurate `Notator_Drum_Scanner.jsfx`. Automatically probes MIDI keys (`0–127` or `Drums 24–96`), detects every sounding VSTi key while waiting for long crashes/clashes/gongs to fully decay (up to 12 s with live dB readout & -56 dB hysteresis), supports optional **🔇 Silent Scan**, customizable prefix/channel & **Keep existing**, automatically hides General MIDI defaults on unmapped keys, jumps Piano Roll straight to `Sound 1`, and restores 100% of all project tracks' Arm/Monitor/Input states on completion or cancel.
  - **Global Text-Input, Popup & Modal Hotkey Isolation**: Strictly blocks `Delete`/`Backspace` and all notation shortcuts whenever typing inside Piano Roll Stencils search, Drum Map Manager, or any text/number field, popup, or modal—preventing accidental note deletion.
  - **Native Mute / Unmute Selected Notes & Custom `Muted Notes` Color**: Mute/unmute selected notes (including tied chains) natively via right-click across Score Canvas & Piano Roll while keeping them visible & editable, with a dedicated `Muted Notes` color picker in **Settings → Appearance & Colors**.
  - **Dynamics-to-End, Hairpin Anchoring & Validator Courtesy Hints**: Single dynamics hold CC1/CC11 through item end & across subsequent items, hairpins anchor cleanly to the active running dynamic, consecutive same-direction hairpins (`< <`, `> >`) are supported, and repeated courtesy dynamics appear as amber hints instead of red errors.
- **Optional Reaticulate Userbanks Included Under `data/userbanks/` (v4.0.2):** Includes 60 standalone, opt-in `.reabank` userbank templates under `data/userbanks/` for free personal use (not auto-linked—simply copy any desired bank into your own `Reaticulate.reabank`): **Spitfire Audio Abbey Road Orchestra Core** (Strings: 1st & 2nd Violins, Violas, Cellos, Basses; Woodwinds: Flutes, Oboes, Clarinets, Bassoons; Percussion: Low, High & Metal Percussions) and **Abbey Road One** (Brass: Thematic Horns, Thematic Trumpets), all mapped for **Middle C = C4** (standard MIDI note keyswitches starting at `C-1` / MIDI `0`).
- **Stability Updates, Synthesizer V Studio Pro 2 Overwrite Protection & MIDI Playback Mute, TAB String/Fret Menu & Smooth Line AA Fix (v4.0.1):** Fixed Synthesizer V Studio Pro 2 lyric/note overwrite & accidental delete errors (strict protection + 3-choice confirmation modal + 1-click Import Notes & Lyrics from SynthV), added automatic track MIDI playback mute (`Notator_SynthV_MIDI_Mute.jsfx`) so SynthV tracks never double-trigger while score notes stay visible & lyric-bindable, added right-click `🎸 String / Fret Assignment` for TAB tracks, and fixed permanent global persistence for `Smooth Line Anti-Aliasing (AA)`. **Important:** After updating, click **Scripts → Rescan** inside Synthesizer V Studio Pro 2 to activate the updated v11 bridge scripts.
- **Critical Fix — Negative Delay Scanning Save Error, Automatic Self-Healing & Bottom Bar Access (v4.0):** Calibrated articulation delays and manual overrides now save exclusively in Rea-Notator's own `data/articulation_delays.json` (right next to `data/articulation_overlaps.json`, protected from ReaPack overwrites), backed by automatic Self-Healing (`🔧 Heal DB`) that repairs mismatched metadata, removes phantom articulations from other banks, blocks cross-instrument `.rpp` snapshot pollution, and recovers corrupt JSON files. Added **`⏱ Negative Delay Settings`** directly in the Bottom Bar between `🎼 MusicXML...` and `⚙ Settings & Shortcuts`, **`📂 Open Folder`**, and 1-click **`💾 Save to Active Articulation (JSON)`**.
- **Interactive Percussion Drum Map, Inline Yellow Rename & `.txt` Manager (v3.3.9):** Percussion Clef staves now show MIDI note numbers beside Piano Keys (`C2`, `C3`, `D3`, ...) and custom drum names in a wider, drag-resizable sidebar (`136–380 px`, default `210 px`) with GM fallback suppression. Double-click any key row to highlight it yellow and rename inline (`Enter`/`Tab`/`Shift+Tab`), or open the parent-centered, multilingual (EN / DE / FR) **🥁 Drum Map Manager** to load, search, save, 1-click update, rename, and delete standard REAPER `MIDINoteNames/*.txt` maps.
- **Score Validator & Strict Live Note Collision Prevention (v3.3.8):** Opt-in Score Validator (0% CPU overhead when OFF) with TopBar toggle, right-side jump-to-issue drawer, full red bar-overflow shading in both Score Canvas and Piano Roll, redundant/conflicting dynamics & implausible hairpin detection with 1-click auto-fixes, and real-time collision checking & prevention that strictly blocks colliding pitch/move/resize/drop edits across all voices/items while lighting up blocking noteheads, stems, and Piano Roll bars bright pulsing red.
- **Dynamics Multi-Selection, Group Move & Lossless Copy/Paste + Core Stability Fixes:** `Ctrl`/`Shift+Click` or marquee-select dynamic marks (`f`, `ff`, `p`), hairpins (`<`, `>`), and dynamic texts (`cresc.`, `dim.`) together, move or nudge the whole group in sync, and copy/paste (`Ctrl+C`/`Ctrl+V`, including Filter Selection) with 100% hairpin preservation. Also resolves Tempo Map resets across restarts, Slur/Unslur stuck legato labels, crushed hairpin resizing, and ReaPack-proof Negative Delay persistence.
- **Integration of UI Scaling Options for Laptops (`50%–200%`), Scalable Splash Screen & Parent-Centered Modals:** Razor-sharp global interface scaling in **Settings → General Settings** (dynamic ReaImGui v0.10+ DirectWrite/FreeType vector fonts, 5% slider with jitter-free release-commit, 1-click presets `50%/65%/75%/85%/100%/125%/150%/200%`, and live 15.6" laptop-fit readout so all Top & Bottom Bar buttons fit without horizontal scrolling while Score Canvas & Piano Roll zoom stay independent). Includes frame-1 Splash Screen scaling and guaranteed parent-window modal centering across multi-monitor setups.
- **EdgeCase StaffPad MusicXML Import Fix & Unified Tie Consolidation:** Consolidates standard MusicXML `<tie>`/`<tied>` chains (cross-bar, syncopated & multi-bar) into single continuous MIDI notes—so Piano Roll, Velocity Lane & selection display unified sustained notes while Score Canvas auto-generates bar ties (with `<tied type="continue"/>`, cross-staff/`<backup>` resolution & tuplet-tie grid protection).
- **Flicker-Free Startup Splash Screen & Incremental Pattern Scan:** Launches immediately (`< 20 ms`) with the crisp 1:1 Multi-DPI **REA-NOTATOR** logo banner, real-time progress bar (`0%–100%`), and EN / DE / FR live status text while performing staged core decryption, Bravura font setup, and non-blocking incremental indexing of all 1,500 orchestral patterns—with zero artificial delay.
- **High-DPI 1:1 Logo Branding & Native REAPER Toolbar Icons:** Crisp DPI-matched `ImGui_ImageSet` (`1x / 1.25x / 1.5x / 2x`) logo badge in the Top Bar, centered hero logo banner with version badge above all Settings sections, and native 3-state (`100% / 150% / 200%`) REAPER toolbar icon spritesheets (`toolbar_rea_notator.png`).
- **Tempo Drawer Fractional-BPM Fix & `🔄 Sync to REAPER Tempo Map`:** Fixes Lua 5.4 float-to-integer crashes on fractional-BPM projects (with a global `I18nService` integer input guard) and adds 1-click syncing of Notator tempo markings back to REAPER's master tempo envelope.
- **Articulation Played Duration Overlap (%) (`🔗 Articulation Overlap (%)` & Piano Roll `🔗%`):** Select any articulation used on the active track from a live dropdown, dial in a percentage (`0%–100%`) so each note's played tail reaches that exact percentage into the following note (**0% score or MusicXML change**, **0 same-pitch collisions**), and auto-save all percentages to `data/articulation_overlaps.json`.
- **Piano Roll `⌒ Leg` & Persistent Score Tools Sections:** Added `⌒ Leg` (`Make Notes Legato`) right between `🎲 Hum` and `🔗%` in the Piano Roll toolbar, organized the 3 note filters into a dedicated `🔍 Filters` tab in Score Tools, and persisted open/collapsed states across all 7 Score Tools sections (with full EN / DE / FR localization).
- **1-Click Update & Auto-Restart (`🔄 Update & Restart Rea-Notator`):** Automatically runs ReaPack `Synchronize packages` (`_REAPACK_SYNC`), saves & closes Rea-Notator cleanly, and relaunches into the newly installed version once finished—paired with a dedicated `📦 ReaPack Browser` button and a compact latest-version-only changelog box.
- **Dual-Reality Played Durations & Humanizer (`🎲 Hum`):** `Shift+Drag` left/right note edges for early-attack Pre-Roll and Legato Tail Ghost-Halos with **0% impact** on engraved notation or MusicXML exports.
- **Fast Grid Editing (`✏`, `✂` & Heal/Glue Brush):** **Draw-Hold-Drag** auto-lengthens notes on the grid, **Grid Razor (`✂`)** slices notes/chords along grid or tuplet lines, and **Heal / Glue Brush** unites adjacent same-pitch notes while keeping 100% of the first note's properties.
- **Scale Check (`Out-of-Scale Red`) & Live Harmony Pill:** Real-time validation across Percussion Clef immunity, the active Chord Track, and Key Signatures—synchronized between Score Canvas and Piano Roll.
- **Percussion Drum Map Sidebar:** Automatically displays custom REAPER track note names and General MIDI / orchestral percussion names on Percussion Clef staves.
- **Multi-Track Stencils, Layer Lock & Smart-Lock:** Overlay reference tracks as semi-transparent background ghosts (`👁`) and protect score tracks from accidental raw edits in REAPER's external MIDI editor.
- **Top Bar `👁 View` & `🎨` Note Coloring Menus:** Consolidated visibility toggles (including switchable **Sub-Beat Rests `1/8 & 1/16`**) plus a dedicated note coloring dropdown.

---

## Installation via ReaPack

1. Ensure you have **ReaPack** installed in REAPER ([reapack.com](https://reapack.com/)).
2. Install the required dependencies in ReaPack (`Extensions` → `ReaPack` → `Browse packages...`):
   - **ReaImGui v0.10+** (**required** — `v0.10.0` or newer from ReaTeam Extensions via ReaPack)
   - **Reaticulate** (**required** — install via ReaPack or import repository `https://reaticulate.com/index.xml`)
3. In REAPER, go to `Extensions` → `ReaPack` → `Import a repository...` and enter:
   ```text
   https://raw.githubusercontent.com/A-intheCode/Rea-Notator/main/index.xml
   ```
4. Open `Extensions` → `ReaPack` → `Browse packages...`, search for `Rea-Notator 5.10`, right-click → **Install**, and click **Apply**.
5. Run `Script: rea_notator.lua` from the REAPER Actions list (`?`).

---

## Documentation

- 📖 **[Official User Manual & Function Reference (v5.10 PDF)](docs/rea_notator_user_manual.pdf)**

---

## License & Legal Notice (Closed Source — All Rights Reserved)

**Copyright © 2026 A-intheCode. All Rights Reserved.**

This repository distributes the compiled/encrypted binary release of **Rea-Notator 5.10**. This software is **proprietary and closed-source** (not open-source). See the [LICENSE](LICENSE) file for the full binding End-User License Agreement.

> [!CAUTION]
> **Strict Legal Notice (EN):**  
> Any copying, reproduction, modification, reverse-engineering, decompilation, decryption, unpacking, distribution, redistribution, sublicensing, or commercial sale of **Rea-Notator 5.10** (in whole or in part) is **strictly prohibited** without an express prior written license agreement signed by the author (**A-intheCode**). Nothing in this notice restricts the standard platform rights granted under GitHub Terms of Service Section D.5 (viewing and cloning/forking within GitHub for personal inspection), which convey zero right to modify, decrypt, redistribute, or reuse the software outside this Agreement.
>
> **Strikter Rechtlicher Hinweis (DE):**  
> Sämtliches Kopieren, Vervielfältigen, Modifizieren, Reverse-Engineering, Dekompilieren, Entschlüsseln, Entpacken, Weiterverbreiten, Unterlizenzieren oder Verkaufen von **Rea-Notator 5.10** (ganz oder teilweise) ist ohne ausdrückliche vorherige schriftliche Lizenzvereinbarung mit dem Autor (**A-intheCode**) **strikt untersagt**. Alle Rechte vorbehalten.
