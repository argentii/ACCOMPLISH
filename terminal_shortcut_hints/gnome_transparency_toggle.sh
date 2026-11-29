mkdir -p ~/.local/bin
cat > ~/.local/bin/toggle-term-transparency <<'EOF'
#!/usr/bin/env bash
PROFILE=$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d "'")
SCHEMA="org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$PROFILE/"
if [ "$(gsettings get "$SCHEMA" use-transparent-background)" = "true" ]; then
  gsettings set "$SCHEMA" use-transparent-background false
else
  gsettings set "$SCHEMA" use-transparent-background true
fi
EOF
chmod +x ~/.local/bin/toggle-term-transparency
