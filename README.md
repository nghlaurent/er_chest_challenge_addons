# ER Chest Challenge — Addons

[🇫🇷 Lire en français](README_FR.md)

A collection of complementary mods for **ELDEN RING — Chest Challenge** on PC. The pack combines gameplay restrictions, in-game map markers and a customizable progress overlay. Each component can be loaded separately, or all three can be used together for a complete Chest Challenge setup.

## Contents

| Component | Version | Purpose |
| --- | --- | --- |
| ER Chest Challenge | V4.19.5 | Enforces the challenge's loot restrictions and adjusts the Wretch starting equipment. |
| ER Chest Markers — Sully / Zoodle | V1.3.4 | Displays chest and boss locations on the in-game map. Choose one variant. |
| ER Overlay | V1.5.0 (modified) | Displays progress, in-game time, attempts, personal best and regional checklists. |

## 1. ER Chest Challenge

The goal is to obtain equipment and loot primarily from treasure chests rather than normal world pickups or enemy rewards. The DLL enforces loot-source restrictions automatically; the overlay and map markers do not enforce these rules.

### Starting a run

- Create a **new Wretch** character: the mod removes its starting weapons and provides **99 Stonesword Keys** at character creation.
- Other starting classes and existing characters are not changed by this starting-equipment patch.
- The supplied DLL does not require a separate `regulation.bin` to apply its starting-equipment changes.

### Gameplay rules

| Allowed / preserved | Blocked |
| --- | --- |
| Standard treasure chests and caravan chests | Items on the ground and corpse loot |
| Merchant purchases | Regular boss and NPC item rewards |
| Crafting and Quick Upgrade | Enemy item drops |
| Torrent, flasks and flask upgrades | Gathering natural materials |
| Fia's blessings and restored Great Runes | Loot from skulls, sprouts and breakable statues |

These are the behaviors documented for V4.19.5. This is a chest-focused ruleset, not a blanket ban on every possible non-chest acquisition; unknown acquisition sources may be allowed. Boss encounters still count toward challenge progress even when their ordinary item rewards are blocked.

## 2. ER Chest Markers

An in-game map companion focused on physical treasure chests and boss encounters, adapted from Map for Goblins.

- **210 tracked chests**, including missable chests and entries identified as Tarnished Edition chests in the supplied tables.
- **207 tracked boss encounters** (165 base game and 42 DLC entries).
- Three chest marker categories: standard, missable and Tarnished Edition.
- The original map-side icon is retained.
- Chest and boss markers disappear as the corresponding chest is collected or boss is defeated.
- Location names and tooltips help identify targets; the map markers do not reveal chest contents.
- Two alternative DLLs are provided: **Sully** and **Zoodle**. Load only one. They are alternative naming builds for the same challenge. The archive does not document the exact naming differences between them.

### Marker configuration

Edit [`mods/er_chest_markers.ini`](mods/er_chest_markers.ini), located next to the selected marker DLL:

```ini
[Markers]
show_chests = true
show_bosses = true
```

| `show_chests` | `show_bosses` | Result |
| --- | --- | --- |
| `true` | `true` | Chests and bosses |
| `true` | `false` | Chests only |
| `false` | `true` | Bosses only |
| `false` | `false` | Neither category |

Restart the game after changing the INI file. Both categories are enabled by default.

## 3. ER Overlay

The ER Overlay included in this pack is a **modified version of [ER Dynamic Overlay v1.5.0](https://github.com/Sully-/ER_DynamicOverlay/tree/main)**, originally developed by Sully and adapted for the ER Chest Challenge. It is not the unmodified upstream release.

The included overlay provides a Chest Challenge HUD and regional checklists using the supplied English and French data tables. It can be useful for tracking a run while playing or streaming.

### HUD metrics

| Metric | Description |
| --- | --- |
| IGT | In-game time. |
| Attempts | Number of attempts tracked by challenge mode. |
| Chests | Chest/check progress, with a maximum displayed. |
| Bosses | Defeated boss progress, with a maximum displayed. |
| PB | Personal best: highest boss count reached within the configured death budget. |

The default challenge mode uses a death budget of **0**, a maximum-score PB based on bosses and a new-game start flag of `100`. This configuration is intended for deathless runs. It can be adjusted in `er_overlay.toml` and the selected layout without changing the loot rules enforced by the challenge DLL.

### Keyboard shortcuts

| Key | Action |
| --- | --- |
| `F6` | Toggle the checks panel. |
| `F7` | Toggle the boss checklist. |
| `F8` | Cycle layout sections. |
| `F9` | Show or hide the entire overlay. |

The default HUD is anchored in the top-right corner; both checklist panels are closed at startup. The supplied English and French layouts currently define the same HUD tiles in their minimalist and extended sections.

### Language and layout

Edit [`overlay/er_overlay.toml`](overlay/er_overlay.toml).

English HUD (default) and English tables:

```toml
layout_file = "layouts/chest_challenge_EN.toml"
boss_locale = "en"
```

French HUD and French tables:

```toml
layout_file = "layouts/chest_challenge_FR.toml"
boss_locale = "fr"
```

Use `boss_locale = "auto"` to follow the Steam game language for the checklist data. The HUD layout is selected independently by `layout_file`. Replace the existing settings rather than adding duplicate TOML keys.

Additional customization is available through the bundled `layout_editor.html`, `layouts/template.toml`, `layouts/` and `assets/icons/`. Open the editor in a web browser and use it to create or adjust layouts.

The data tables contain **210 chest entries** and **207 boss entries** in each language (417 entries combined). They include locations and, where provided, requirements, vanilla rewards or boss information. Vanilla rewards described in the tables are reference information, not a guarantee of loot in a randomized run.

## Installation (Mod Engine 2)

### Requirements

- ELDEN RING on PC (Windows / Steam).
- Mod Engine 2 installed separately. The challenge release was tested with game version **1.17.2** and **Mod Engine 2.1.0.0**. Windows 10 compatibility has not been confirmed separately.
- Use mods offline and back up your saves before starting. Compatibility with other game versions is not guaranteed.

### Setup

1. Extract the archive into a dedicated folder within your Mod Engine 2 installation (for example `ER_Chest_Challenge_Addons/`). Preserve the `mods/` and `overlay/` directories and their contents.
2. Open the Mod Engine 2 configuration used to launch the game (usually `config_eldenring.toml`).
3. Add the desired DLLs to the existing `external_dlls` list under `[modengine]`. The example below loads all three components using the Sully marker variant. Adapt the paths to your actual extraction location.
4. If using the Randomizer, configure `regulation_path` in `overlay/er_overlay.toml` before launching (see [required configuration for randomized chest checks](#required-configuration-for-randomized-chest-checks)).
5. Launch the game through Mod Engine 2. Create a new Wretch for the intended starting setup.

```toml
[modengine]
external_dlls = [
    "ER_Chest_Challenge_Addons/mods/er_chest_challenge_V4.19.5.dll",
    "ER_Chest_Challenge_Addons/mods/er_chest_markers_V1.3.4_Sully.dll",
    "ER_Chest_Challenge_Addons/overlay/er_overlay.dll",
]
```

For Zoodle, replace the Sully DLL path with:

```text
ER_Chest_Challenge_Addons/mods/er_chest_markers_V1.3.4_Zoodle.dll
```

Merge these entries into your existing configuration; do not overwrite unrelated settings or existing required DLLs. You can omit any component you do not need. Keep configuration files, layouts, tables, icons and the extractor in their original relative locations.

> **Important:** the archive also contains older DLLs in `overlay/dll/` (Challenge V4.19.3 and Markers V1.3.2/V1.3.3). Use the newer versions in `mods/` instead. Do not load multiple versions of the same mod or both marker variants. The `overlay/er_overlay.dll` is the HUD itself.

## Randomizer compatibility

The pack is intended to complement the ELDEN RING Item and Enemy Randomizer. ER Chest Markers V1.3.4 was tested with the Randomizer and ER Chest Challenge.

The pack does **not** contain the Randomizer, a seed, a `regulation.bin` or a custom progression preset. Configure chest placement of required progression items in your Randomizer setup to avoid blocking progression under the challenge's loot rules.

### Required configuration for randomized chest checks

> **Required for Randomizer runs:** you must configure `regulation_path` so that ER Overlay tracks chest checks correctly for the current seed. Acquisition flags can change between seeds.

1. Open [`overlay/er_overlay.toml`](overlay/er_overlay.toml).
2. In the `Checks panel` section (before `[challenge]`), find `# regulation_path = "C:/.../ModEngine2/mod/regulation.bin"`.
3. Remove the leading `#` and replace the example path with the path to the **randomized `regulation.bin` actually loaded by the game**. For example:

```toml
regulation_path = "C:/path/to/your/randomizer/regulation.bin"
```

4. Save the TOML file and restart the game through Mod Engine 2.

The overlay can then use the bundled `companion/er_checks_extractor.exe` to resolve the current acquisition flags and write `lot_flags.toml` next to `er_overlay.dll`. The extractor is found automatically if the default folder structure is preserved. An absolute path is recommended; relative paths are resolved from the directory containing `er_overlay.dll`. Leave `regulation_path` empty or omitted only for vanilla tracking.

**For every new seed:** verify that `regulation_path` points to the new seed’s active `regulation.bin`. If the Randomizer overwrites the same file at the same location, the path itself does not need to change. If the file is in a different folder, update the path before launching. The extractor resolves the current acquisition flags automatically; there is no need to edit `lot_flags.toml` manually. Without the correct regulation, chest checks may use incorrect flags or fail to update.

## Archive structure

```text
ER_Chest_Challenge_Addons/
├── README.md
├── README_FR.md
├── mods/
│   ├── er_chest_challenge_V4.19.5.dll
│   ├── er_chest_markers.ini
│   ├── er_chest_markers_V1.3.4_Sully.dll
│   └── er_chest_markers_V1.3.4_Zoodle.dll
└── overlay/
    ├── er_overlay.dll
    ├── er_overlay.toml
    ├── layout_editor.html
    ├── assets/icons/
    ├── companion/             # Check flag extractor and dependencies
    ├── dll/                   # Older DLLs; not needed in the setup above
    ├── layouts/               # English, French and template
    ├── logs/                  # Existing diagnostic logs
    └── tables/
        ├── en/                # bosses.toml, checks.toml
        └── fr/                # bosses.toml, checks.toml
```

## Troubleshooting

- **No markers:** verify the selected marker DLL path, the two INI switches and restart the game.
- **No HUD:** check that `overlay/er_overlay.dll` is loaded and press `F9`. Enable `log_enabled = true` in `er_overlay.toml` to generate `overlay/logs/er_overlay.log`.
- **Incorrect randomized check progress:** verify the `regulation_path` and the extractor files in `overlay/companion/`.
- **Unexpected drops or startup issues:** verify the game version, remove duplicate or obsolete DLL entries and inspect the challenge log (`er_chest_challenge.log`, when generated).
- **Old logs:** the included `overlay/logs/` contains diagnostics from earlier marker builds; these are not evidence of a current-session failure and are not required to run the pack.

## Credits

- **Kurokiiro** — ER Chest Challenge, ER Chest Markers adaptations, Chest Challenge configurations and English/French boss and chest tables.
- **Sully** — original [ER Dynamic Overlay](https://github.com/Sully-/ER_DynamicOverlay/tree/main), v1.5.0, used as the basis for the modified overlay included in this pack.
- **Map for Goblins** — original map-marker foundation.
- **thefifthmatt** — ELDEN RING Item and Enemy Randomizer (external, not included).
- **FromSoftware** — ELDEN RING and its original game assets.

This is an unofficial fan-made mod pack. No affiliation with FromSoftware is implied. Third-party components and assets remain subject to their respective authors' terms; no license file is supplied in this archive.
