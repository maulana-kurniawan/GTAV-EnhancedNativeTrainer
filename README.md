# GTA V Enhanced Native Trainer (Modified Fork)

> [!WARNING]
> **Vibe-Coded Program — Use at Your Own Risk**
>
> The modifications in this fork were developed as a **vibe-coded program** (**Assisted with Gemini 4 Neon (Extra High)**). While the binary compiles cleanly and includes runtime safety checks, changes have not been audited or tested to the same standard as upstream releases. Back up your GTA V save files and `ent.db` before using, and **do not use in GTA Online**.
>
> Per the **GNU General Public License v2.0** ([LICENSE.md](LICENSE.md), Sections 11–12), this program is distributed **"AS IS" WITHOUT WARRANTY OF ANY KIND**.

## Upstream Attribution & GPLv2 Compliance

- **Upstream repository:** [FIying-Scotsman/GTAV-EnhancedNativeTrainer](https://github.com/FIying-Scotsman/GTAV-EnhancedNativeTrainer) (branched from commit `cc30a4f5`, 2026-10-01), itself derived from [gtav-ent/GTAV-EnhancedNativeTrainer](https://github.com/gtav-ent/GTAV-EnhancedNativeTrainer) and Alexander Blade's Script Hook V SDK sample.
- **License:** [GNU General Public License v2.0 (GPLv2)](LICENSE.md). All modifications in this fork remain licensed under GPLv2, complete corresponding source code is included in this repository, and all modified source/config files carry dated modification notices in accordance with GPLv2 Section 2(a).
- **Development disclosure:** Fork modifications were **Assisted with Gemini 4 Neon (Extra High)**.

## Changes from Upstream (`2026-12-01`)

1. **Default Main Menu Hotkey Changed (`F4` -> `F5`)**
   - Changed the default `toggle_main_menu` key from `VK_F4` to `VK_F5` in both the compiled default (`EnhancedNativeTrainer/src/io/config_io.cpp`) and the bundled configuration template (`EnhancedNativeTrainer/Documents/ent-config.xml`).
   - *Note:* If you already have an existing `Enhanced Native Trainer\ent-config.xml` in your GTA V directory, update `toggle_main_menu` to `VK_F5` (or replace it with the updated `ent-config.xml`) so the old file doesn't override the new default.

2. **Weapons -> No Recoil** (`EnhancedNativeTrainer/src/features/weapons.h`, `weapons.cpp`, `fuel.h`, `fuel.cpp`, `script.cpp`)
   - Added a **No Recoil** toggle under **Weapons** (`WeaponMenu.NoRecoil`), persisted in `ent.db` and reset by **Reset All Settings**.
   - Resolves the player's active `CPedWeaponManager -> CWeaponInfo` via the dual-game (Legacy & Enhanced) entity address resolver (`get_entity_address`) with runtime memory-accessibility (`VirtualQuery`) and native anchor validation (`NameHash`, `ModelHash`, `ClipSize`, `TimeBetweenShots`, `WeaponRange`), zeroing recoil bloom (`RecoilAccuracyMax`) and third/first-person camera recoil shake (`RecoilShakeHash`, `RecoilShakeHashFirstPerson`, `RecoilShakeAmplitude`), with a native `CAMERA::STOP_GAMEPLAY_CAM_SHAKING` fallback while firing.
   - Saves original values per weapon and automatically restores them when toggled off, on **Reset All Settings**, or when the trainer unloads (`ScriptTidyUp`).

3. **Weapons -> Slow Motion On Aiming** (`EnhancedNativeTrainer/src/features/weapons.h`, `weapons.cpp`, `time.cpp`)
   - Added a **Slow Motion On Aiming** toggle (`WeaponMenu.SlowMotionOnAiming`) and **Slow Motion On Aiming Speed** selector (`0.1x`–`0.9x`, default `0.3x`, `WeaponMenu.SlowMotionOnAimingSpeed`) under **Weapons**, persisted in `ent.db`.
   - Integrated into the centralized timescale loop in `time.cpp` with a 250 ms smooth quadratic ramp, supporting free-aim, controller aim-assist lock-on, first-person ADS, sniper scope, and vehicle weapons while ignoring unarmed/melee/cutscenes/pause menu, and cleanly restoring `1.0x` speed on aim release.
   - Also fixed `time.cpp`'s existing aiming timescale tick-overflow and frame-1 reset edge cases so it stays compatible with **Time -> Time Settings -> Game Speed While Aiming**.

4. **Player -> Stats Editor** (`EnhancedNativeTrainer/src/features/script.h`, `script.cpp`)
   - Added a **Stats Editor** submenu under **Player Options** (`MainMenu.StatsEditor`) supporting:
     - **Character** selector (`Current Character`, `Michael`, `Franklin`, `Trevor`) with live stat readout.
     - **Max All Stats** (sets all 8 ability stats of the selected character to `100%`).
     - **Max All Characters' Stats** (sets all 8 ability stats for Michael, Franklin, and Trevor to `100%`).
     - **Reset All Stats (0%)** (resets all 8 ability stats of the selected character to `0%`).
     - **Max Single Stat** submenu (one-click `100%` for any individual stat).
     - Individual per-stat sliders (`0%`–`100%` in `5%` steps, wrapping) for **Special Ability**, **Stamina**, **Shooting**, **Strength**, **Stealth**, **Flying**, **Driving**, and **Lung Capacity**.

---

## Original Upstream README

GTA V PC Enhanced Native Trainer, building on Alexander Blade's original sample.

**Looking for a download? Click [here](https://www.gta5-mods.com/scripts/enhanced-native-trainer-zemanez-and-others) for the latest release.**

## Highlights

- **Addon weapon support** — weapons added by 3rd-party addon packs (not just Rockstar's own DLC weapons) are discovered automatically and get full Equip/Ammo/Tint support, no hardcoding required.
- **Addon/custom vehicle support** — the vehicle lists are built from whatever's actually loaded in-game, so addon vehicles show up alongside vanilla ones.
- **Full MK2 weapon tint support** — correct primary tint counts/labels (8 for standard weapons, up to 32 for MK2) plus the MK2 livery/camo colour menu.
- **Configurable controller binds** and a **self-translating menu system** — see the docs below.

## Requirements

- **Microsoft Visual C++ Redistributable (x64)** — the trainer depends on it (`VCRUNTIME140.dll`, `VCRUNTIME140_1.dll`, `MSVCP140.dll`). Most PCs already have this installed since a large number of games and mods require it, but if the trainer fails to load, install it directly from Microsoft: **[aka.ms/vs/17/release/vc_redist.x64.exe](https://aka.ms/vs/17/release/vc_redist.x64.exe)** (official evergreen link - always resolves to the latest supported version). Don't rely on a third-party site for this file.

However, before doing anything, please familiarise yourself with [the trainer's wiki](https://github.com/gtav-ent/GTAV-EnhancedNativeTrainer/wiki).

Feel free to raise [issues](https://github.com/FIying-Scotsman/GTAV-EnhancedNativeTrainer/issues).

## Documentation

### For players

- **[Translations](translation.md)** — how the `translation.ini` file works, how to translate the trainer's menus into another language, and notes on non-ASCII/character-encoding support.
- **[Controller Binds](controller-binds.md)** — how to rebind controller actions in `ent-config.xml`, and whether older configs with plain numeric button IDs still work.
- **[Vehicle Preview Images](vehicle-previews.md)** — add or replace a vehicle's spawner preview image yourself, no code changes needed.
- **[Known Issues & Limitations](KNOWN_ISSUES.md)** — worth a check before filing a new issue, in case it's already a known bug or expected behaviour.

### For contributors

- **[Contributing](CONTRIBUTING.md)** — a practical guide to adding new menu options and features: the menu framework, the translation system, and build configuration notes (including how to reduce/revert the build's size-vs-speed tradeoffs).
- **[Scaleform and native gotchas](scaleform-and-native-gotchas.md)** — undocumented GTA V native behavior found the hard way, including `DRAW_SCALEFORM_MOVIE`'s positioning quirks and why MK2 weapon ammo needs a real reload to update.
- **[License](LICENSE.md)** — full GPL license terms (see the TL;DR below for the short version).

**TL;DR LICENSE REMINDER FOR DEVELOPERS:** You can do [almost anything](LICENSE.md) you like with this code, including trying to sell it and not giving us credit for the work, but if you release something based on it, you need to make your code open source too. That's what the GPL means. If you don't manage to do this, I will come after you in a deeply tedious fashion.
