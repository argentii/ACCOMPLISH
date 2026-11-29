# Script for toggling GNOME terminal transparency

I made a simple script that toggles the transparency of the current terminal profile using a shortcut. I have only tested this on Ubuntu 26.04.1, and I'd imagine it could work on Fedora (GNOME version) since it ships with term transparency by default, and other GNOME-default distros don't.


Here's the commands:

```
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
```


After running those commands, you can make a shortcut for the script. On Ubuntu, go to Settings -> Keyboard -> View and Customize Shortcuts, then add a new Custom Shortcut, which should be an option towards the bottom. 

It'll ask for a shortcut name, the command, and the shortcut you want to use. 


The command should be:

```
/home/YOUR_USER_GOES_HERE/.local/bin/toggle-term-transparency
```


Note that you need to enter your user where it says to do so in the command.

Or, you could paste the **output** of this following command into the shortcut-making menu where it asks for the command:

```
echo ~/.local/bin/toggle-term-transparency
```

For my shortcut, I used CTRL + SHIFT + ALT + T, since it's close to the new-terminal shortcut on Ubuntu (CTRL + ALT + T), and it denotes "transparency" with the "T". But you can use whatever you'd like, but probably don't use an existing binding for it.

Maybe I'll turn it into a button on the top bar, but at that point, I'll just let the robots do the work.