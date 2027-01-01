# One-click installer for the Project Zomboid (Build 42) mods EndEsper (superpowers) and EndTrainerBar (quickbar).
# The third mod, EndTrainer (End-key trainer), is only needed by the owner of a server and in single player: add -All to get it too.
# What it does: gets the folders, checks every file, moves an older copy to Zomboid\mods-backup, copies the new one to Zomboid\mods,
# and ticks the mods for new single-player games. It touches nothing else and needs no administrator rights.
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File install.ps1                 install or update quickbar and superpowers
#   powershell -NoProfile -ExecutionPolicy Bypass -File install.ps1 -All            the trainer as well
#   powershell -NoProfile -ExecutionPolicy Bypass -File install.ps1 -NoEnable       install, but do not tick them for new games
#   powershell -NoProfile -ExecutionPolicy Bypass -File install.ps1 -Uninstall      remove (the folders go to mods-backup)
#   ... -Zomboid "D:\Games\Zomboid"                                                 if the Zomboid folder is somewhere else
param([string]$Zomboid = (Join-Path $env:USERPROFILE 'Zomboid'), [switch]$All, [switch]$NoEnable, [switch]$Uninstall, [switch]$IgnoreRunningGame)
$ErrorActionPreference = 'Stop'
$Repo = 'sum0126266422-gif/ProjectZombiod-Psychic_mod-EN'
$Known = 'EndTrainer', 'EndTrainerBar', 'EndEsper'
$Names = @('EndTrainerBar', 'EndEsper')
$Utf8 = New-Object System.Text.UTF8Encoding($false)
function Say([string]$s) { Write-Host "[pz-mods] $s" }

if (-not $IgnoreRunningGame -and (Get-Process -Name 'ProjectZomboid64', 'ProjectZomboid32' -ErrorAction SilentlyContinue)) { throw 'Project Zomboid is running. Close the game first, then run this again.' }
if (-not (Test-Path -LiteralPath $Zomboid)) { throw "Folder not found: $Zomboid . Start the game once so that it creates this folder, or pass -Zomboid with the right path." }
$Mods = Join-Path $Zomboid 'mods'
$Backup = Join-Path $Zomboid ('mods-backup\' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
# the trainer is installed when asked for, or updated when its present form is already there (up to version 1.4 every player had it: that one goes away)
$Mine = Join-Path $Mods 'EndTrainer'
if ($All -or ((Test-Path -LiteralPath $Mine) -and -not (Test-Path -LiteralPath (Join-Path $Mine '42\media\lua\client\EndTrainer.lua')))) { $Names = $Known }

# the lists of ticked mods for new games
function Set-Ticks([bool]$on) {
    $f = Join-Path $Mods 'default.txt'
    $s = if (Test-Path -LiteralPath $f) { [IO.File]::ReadAllText($f) } else { "VERSION = 1,`r`n`r`nmods`r`n{`r`n}`r`n`r`nmaps`r`n{`r`n}`r`n" }
    foreach ($n in $Known) {
        $line = "(?m)^[ \t]*mod\s*=\s*\\?$n\s*,[ \t]*\r?\n"
        if (-not $on -or $Names -notcontains $n) { $s = [regex]::Replace($s, $line, '') }
        elseif ($s -notmatch $line) { $s = ([regex]'(?m)^mods\s*\{[ \t]*\r?\n').Replace($s, { param($m) $m.Value + "    mod = $n,`r`n" }, 1) }
    }
    [IO.File]::WriteAllText($f, $s, $Utf8)
}
function Move-Old {
    $moved = 0
    foreach ($n in $Known) {
        $old = Join-Path $Mods $n
        if (Test-Path -LiteralPath $old) { New-Item -ItemType Directory -Force -Path $Backup | Out-Null; Move-Item -LiteralPath $old -Destination (Join-Path $Backup $n); $moved++ }
    }
    if ($moved) { Say "the older copy is now in $Backup" }
}

# people of the trainer (teammates...) used to lie in the folder of the save, since game version 42.23 a mod may only read its own folder
function Copy-People {
    $n = 0
    Get-ChildItem -Path (Join-Path $Zomboid 'Saves\*\*\et_npc_*.bin') -ErrorAction SilentlyContinue | ForEach-Object {
        $to = Join-Path $Zomboid ('mod_storage\endtrainerbar\npc\' + $_.Directory.Parent.Name + '\' + $_.Directory.Name)
        $f = Join-Path $to $_.Name
        if (-not (Test-Path -LiteralPath $f)) { New-Item -ItemType Directory -Force -Path $to | Out-Null; Copy-Item -LiteralPath $_.FullName -Destination $f; $n++ }
    }
    if ($n) { Say "$n saved teammates copied to the place where game version 42.23 looks for them" }
}

if ($Uninstall) { Move-Old; Set-Ticks $false; Say 'removed.'; return }

# the files: next to this script (after git clone or unpacking the zip), otherwise downloaded from GitHub
$tmp = $null
try {
    $src = if ($PSScriptRoot) { Join-Path $PSScriptRoot 'mods' } else { $null }
    if (-not $src -or -not (Test-Path -LiteralPath (Join-Path $src 'EndEsper'))) {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        $tmp = Join-Path ([IO.Path]::GetTempPath()) ('pz-mods-' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
        New-Item -ItemType Directory -Path $tmp | Out-Null
        $zip = Join-Path $tmp 'mods.zip'
        Say "downloading https://github.com/$Repo (about 50 MB) ..."
        (New-Object Net.WebClient).DownloadFile("https://codeload.github.com/$Repo/zip/refs/heads/main", $zip)
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        [IO.Compression.ZipFile]::ExtractToDirectory($zip, $tmp)
        $src = Join-Path (Get-ChildItem -LiteralPath $tmp -Directory | Select-Object -First 1).FullName 'mods'
    }
    # every file must be exactly the published one: servers compare the files of all players
    $list = Join-Path (Split-Path $src) 'files.sha256'
    $sha = [Security.Cryptography.SHA256]::Create()
    $bad = 0; $total = 0
    foreach ($l in [IO.File]::ReadAllLines($list)) {
        if (-not $l -or $Names -notcontains $l.Substring(66).Split('/')[0]) { continue }
        $h = $l.Substring(0, 64); $f = Join-Path $src $l.Substring(66).Replace('/', '\'); $total++
        if (-not (Test-Path -LiteralPath $f)) { $bad++; Say "missing: $($l.Substring(66))"; continue }
        $s = [IO.File]::OpenRead($f); try { $g = [BitConverter]::ToString($sha.ComputeHash($s)).Replace('-', '').ToLower() } finally { $s.Close() }
        if ($g -ne $h) { $bad++; Say "changed: $($l.Substring(66))" }
    }
    if ($bad) { throw "$bad of $total files are not the published ones. Nothing was installed. Download again; with git, clone again (git must not change line endings)." }
    New-Item -ItemType Directory -Force -Path $Mods | Out-Null
    Move-Old
    foreach ($n in $Names) { Copy-Item -LiteralPath (Join-Path $src $n) -Destination (Join-Path $Mods $n) -Recurse }
    if (-not $NoEnable) { Set-Ticks $true }
    if ($Names -contains 'EndTrainer') { Copy-People }
    foreach ($n in $Names) { $v = (Select-String -LiteralPath (Join-Path $Mods "$n\42\mod.info") -Pattern '^modversion=(.+)$').Matches[0].Groups[1].Value; Say "installed $n $v" }
    Say "$total files checked. Folder: $Mods"
    if (-not $NoEnable) { Say 'ticked for new single-player games. For an existing save: choose the save, More..., Choose Mods...' }
    Say 'To play on a friend''s server just join it, nothing has to be ticked.'
    if ($Names -notcontains 'EndTrainer') { Say 'The trainer (End key) was left out, friends do not need it. For single player or your own server run this again with -All.' }
} finally { if ($tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue } }
