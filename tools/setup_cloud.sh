#!/usr/bin/env bash
# Installs Godot 4.6 and its web export templates in a fresh cloud container.
set -euo pipefail
V=4.6-stable
if ! command -v godot >/dev/null; then
  mkdir -p /opt/godot && cd /opt/godot
  curl -sSL -o godot.zip "https://github.com/godotengine/godot/releases/download/$V/Godot_v${V}_linux.x86_64.zip"
  unzip -oq godot.zip && rm godot.zip
  ln -sf "/opt/godot/Godot_v${V}_linux.x86_64" /usr/local/bin/godot
fi
D="$HOME/.local/share/godot/export_templates/4.6.stable"
if [ ! -f "$D/web_nothreads_release.zip" ]; then
  mkdir -p "$D" && T=$(mktemp -d)
  curl -sSL -o "$T/t.tpz" "https://github.com/godotengine/godot/releases/download/$V/Godot_v${V}_export_templates.tpz"
  unzip -oq "$T/t.tpz" 'templates/web_nothreads_*' 'templates/version.txt' -d "$T"
  cp "$T"/templates/* "$D/" && rm -rf "$T"
fi
godot --headless --version
