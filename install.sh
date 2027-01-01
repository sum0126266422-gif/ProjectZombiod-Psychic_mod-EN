#!/bin/sh
# One-click installer for Linux, macOS and Steam Deck. Same steps as install.ps1: check every file, move an older copy to Zomboid/mods-backup, copy the three mods.
#   sh install.sh                 install or update            ZOMBOID=/path/to/Zomboid sh install.sh   other folder
#   sh install.sh --no-enable     do not tick them for new games
#   sh install.sh --uninstall     remove (the folders go to mods-backup)
set -eu
REPO=sum0126266422-gif/ProjectZombiod-Psychic_mod-EN
Z=${ZOMBOID:-$HOME/Zomboid}
say() { printf '[pz-mods] %s\n' "$1"; }
[ -d "$Z" ] || { say "Folder not found: $Z . Start the game once so that it creates this folder, or set ZOMBOID=..."; exit 1; }
if pgrep -f 'ProjectZomboid' >/dev/null 2>&1; then say 'Project Zomboid is running. Close the game first, then run this again.'; exit 1; fi
B="$Z/mods-backup/$(date +%Y%m%d-%H%M%S)"
F="$Z/mods/default.txt"
old() { for n in EndTrainer EndTrainerBar EndEsper; do if [ -d "$Z/mods/$n" ]; then mkdir -p "$B"; mv "$Z/mods/$n" "$B/"; say "the older $n is now in $B"; fi; done; }
untick() { if [ -f "$F" ]; then grep -Ev '^[[:space:]]*mod[[:space:]]*=[[:space:]]*\\?End(Trainer|TrainerBar|Esper)[[:space:]]*,' "$F" > "$F.new" || true; mv "$F.new" "$F"; fi; }
if [ "${1:-}" = --uninstall ]; then old; untick; say removed.; exit 0; fi
T=
D=$(cd "$(dirname "$0")" 2>/dev/null && pwd || echo /nowhere)
if [ ! -d "$D/mods/EndEsper" ]; then
  T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
  say "downloading https://github.com/$REPO (about 50 MB) ..."
  curl -fsSL "https://codeload.github.com/$REPO/tar.gz/refs/heads/main" | tar -xz -C "$T"
  D=$(ls -d "$T"/*/ | head -1)
fi
cd "$D/mods"
if command -v sha256sum >/dev/null 2>&1; then sha256sum -c --quiet ../files.sha256; else shasum -a 256 -c ../files.sha256 >/dev/null; fi || { say 'Some files are not the published ones. Nothing was installed. Download again.'; exit 1; }
mkdir -p "$Z/mods"; old
for n in EndTrainer EndTrainerBar EndEsper; do cp -R "$n" "$Z/mods/"; say "installed $n $(sed -n 's/^modversion=//p' "$n/42/mod.info")"; done
if [ "${1:-}" != --no-enable ]; then
  [ -f "$F" ] || printf 'VERSION = 1,\n\nmods\n{\n}\n\nmaps\n{\n}\n' > "$F"
  untick
  awk '{print} /^mods/{m=1} m && /\{/{print "    mod = EndTrainer,\n    mod = EndTrainerBar,\n    mod = EndEsper,"; m=0}' "$F" > "$F.new" && mv "$F.new" "$F"
  say 'ticked for new single-player games.'
fi
say "Folder: $Z/mods . To play on a friend's server just join it, nothing has to be ticked."
