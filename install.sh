#!/bin/sh
# One-click installer for Linux, macOS and Steam Deck. Same steps as install.ps1: check every file, move an older copy to Zomboid/mods-backup, copy the mods.
#   sh install.sh                 install or update quickbar and superpowers, this is what friends need
#   sh install.sh --all           the trainer as well (single player, or the owner of a server)
#   sh install.sh --no-enable     do not tick them for new games
#   sh install.sh --uninstall     remove (the folders go to mods-backup)
#   ZOMBOID=/path/to/Zomboid sh install.sh   if the Zomboid folder is somewhere else
set -eu
REPO=sum0126266422-gif/ProjectZombiod-Psychic_mod-EN
Z=${ZOMBOID:-$HOME/Zomboid}
say() { printf '[pz-mods] %s\n' "$1"; }
ALL=; TICK=1; REMOVE=
for a in "$@"; do case "$a" in --all) ALL=1;; --no-enable) TICK=;; --uninstall) REMOVE=1;; *) say "unknown option $a"; exit 1;; esac; done
[ -d "$Z" ] || { say "Folder not found: $Z . Start the game once so that it creates this folder, or set ZOMBOID=..."; exit 1; }
if pgrep -f 'ProjectZomboid' >/dev/null 2>&1; then say 'Project Zomboid is running. Close the game first, then run this again.'; exit 1; fi
# the trainer is installed when asked for, or updated when its present form is already there (up to version 1.4 every player had it: that one goes away)
NAMES="EndTrainerBar EndEsper"
if [ -n "$ALL" ] || { [ -d "$Z/mods/EndTrainer" ] && [ ! -f "$Z/mods/EndTrainer/42/media/lua/client/EndTrainer.lua" ]; }; then NAMES="EndTrainer $NAMES"; fi
B="$Z/mods-backup/$(date +%Y%m%d-%H%M%S)"
F="$Z/mods/default.txt"
old() { for n in EndTrainer EndTrainerBar EndEsper; do if [ -d "$Z/mods/$n" ]; then mkdir -p "$B"; mv "$Z/mods/$n" "$B/"; say "the older $n is now in $B"; fi; done; }
untick() { if [ -f "$F" ]; then grep -Ev '^[[:space:]]*mod[[:space:]]*=[[:space:]]*\\?End(Trainer|TrainerBar|Esper)[[:space:]]*,' "$F" > "$F.new" || true; mv "$F.new" "$F"; fi; }
if [ -n "$REMOVE" ]; then old; untick; say removed.; exit 0; fi
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
D=$(cd "$(dirname "$0")" 2>/dev/null && pwd || echo /nowhere)
if [ ! -d "$D/mods/EndEsper" ]; then
  say "downloading https://github.com/$REPO (about 50 MB) ..."
  curl -fsSL "https://codeload.github.com/$REPO/tar.gz/refs/heads/main" | tar -xz -C "$T"
  D=$(ls -d "$T"/*/ | head -1)
fi
cd "$D/mods"
# every file must be exactly the published one: servers compare the files of all players
for n in $NAMES; do grep "^[0-9a-f]*  $n/" ../files.sha256; done > "$T/list"
if command -v sha256sum >/dev/null 2>&1; then sha256sum -c --quiet "$T/list"; else shasum -a 256 -c "$T/list" >/dev/null; fi || { say 'Some files are not the published ones. Nothing was installed. Download again.'; exit 1; }
mkdir -p "$Z/mods"; old
for n in $NAMES; do cp -R "$n" "$Z/mods/"; say "installed $n $(sed -n 's/^modversion=//p' "$n/42/mod.info")"; done
say "$(wc -l < "$T/list" | tr -d ' ') files checked. Folder: $Z/mods"
if [ -n "$TICK" ]; then
  [ -f "$F" ] || printf 'VERSION = 1,\n\nmods\n{\n}\n\nmaps\n{\n}\n' > "$F"
  untick
  awk -v names="$NAMES" '{print} /^mods/{m=1} m && /\{/{k=split(names,a," "); for(i=1;i<=k;i++) print "    mod = " a[i] ","; m=0}' "$F" > "$F.new" && mv "$F.new" "$F"
  say 'ticked for new single-player games. For an existing save: choose the save, More..., Choose Mods...'
fi
case "$NAMES" in
  "EndTrainer "*)
    # people of the trainer (teammates...) used to lie in the folder of the save, since game version 42.23 a mod may only read its own folder
    for f in "$Z"/Saves/*/*/et_npc_*.bin; do
      [ -f "$f" ] || continue
      d=$(dirname "$f"); to="$Z/mod_storage/endtrainerbar/npc/$(basename "$(dirname "$d")")/$(basename "$d")"
      [ -f "$to/$(basename "$f")" ] || { mkdir -p "$to"; cp "$f" "$to/"; }
    done;;
  *) say 'The trainer (End key) was left out, friends do not need it. For single player or your own server run this again with --all.';;
esac
say "To play on a friend's server just join it, nothing has to be ticked."
