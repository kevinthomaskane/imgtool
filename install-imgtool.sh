#!/bin/bash

# Exit on error
set -e

# ----- CONFIG -----
TOOL_NAME="imgtool"
INSTALL_DIR="$HOME/bin"
SOURCE_SCRIPT="imgtool.sh"  # or imgtool.sh if that's your file
TARGET="$INSTALL_DIR/$TOOL_NAME"
# -------------------

# 1. Check for ImageMagick
if ! command -v magick >/dev/null 2>&1; then
  echo "❌ ImageMagick (magick) is not installed."
  echo "Please install it before using $TOOL_NAME:"
  echo "  macOS: brew install imagemagick"
  echo "  Debian/Ubuntu: sudo apt install imagemagick"
  exit 1
fi

echo "✅ ImageMagick is installed."

# 2. Ensure install directory exists
mkdir -p "$INSTALL_DIR"

# 3. Copy tool
cp "$SOURCE_SCRIPT" "$TARGET"
chmod +x "$TARGET"

echo "✅ Installed $TOOL_NAME to $TARGET"

# 4. Ensure ~/bin is in PATH
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
  SHELL_RC=""
  if [ -n "$ZSH_VERSION" ]; then
    SHELL_RC="$HOME/.zshrc"
  elif [ -n "$BASH_VERSION" ]; then
    SHELL_RC="$HOME/.bashrc"
  else
    SHELL_RC="$HOME/.profile"
  fi

  echo "📎 Adding $INSTALL_DIR to your PATH in $SHELL_RC"
  echo "export PATH=\"\$HOME/bin:\$PATH\"" >> "$SHELL_RC"
  echo "⚠️  Restart your terminal or run: source $SHELL_RC"
else
  echo "✅ $INSTALL_DIR is already in your PATH"
fi

echo "🎉 You can now use '$TOOL_NAME' from anywhere!"
