# Install instructions for AI agents

You were asked to install Project Zomboid (Build 42) mods from this repository: `EndEsper` (superpowers) and `EndTrainerBar` (quickbar). These two belong together, always install both. Answer the person in their own language.

There is a third mod, `EndTrainer` (End-key trainer). Install it only when the person asks for the trainer or says that they own the server: add `-All` (Windows) or `--all` (Linux, macOS) to the installer. Players who join a friend do not need it, and by default the installer leaves it out.

This package shows English texts; the Chinese package is https://github.com/sum0126266422-gif/ProjectZombiod-Psychic_mod-CN (same script files, both can play together).

The installer only writes inside the person's `Zomboid` folder, needs no administrator rights and deletes nothing: an older copy of the mods (version 1.4 and older always had all three) is moved to `Zomboid/mods-backup`. Read `install.ps1` or `install.sh` before running it, they are short.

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

   Options: `-All` / `--all` (the trainer as well), `-NoEnable` / `--no-enable` (do not tick the mods for new games), `-Uninstall` / `--uninstall`, `-Zomboid "D:\path\Zomboid"` / `ZOMBOID=/path` (the folder is somewhere else, for example when the game runs with `-cachedir`).
3. **Check the result.** The installer prints `installed EndTrainerBar …`, `installed EndEsper …` and `… files checked`. These files must exist: `%USERPROFILE%\Zomboid\mods\EndTrainerBar\42\mod.info` and `…\EndEsper\42\mod.info`, with `-All` also `…\EndTrainer\42\mod.info`. There must be no second copy of these mods in `Zomboid\mods`.
4. **Delete the temporary download** you made in step 2.
5. **Tell the person** what to do next:
   - New single-player game: the mods are already ticked. Existing save: choose the save, More..., Choose Mods..., tick Esper Powers (the Quickbar follows).
   - Joining a friend's server: just join, nothing has to be ticked. There, a power only comes from an Awakening Scroll that the server owner hands out.
   - Hosting a server: its mod list gets `EndTrainerBar` and `EndEsper`, never `EndTrainer` (otherwise every friend would need it). The owner only installs `EndTrainer` on their own computer.
   - In the game: `;` powers window, hold `Z` `T` `G` `Y` to cast, `1` to `0` quickbar, `End` trainer (if installed).

## If something goes wrong

- `Folder not found: …\Zomboid`: the game was never started on this computer. Start it once, close it, run the installer again.
- `… files are not the published ones`: the download is incomplete, or git changed line endings. Clone again, do not edit the files.
- The server kicks the player with "Lua checksums do not match": the server owner and the player have different versions. Both must run the installer again.
- The game version must be Build 42 (made for 42.23.0). These mods do not work on Build 41.

## Please do not

- Do not edit the mod files, rename the folders or convert line endings. Multiplayer servers compare every player's files.
- Do not try to get around the multiplayer key. Only the server owner has it. In single player the trainer needs no key.
