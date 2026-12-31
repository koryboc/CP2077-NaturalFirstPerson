# Natural First Person

When you look down in first person, the game mostly shows you a pair of feet. This mod moves and tilts the camera a bit, roughly the way your head moves when you look down, so you actually see V's chest, stomach, hands and legs. It is written in [REDscript](https://github.com/jac3km4/redscript), does not need **Cyber Engine Tweaks**, and all settings are in the [Mod Settings](https://github.com/jackhumbert/mod_settings) menu.

---

## Why another Immersive First Person?

I used [Immersive First Person](https://www.nexusmods.com/cyberpunk2077/mods/2675) for years and was happy with it. Its author put a lot of work into it and I have real respect for that, so none of this is meant as a dig. A few things just always bothered me.

It runs on **Cyber Engine Tweaks**, which I never thought was the right home for a mod that moves the camera every single frame. Now it also needs [RED4ext](https://github.com/WopsS/RED4ext), as far as I know only for the height option, which I doubt many people use. Because of that, everyone has to wait for a mod update after each game patch. And I always wanted more settings.

So I wrote my own from scratch. Nothing was carried over from the original. The head model, the way the game's own camera movement gets measured and replaced, free look, the weapon handling and the settings all work differently. It is pure [REDscript](https://github.com/jac3km4/redscript) and needs nothing else. [Mod Settings](https://github.com/jackhumbert/mod_settings), [ArchiveXL](https://github.com/psiberx/cp2077-archive-xl), [Input Loader](https://github.com/jackhumbert/cyberpunk2077-input-loader) and [Codeware](https://github.com/psiberx/cp2077-codeware) are optional. Since it only relies on the game's own scripting, a game patch is much less likely to break it.

> **Do not use it together with [Immersive First Person](https://www.nexusmods.com/cyberpunk2077/mods/2675) or similar mods. Remove them before installing this one.**

## Features

- The mod only kicks in when you look down far on purpose, from 40 degrees by default. The rest of the time it leaves the camera to the game.
- Looking down nods the head around the neck instead of only turning the camera, and the eyes reach a little further down. Crouching bends a bit more. All of it can be tuned in the settings.
- The game itself pushes the camera forward when you look down, more so at a high FOV. I measured how much at FOV 70 to 120, and the mod accounts for it, so the view moves smoothly at any FOV. The defaults work well from about 50 to 130. Outside that range you may have to adjust a few head model settings to avoid clipping, since the defaults can't cover every FOV.
- When you draw a weapon, the camera goes straight back to the game, so aiming isn't affected. Holster it and the body view fades back in. You can keep the body view with ranged or melee weapons in the settings.
- While running, the view moves slightly forward so you don't look into the body.
- In scenes, vehicles, on ladders, while swimming, during takedowns, when you control a camera or device, in third person from mods that use their own camera, and in a few other situations, the mod leaves the camera alone. Menus and photo mode pause it.
- Free look lets you turn your head without turning your body (see [Free look](#free-look)).
- When you switch the mod off, it hands the camera back right away and does nothing until you switch it on again.

## Usage

Install it and look down. The body view needs nothing else. With [Mod Settings](https://github.com/jackhumbert/mod_settings) installed, all settings are under **Mod Settings > Natural First Person** and take effect right away. Without it, the mod uses the values from your last save made with Mod Settings, or the defaults. The hotkeys need [Input Loader](https://github.com/jackhumbert/cyberpunk2077-input-loader).

### Free look

Free look is off by default, so you need [Mod Settings](https://github.com/jackhumbert/mod_settings) to turn it on and [Input Loader](https://github.com/jackhumbert/cyberpunk2077-input-loader) for its hotkey. Turn it on under **Mod Settings > Natural First Person > Free Look**, then hold mouse button 4 and move the mouse or right stick.

The head turns around the neck, so the view shifts a little to the side, just like when you turn your own head. Without a weapon you can turn up to 90° to each side, with a weapon 60°. The further you turn, the less you can look up or down, and near the limit the movement slows down instead of stopping hard. Let go of the key and the head turns back. A left click stops it immediately. With a weapon drawn the camera only rotates, unless the body view is on for that weapon. While free look is active, mouse and stick only move the head, V's body stays where it is.

### Hotkeys

| Action | Default | Setting |
| --- | --- | --- |
| Toggle mod on/off | Delete | **General**, only while **Enabled** is on |
| Free look (hold) | Mouse button 4 | **Free Look**, only while **Free Look** is on |
| Show or hide the Debug HUD | End | **Debug**, only while **Debug Hotkey** is on |

All of them need [Input Loader](https://github.com/jackhumbert/cyberpunk2077-input-loader). Each key sits next to the switch it belongs to under **Mod Settings > Natural First Person**. The toggle doesn't touch the **Enabled** setting, and the Debug HUD key doesn't touch the **Debug HUD** setting.

### Settings

**Mod Settings > Natural First Person**:

| General | Default |
| --- | --- |
| Enabled | on |
| Toggle Mod | Delete |
| Fix Camera Drift | off |

| Head Model | Default |
| --- | --- |
| Eyes Ahead Of Neck | 0.05 meters |
| Eyes Ahead Of Neck While Walking | 0.15 meters |
| Eyes Above Neck | 0.07 meters |
| Eyes Above Neck While Walking | 0.15 meters |
| Head Height | 0 meters |
| Head Share Of Looking Down | 40 percent |
| Chin Tuck | 0.02 meters |
| Chin Tuck While Crouching | 0.18 meters |
| Chin Tuck While Crouch Walking | 0.15 meters |
| Chin Tuck While Running | 0 meters |
| Look Reach | 8 degrees |
| Crouch Bend | 125 percent |

| Head Model With Weapon | Default |
| --- | --- |
| Eyes Above Neck | 0.12 meters |
| Head Height | 0.04 meters |
| Head Share Of Looking Down | 100 percent |
| Chin Tuck While Crouching | 0.05 meters |
| Chin Tuck While Crouch Walking | 0.02 meters |
| Look Reach | 12 degrees |

| Body View | Default |
| --- | --- |
| Start Angle | 40 degrees |
| While Crouching | on |
| While Sprinting | on |
| In The Air | off |
| Landing Delay | 0.3 seconds |
| Landing Fade | 0.2 seconds |
| Vehicle Exit Delay | 0.6 seconds |
| Vehicle Exit Fade | 0.15 seconds |
| With Scanner Open | on |
| With Ranged Weapon | off |
| &nbsp;&nbsp;&nbsp;&nbsp;While Aiming | off |
| With Melee Weapon | off |
| &nbsp;&nbsp;&nbsp;&nbsp;While Aiming | off |
| In Combat | on |
| In Cover | on |
| While Carrying A Body | off |
| In Workspots | off |
| In Scenes | off |

| Free Look | Default |
| --- | --- |
| Free Look | off |
| Free Look (Hold) | mouse button 4 |
| Mouse Sensitivity | 100 percent |
| Stick Speed | 90 degrees per second |
| Stick Deadzone | 10 percent |
| Head Turn | 90 degrees |
| Head Turn With Weapon | 60 degrees |
| Look Up | 80 degrees |
| Look Down | 80 degrees |
| Look Down With Weapon | 60 degrees |
| Smoothness | 0 seconds |
| Return Time | 0.06 seconds |

| Free Look Situations | Default |
| --- | --- |
| While Crouching | on |
| While Sprinting | off |
| In The Air | off |
| With Scanner Open | off |
| With Ranged Weapon | off |
| With Melee Weapon | off |
| While Aiming | off |
| In Combat | off |
| In Cover | off |

| Debug | Default |
| --- | --- |
| Debug HUD | off, needs [Codeware](https://github.com/psiberx/cp2077-codeware) |
| Debug Hotkey | off |
| Toggle Debug HUD | End |

The **Debug HUD** shows a panel on the left side of the screen with what the mod is doing right now. As long as the **Camera** row says **owned**, the mod moves the camera. If it says anything else, **Natural First Person** does nothing at that moment, so any problem you see right then comes from somewhere else, most likely another mod. The row also tells you why the camera was handed back. Third person from other mods is detected by how far the active camera is from V's eyes. If **Immersive Third Person** is installed, the mod also asks it directly. The **Perspective** row shows both. When **Immersive Third Person** reports third person, the **Camera** row says **handed back, third person**, otherwise **handed back, camera outside the head**.

## Requirements

- [REDscript](https://github.com/jac3km4/redscript)

Optional:

- [Mod Settings](https://github.com/jackhumbert/mod_settings) for the settings menu. Without it, your values from the last save are used, or the defaults above.
- [ArchiveXL](https://github.com/psiberx/cp2077-archive-xl) for the texts in the settings menu. Without it, the menu shows the text keys instead.
- [Input Loader](https://github.com/jackhumbert/cyberpunk2077-input-loader) for the hotkeys. Without it, there are no hotkeys.
- [Codeware](https://github.com/psiberx/cp2077-codeware), only needed for the **Debug HUD**.

## Installation

1. Install the requirements you want.
2. Extract the `archive` and `r6` folders into your game directory.
3. Start the game.

## Development

- **Settings:** each setting is a field with `@runtimeProperty` attributes in `Config.reds`. Code that uses [Mod Settings](https://github.com/jackhumbert/mod_settings) or [Codeware](https://github.com/psiberx/cp2077-codeware) is wrapped in `@if(ModuleExists(...))`, so the mod compiles with or without them.
- **Hotkeys:** a key property in `Config.reds` needs the same name as the `overridableUI` attribute of its button in `src/r6/input/NaturalFirstPerson.xml`.
- **Texts:** the settings in `Config.reds` only hold text keys like `NaturalFirstPerson-Setting-enabled`. The texts themselves are in `localization/`, one file per language, `en-us.json` is the base. `tools/build_archive.py` turns them into `src/archive/pc/mod/NaturalFirstPerson.archive` and its `.archive.xl` for [ArchiveXL](https://github.com/psiberx/cp2077-archive-xl). It needs Python 3.10 or newer and the WolvenKit console, given as its argument or in the environment variable `WOLVENKIT_CLI`:
  ```
  python3 tools/build_archive.py <WolvenKit console folder>
  ```
  The script stops if a key used in the scripts is missing in `en-us.json`. Languages without a file, and texts missing in a language, fall back to English.

## Troubleshooting

If you report a problem, please include:

- Game version and mod version.
- What you did and what you expected. A screenshot with the **Debug HUD** on helps a lot.
- These log files:
  ```
  <GameDir>\r6\logs\redscript_rCURRENT.log
  <GameDir>\red4ext\logs\input_loader.log
  ```

## Notes

- The mod never changes your FOV, so FOV mods work fine with it.
- **Not compatible with [Immersive First Person](https://www.nexusmods.com/cyberpunk2077/mods/2675)** or any other mod that moves the first-person camera. Both would move the camera at the same time. Remove the other mod first.
- [Mod Settings](https://github.com/jackhumbert/mod_settings) only saves values you changed, in `<GameDir>\red4ext\plugins\mod_settings\user.ini`. Those stay even when a new version changes a default. If something doesn't match this description, reset the settings page to its defaults.
