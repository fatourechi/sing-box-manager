#!/bin/bash
set -e

echo "Installing sing-box manager (sb)..."

# Check sing-box-old binary exists
if ! command -v sing-box-old >/dev/null 2>&1; then
  echo "Warning: 'sing-box-old' not found in PATH. Make sure it's installed before using sb."
fi

mkdir -p "$HOME/.sing-box/configs" "$HOME/.sing-box/logs" "$HOME/Library/LaunchAgents"

sudo cp sb /usr/local/bin/sb
sudo chmod +x /usr/local/bin/sb

cp completion/sb-completion.sh "$HOME/.sing-box/sb-completion.sh"

SHELL_NAME=$(basename "$SHELL")
RC_FILE="$HOME/.zshrc"
[ "$SHELL_NAME" = "bash" ] && RC_FILE="$HOME/.bash_profile"

if ! grep -q "sb-completion.sh" "$RC_FILE" 2>/dev/null; then
  {
    echo ""
    echo "# sing-box manager completion"
    if [ "$SHELL_NAME" = "zsh" ]; then
      echo "autoload -Uz bashcompinit"
      echo "bashcompinit"
    fi
    echo "source \$HOME/.sing-box/sb-completion.sh"
  } >> "$RC_FILE"
  echo "Added completion to $RC_FILE"
else
  echo "Completion already configured in $RC_FILE"
fi

echo ""
echo "Installed! Run 'source $RC_FILE' or restart your terminal."
echo "Get started with: sb config add myconfig"
