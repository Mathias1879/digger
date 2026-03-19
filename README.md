<div align="center">
  <h1>Digger</h1>
  <p><em>Deep clean and optimize your Mac.</em></p>
</div>

<p align="center">
  <a href="https://github.com/Mathias1879/digger/stargazers"><img src="https://img.shields.io/github/stars/Mathias1879/digger?style=flat-square" alt="Stars"></a>
  <a href="https://github.com/Mathias1879/digger/releases"><img src="https://img.shields.io/github/v/tag/Mathias1879/digger?label=version&style=flat-square" alt="Version"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg?style=flat-square" alt="License"></a>
  <a href="https://github.com/Mathias1879/digger/commits"><img src="https://img.shields.io/github/commit-activity/m/Mathias1879/digger?style=flat-square" alt="Commits"></a>
  <a href="https://twitter.com/HiTw93"><img src="https://img.shields.io/badge/follow-Tw93-red?style=flat-square&logo=Twitter" alt="Twitter"></a>
  <a href="https://t.me/+GclQS9ZnxyI2ODQ1"><img src="https://img.shields.io/badge/chat-Telegram-blueviolet?style=flat-square&logo=Telegram" alt="Telegram"></a>
</p>

<p align="center">
  <img src="https://cdn.tw93.fun/img/digger.jpeg" alt="Digger - 95.50GB freed" width="1000" />
</p>

## Features

- **All-in-one toolkit**: Combines CleanMyMac, AppCleaner, DaisyDisk, and iStat Menus in a **single binary**
- **Deep cleaning**: Removes caches, logs, and browser leftovers to **reclaim gigabytes of space**
- **Smart uninstaller**: Removes apps plus launch agents, preferences, and **hidden remnants**
- **Disk insights**: Visualizes usage, finds large files, **rebuilds caches**, and refreshes system services
- **Live monitoring**: Shows real-time CPU, GPU, memory, disk, and network stats

## Quick Start

**Option 1 — Install script (recommended, no Homebrew required)**

```bash
curl -fsSL https://raw.githubusercontent.com/Mathias1879/digger/main/install.sh | bash
```

This downloads Digger and installs it to `/usr/local/bin/digger`. No Homebrew, no package manager, no dependencies required — just bash and curl, which macOS ships with.

```bash
# Install a specific version
curl -fsSL https://raw.githubusercontent.com/Mathias1879/digger/main/install.sh | bash -s 1.30.0

# Install the latest unreleased build from main
curl -fsSL https://raw.githubusercontent.com/Mathias1879/digger/main/install.sh | bash -s latest
```

**Option 2 — Manual install (no curl piping)**

If you prefer to inspect the installer before running it:

```bash
# 1. Clone the repo
git clone https://github.com/Mathias1879/digger.git ~/digger

# 2. Run the installer from the cloned directory
bash ~/digger/install.sh

# 3. Optionally remove the cloned folder — Digger is self-contained in /usr/local/bin
rm -rf ~/digger
```

**Option 3 — Homebrew**

```bash
brew install digger
```

> Note: Digger is built for macOS. An experimental Windows version is available in the [windows branch](https://github.com/Mathias1879/digger/tree/windows) for early adopters.

**Run**

```bash
digger                           # Interactive menu
digger clean                     # Deep cleanup
digger uninstall                 # Remove apps + leftovers
digger optimize                  # Refresh caches & services
digger analyze                   # Visual disk explorer
digger status                    # Live system health dashboard
digger purge                     # Clean project build artifacts
digger installer                 # Find and remove installer files

digger touchid                   # Configure Touch ID for sudo
digger completion                # Set up shell tab completion
digger update                    # Update Digger
digger update --nightly          # Update to latest unreleased main build, script install only
digger remove                    # Remove Digger from system
digger --help                    # Show help
digger --version                 # Show installed version
```

**Preview safely**

```bash
digger clean --dry-run
digger uninstall --dry-run
digger purge --dry-run

# Also works with: optimize, installer, remove, completion, touchid enable
digger clean --dry-run --debug   # Preview + detailed logs
digger optimize --whitelist      # Manage protected optimization rules
digger clean --whitelist         # Manage protected caches
digger purge --paths             # Configure project scan directories
digger analyze /Volumes          # Analyze external drives only
```

## Security & Safety Design

Digger is a local system maintenance tool, and some commands can perform destructive local operations.

Digger uses safety-first defaults: path validation, protected-directory rules, conservative cleanup boundaries, and explicit confirmation for higher-risk actions. When risk or uncertainty is high, Digger skips, refuses, or requires stronger confirmation rather than broadening deletion scope.

`digger analyze` is safer for ad hoc cleanup because it moves files to Trash through Finder instead of deleting them directly.

Review [SECURITY.md](SECURITY.md) and [SECURITY_AUDIT.md](SECURITY_AUDIT.md) for reporting guidance, safety boundaries, and current limitations.

## Tips

- Video tutorial: Watch the [Digger tutorial video](https://www.youtube.com/watch?v=UEe9-w4CcQ0), thanks to PAPAYA 電腦教室.
- Safety and logs: `clean`, `uninstall`, `purge`, `installer`, and `remove` are destructive. Review with `--dry-run` first, and add `--debug` when needed. File operations are logged to `~/.config/digger/operations.log`. Disable with `DIG_NO_OPLOG=1`. Review [SECURITY.md](SECURITY.md) and [SECURITY_AUDIT.md](SECURITY_AUDIT.md).
- Navigation: Digger supports arrow keys and Vim bindings `h/j/k/l`.

## Features in Detail

### Deep System Cleanup

```bash
$ digger clean

Scanning cache directories...

  ✓ User app cache                                           45.2GB
  ✓ Browser cache (Chrome, Safari, Firefox)                  10.5GB
  ✓ Developer tools (Xcode, Node.js, npm)                    23.3GB
  ✓ System logs and temp files                                3.8GB
  ✓ App-specific cache (Spotify, Dropbox, Slack)              8.4GB
  ✓ Trash                                                    12.3GB

====================================================================
Space freed: 95.5GB | Free space now: 223.5GB
====================================================================
```

Note: In `digger clean` -> Developer tools, Digger removes unused CoreSimulator `Volumes/Cryptex` entries and skips `IN_USE` items.

### Smart App Uninstaller

```bash
$ digger uninstall

Select Apps to Remove
═══════════════════════════
▶ ☑ Photoshop 2024            (4.2G) | Old
  ☐ IntelliJ IDEA             (2.8G) | Recent
  ☐ Premiere Pro              (3.4G) | Recent

Uninstalling: Photoshop 2024

  ✓ Removed application
  ✓ Cleaned 52 related files across 12 locations
    - Application Support, Caches, Preferences
    - Logs, WebKit storage, Cookies
    - Extensions, Plugins, Launch daemons

====================================================================
Space freed: 12.8GB
====================================================================
```

### System Optimization

```bash
$ digger optimize

System: 5/32 GB RAM | 333/460 GB Disk (72%) | Uptime 6d

  ✓ Rebuild system databases and clear caches
  ✓ Reset network services
  ✓ Refresh Finder and Dock
  ✓ Clean diagnostic and crash logs
  ✓ Remove swap files and restart dynamic pager
  ✓ Rebuild launch services and spotlight index

====================================================================
System optimization completed
====================================================================

Use `digger optimize --whitelist` to exclude specific optimizations.
```

### Disk Space Analyzer

> Note: By default, Digger skips external drives under `/Volumes` for faster startup. To inspect them, run `digger analyze /Volumes` or a specific mount path.

```bash
$ digger analyze

Analyze Disk  ~/Documents  |  Total: 156.8GB

 ▶  1. ███████████████████  48.2%  |  📁 Library                     75.4GB  >6mo
    2. ██████████░░░░░░░░░  22.1%  |  📁 Downloads                   34.6GB
    3. ████░░░░░░░░░░░░░░░  14.3%  |  📁 Movies                      22.4GB
    4. ███░░░░░░░░░░░░░░░░  10.8%  |  📁 Documents                   16.9GB
    5. ██░░░░░░░░░░░░░░░░░   5.2%  |  📄 backup_2023.zip              8.2GB

  ↑↓←→ Navigate  |  O Open  |  F Show  |  ⌫ Delete  |  L Large files  |  Q Quit
```

### Live System Status

Real-time dashboard with health score, hardware info, and performance metrics.

```bash
$ digger status

Digger Status  Health ● 92  MacBook Pro · M4 Pro · 32GB · macOS 14.5

⚙ CPU                                    ▦ Memory
Total   ████████████░░░░░░░  45.2%       Used    ███████████░░░░░░░  58.4%
Load    0.82 / 1.05 / 1.23 (8 cores)     Total   14.2 / 24.0 GB
Core 1  ███████████████░░░░  78.3%       Free    ████████░░░░░░░░░░  41.6%
Core 2  ████████████░░░░░░░  62.1%       Avail   9.8 GB

▤ Disk                                   ⚡ Power
Used    █████████████░░░░░░  67.2%       Level   ██████████████████  100%
Free    156.3 GB                         Status  Charged
Read    ▮▯▯▯▯  2.1 MB/s                  Health  Normal · 423 cycles
Write   ▮▮▮▯▯  18.3 MB/s                 Temp    58°C · 1200 RPM

⇅ Network                                ▶ Processes
Down    ▁▁█▂▁▁▁▁▁▁▁▁▇▆▅▂  0.54 MB/s      Code       ▮▮▮▮▯  42.1%
Up      ▄▄▄▃▃▃▄▆▆▇█▁▁▁▁▁  0.02 MB/s      Chrome     ▮▮▮▯▯  28.3%
Proxy   HTTP · 192.168.1.100             Terminal   ▮▯▯▯▯  12.5%
```

Health score is based on CPU, memory, disk, temperature, and I/O load, with color-coded ranges.

Shortcuts: In `digger status`, press `k` to toggle the cat and save the preference, and `q` to quit.

#### Machine-Readable Output

Both `digger analyze` and `digger status` support a `--json` flag for scripting and automation.

`digger status` also auto-detects when its output is piped (not a terminal) and switches to JSON automatically.

```bash
# Disk analysis as JSON
$ digger analyze --json ~/Documents
{
  "path": "/Users/you/Documents",
  "entries": [
    { "name": "Library", "path": "...", "size": 80939438080, "is_dir": true },
    ...
  ],
  "total_size": 168393441280,
  "total_files": 42187
}

# System status as JSON
$ digger status --json
{
  "host": "MacBook-Pro",
  "health_score": 92,
  "cpu": { "usage": 45.2, "logical_cpu": 8, ... },
  "memory": { "total": 25769803776, "used": 15049334784, "used_percent": 58.4 },
  "disks": [ ... ],
  "uptime": "3d 12h 45m",
  ...
}

# Auto-detected JSON when piped
$ digger status | jq '.health_score'
92
```

### Project Artifact Purge

Clean old build artifacts such as `node_modules`, `target`, `build`, and `dist` to free up disk space.

```bash
digger purge

Select Categories to Clean - 18.5GB (8 selected)

➤ ● my-react-app       3.2GB | node_modules
  ● old-project        2.8GB | node_modules
  ● rust-app           4.1GB | target
  ● next-blog          1.9GB | node_modules
  ○ current-work       856MB | node_modules  | Recent
  ● django-api         2.3GB | venv
  ● vue-dashboard      1.7GB | node_modules
  ● backend-service    2.5GB | node_modules
```

> Note: We recommend installing `fd` on macOS.
> `brew install fd`

> Safety: This permanently deletes selected artifacts. Review carefully before confirming. Projects newer than 7 days are marked and unselected by default.

<details>
<summary><strong>Custom Scan Paths</strong></summary>

Run `digger purge --paths` to configure scan directories, or edit `~/.config/digger/purge_paths` directly:

```shell
~/Documents/MyProjects
~/Work/ClientA
~/Work/ClientB
```

When custom paths are configured, Digger scans only those directories. Otherwise, it uses defaults like `~/Projects`, `~/GitHub`, and `~/dev`.

</details>

### Installer Cleanup

Find and remove large installer files across Downloads, Desktop, Homebrew caches, iCloud, and Mail. Each file is labeled by source.

```bash
digger installer

Select Installers to Remove - 3.8GB (5 selected)

➤ ● Photoshop_2024.dmg     1.2GB | Downloads
  ● IntelliJ_IDEA.dmg       850.6MB | Downloads
  ● Illustrator_Setup.pkg   920.4MB | Downloads
  ● PyCharm_Pro.dmg         640.5MB | Homebrew
  ● Acrobat_Reader.dmg      220.4MB | Downloads
  ○ AppCode_Legacy.zip      410.6MB | Downloads
```

## Quick Launchers

Launch Digger commands from Raycast or Alfred:

```bash
curl -fsSL https://raw.githubusercontent.com/Mathias1879/Digger/main/scripts/setup-quick-launchers.sh | bash
```

Adds 5 commands: `Digger Clean`, `Digger Uninstall`, `Digger Optimize`, `Digger Analyze`, `Digger Status`.

### Raycast Setup

After running the script, complete these steps in Raycast:

1. Open Raycast Settings (⌘ + ,)
2. Go to **Extensions** → **Script Commands**
3. Click **"Add Script Directory"** (or **"+"**)
4. Add path: `~/Library/Application Support/Raycast/script-commands`
5. Search in Raycast for: **"Reload Script Directories"** and run it
6. Done! Search for `Digger Clean` or `clean`, `Digger Optimize`, or `Digger Status` to use the commands

> **Note**: The script creates the commands, but Raycast still requires a one-time manual script directory setup.

### Terminal Detection

Digger auto-detects your terminal app. iTerm2 has known compatibility issues. We highly recommend [Kaku](https://github.com/tw93/Kaku). Other good options are Alacritty, kitty, WezTerm, Ghostty, and Warp. To override, set `MO_LAUNCHER_APP=<name>`.

## Community Love

Thanks to everyone who helped build Digger. Go follow them. ❤️

<a href="https://github.com/Mathias1879/digger/graphs/contributors">
  <img src="./CONTRIBUTORS.svg?v=2" width="1000" />
</a>

<br/><br/>
Real feedback from users who shared Digger on X.

<img src="https://cdn.tw93.fun/pic/lovemole.jpeg" alt="Community feedback on Digger" width="1000" />

## Support

- If Digger helped you, star the repo or [share it](https://twitter.com/intent/tweet?url=https://github.com/Mathias1879/digger&text=Digger%20-%20Deep%20clean%20and%20optimize%20your%20Mac.) with friends.
- Got ideas or bugs? Read the [Contributing Guide](CONTRIBUTING.md) and open an issue or PR.
- Like Digger? <a href="https://miaoyan.app/cats.html?name=Digger" target="_blank">Buy Tw93 a Coke</a> to support the project. 🥤 Supporters are below.

<a href="https://miaoyan.app/cats.html?name=Digger"><img src="https://miaoyan.app/assets/sponsors.svg" width="1000" loading="lazy" /></a>

## License

MIT License. Feel free to use Digger and contribute.
