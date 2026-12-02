# Changelog

## [58.1] - 2026-12-03

### Changes
- Add release.bat and release.sh automated release scripts
- Replace GitHub Actions workflows with unified release.yml
- Add one-click build.bat script for Release x64
- Update README with upstream changelog, GPLv2 notice, and vibe-coded disclaimer
- Add Player Stats Editor submenu
- Change default main menu hotkey from F4 to F5
- Add Slow Motion On Aiming feature to Weapons menu
- Add No Recoil feature to Weapons menu
- Changelog:
- Make failed DB migrations retry instead of silently marking themselves done, and add a recovery tool for downgrading past a schema change
- Update paintmenu.cpp
- Auto-load all three Mansion exteriors regardless of visiting, and fix Load Online Map never actually reverting
- Document three more findings from live testing in KNOWN_ISSUES.md
