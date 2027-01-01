# Esper Powers · Trainer · Quickbar

Three mods for Project Zomboid Build 42 that belong together. Made for game version 42.22.2.

Current version: Esper Powers 3.4, Trainer 1.4, Quickbar 1.4. Everybody who plays together needs the same version.

![Skills](docs/effects.jpg)

## Install with one sentence

Send this sentence to an AI that can run commands on your computer (Claude Code, Codex, Cursor and the like):

```
Install this Project Zomboid mod for me: https://github.com/sum0126266422-gif/ProjectZombiod-Psychic_mod-EN , follow the AI-INSTALL.md in the repository.
```

A chat AI in the browser cannot touch your computer, it can only explain the steps below.

### Without an AI

Close the game. Open PowerShell (press the Windows key, type powershell, press Enter), paste this line, press Enter:

```powershell
irm https://raw.githubusercontent.com/sum0126266422-gif/ProjectZombiod-Psychic_mod-EN/main/install.ps1 | iex
```

Linux, Steam Deck, macOS:

```sh
curl -fsSL https://raw.githubusercontent.com/sum0126266422-gif/ProjectZombiod-Psychic_mod-EN/main/install.sh | sh
```

The script checks every file, moves an older copy to `Zomboid/mods-backup` and puts the new one in place. Updating later works the same way.

By hand: click "Code", then "Download ZIP", unpack it and put the three folders from `mods` into `%USERPROFILE%\Zomboid\mods` (delete the old three first).

## What is inside

| Mod | What it does |
| --- | --- |
| Esper Powers | 363 powers with 754 active skills in the ranks F, E, D, C, B, A, S, EX, Legendary, Divine and System. Awakening Scrolls, Cleansing Scrolls, Enhancement Potions, weapon qualities and affixes |
| Trainer | Opens with End: items, character, teammates, vehicles, building, weather, skills, teleport |
| Quickbar | Ten slots at the bottom of the screen, number keys 1 to 0, four pages |

All powers and skills are described in [docs/codex.html](docs/codex.html): open it, click the download button at the top right, then open the file in your browser.

Skills break walls, furniture, trees and cars, and the pieces fall with real physics:

![Destruction and physics](docs/physics.jpg)

## How to play

- Hold `Z` `T` `G` `Y` to charge, let go to cast a skill at the mouse. A short tap still does what the key does in the game
- `;` (right of L) opens the powers window with descriptions, settings and keys
- `End` opens the trainer, where powers of every rank can be picked
- When you create a character, the list of occupations has Espers of F to C Rank below Custom Occupation
- F Rank Awakening Scrolls and Enhancement Potions can be found in the world, very rarely

## Language

This package starts in English. To switch: `;`, then Settings, then Language, or in the trainer Settings, Interface. It works after a restart. Chinese needs the game itself to be in Chinese.

The [Chinese package](https://github.com/sum0126266422-gif/ProjectZombiod-Psychic_mod-CN) has the same script files, so players of both packages can play on the same server.

## Multiplayer

- Every player has to install the mods, and the files have to be exactly the same. The ways above take care of that. Anyone who changes a file is kicked by the server
- To join somebody else's server you do not have to tick the mods
- In multiplayer only the server owner can use the trainer, and `End` asks for a key first. Only the author of the mods has the key. Single player needs no key
- Everybody has the quickbar. Everybody can use potions and scrolls they find, and an Awakening Scroll gives its reader a power
- When somebody stops time, the other players cannot move either. Skills hurt other players just like zombies
- To switch that off, the server owner presses `;` and turns off "Skills affect other players" in the settings

## Remove

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/sum0126266422-gif/ProjectZombiod-Psychic_mod-EN/main/install.ps1))) -Uninstall
```

---

**中文：** 中文版在 [ProjectZombiod-Psychic_mod-CN](https://github.com/sum0126266422-gif/ProjectZombiod-Psychic_mod-CN)。两个版本的脚本一样，可以一起联机。
