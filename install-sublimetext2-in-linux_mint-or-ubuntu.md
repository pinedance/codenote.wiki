[ref](http://www.technoreply.com/how-to-install-sublime-text-2-on-ubuntu-12-04-unity/)

### 1. unzip tar.bz2 files

```
tar xf Sublime\ Text\ 2.0.1\ x64.tar.bz2
```

### 2. move to appropriate directory

```
sudo mv Sublime\ Text\ 2 /opt/
```

### 3. make symbolic link for running in terminal

```
sudo ln -s /opt/Sublime\ Text\ 2/sublime_text /usr/bin/sublime
```

### 4. make desktop icon

```
sudo sublime /usr/share/applications/sublime.desktop
```

paste following text

```
[Desktop Entry]
Version=1.0
Name=Sublime Text 2
# Only KDE 4 seems to use GenericName, so we reuse the KDE strings.
# From Ubuntu's language-pack-kde-XX-base packages, version 9.04-20090413.
GenericName=Text Editor

Exec=sublime
Terminal=false
Icon=/opt/Sublime Text 2/Icon/48x48/sublime_text.png
Type=Application
Categories=TextEditor;IDE;Development
X-Ayatana-Desktop-Shortcuts=NewWindow

[NewWindow Shortcut Group]
Name=New Window
Exec=sublime -n
TargetEnvironment=Unity
```

### 5. make it default text editor

```
sudo sublime /usr/share/applications/defaults.list
```