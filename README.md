# sing-box Manager (`sb`)

A simple CLI to manage multiple [sing-box](https://github.com/SagerNet/sing-box) configs on macOS — run them in the background, view logs, and switch between configs easily.

## Requirements
- macOS
- `sing-box-old` binary installed and available in your `PATH`

## Install

\`\`\`bash
git clone https://github.com/<your-username>/sing-box-manager.git
cd sing-box-manager
./install.sh
source ~/.zshrc   # or ~/.bash_profile
\`\`\`

## Usage

\`\`\`bash
sb config add work       # create and edit a new config
sb config ls              # list all configs
sb start work               # run in background (auto-restarts on crash)
sb stop work
sb restart work
sb status                     # see all configs and their state
sb running                     # quick check if anything is active
sb logs work                    # tail logs
sb config edit work
sb config rm work
\`\`\`

## Tab completion
Installed automatically for zsh/bash. Try:
\`\`\`bash
sb <TAB>
sb start <TAB>
\`\`\`

## Uninstall
\`\`\`bash
./uninstall.sh
\`\`\`

## How it works
Configs live in `~/.sing-box/configs/`, logs in `~/.sing-box/logs/`. Each config runs as a `launchd` user agent (`com.singbox.<name>`), so it survives terminal close and restarts automatically if it crashes.

## License
MIT
