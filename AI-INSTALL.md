# Install instructions for AI agents

You were asked to install three Project Zomboid (Build 42) mods from this repository: `EndEsper` (superpowers), `EndTrainer` (End-key trainer) and `EndTrainerBar` (quickbar). They belong together, always install all three. Answer the person in their own language. This package shows English texts; the Chinese package is https://github.com/sum0126266422-gif/ProjectZombiod-Psychic_mod-CN (same script files, both can play together).

The installer only writes inside the person's `Zomboid` folder, needs no administrator rights and deletes nothing: an older copy of the three mods is moved to `Zomboid/mods-backup`. Read `install.ps1` or `install.sh` before running it, they are short.

## Steps

1. **The game must be closed.** If `ProjectZomboid64.exe` is running, ask the person to close it. Do not end it yourself, they could lose progress.
2. **Get the files and run the installer.**

   Windows, with git:

   ```powershell
   git clone --depth 1 https://github.com/sum0126266422-gif/ProjectZombiod-Psychic_mod-EN "$env:TEMP\pz-psychic-mod"
   powershell -NoProfile -ExecutionPolicy Bypass -File "$env:TEMP\pz-psychic-mod\install.ps1"
   ```

   Windows, without git (downloads about 50 MB itself):

   ```powershell
   Invoke-WebRequest -UseBasicParsing https://raw.githubusercontent.com/sum0126266422-gif/ProjectZombiod-Psychic_mod-EN/main/install.ps1 -OutFile "$env:TEMP\pz-install.ps1"
   powershell -NoProfile -ExecutionPolicy Bypass -File "$env:TEMP\pz-install.ps1"
   ```

   Linux, macOS, Steam Deck:

   ```sh
   git clone --depth 1 https://github.com/sum0126266422-gif/ProjectZombiod-Psychic_mod-EN /tmp/pz-psychic-mod && sh /tmp/pz-psychic-mod/install.sh
   ```

   Options: `-NoEnable` / `--no-enable` (do not tick the mods for new games), `-Uninstall` / `--uninstall`, `-Zomboid "D:\path\Zomboid"` / `ZOMBOID=/path` (the folder is somewhere else, for example when the game runs with `-cachedir`).
3. **Check the result.** The installer prints `installed EndTrainer …`, `installed EndTrainerBar …`, `installed EndEsper …` and `… files checked`. These three files must exist: `%USERPROFILE%\Zomboid\mods\EndTrainer\42\mod.info`, `…\EndTrainerBar\42\mod.info`, `…\EndEsper\42\mod.info`. There must be no second copy of these mods in `Zomboid\mods`.
4. **Delete the temporary download** you made in step 2.
5. **Tell the person** what to do next:
   - New single-player game: the mods are already ticked. Existing save: choose the save, More..., Choose Mods..., tick Esper Powers (the other two follow).
   - Joining a friend's server: just join, nothing has to be ticked.
   - In the game: `;` powers window, hold `Z` `T` `G` `Y` to cast, `End` trainer, `1` to `0` quickbar.

## If something goes wrong

- `Folder not found: …\Zomboid`: the game was never started on this computer. Start it once, close it, run the installer again.
- `… files are not the published ones`: the download is incomplete, or git changed line endings. Clone again, do not edit the files.
- The server kicks the player with "Lua checksums do not match": the server owner and the player have different versions. Both must run the installer again.
- The game version must be Build 42 (made for 42.22.2). These mods do not work on Build 41.

## Please do not

- Do not edit the mod files, rename the folders or convert line endings. Multiplayer servers compare every player's files.
- Do not try to get around the multiplayer key. Only the server owner has it. In single player the trainer needs no key.
