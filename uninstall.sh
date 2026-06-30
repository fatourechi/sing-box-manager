#!/bin/bash
echo "This will remove sb, all configs, and stop all running services."
read -p "Continue? (y/N) " confirm
[ "$confirm" != "y" ] && exit 0

for plist in "$HOME/Library/LaunchAgents"/com.singbox.*.plist; do
  [ -e "$plist" ] || continue
  launchctl unload "$plist" 2>/dev/null
  rm -f "$plist"
done

sudo rm -f /usr/local/bin/sb
rm -rf "$HOME/.sing-box"

echo "Uninstalled. You may want to manually remove the 'sb-completion.sh' source line from your shell rc file."
