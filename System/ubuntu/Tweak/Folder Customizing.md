Folder Customizing
===================

[How to Open Terminal to a Specific Folder in Ubuntu’s File Browser](http://www.howtogeek.com/192865/how-to-open-terminal-to-a-specific-folder-in-ubuntus-file-browser/)
--------------------------------------------------------------------

```
sudo apt-get install nautilus-open-terminal
```

other way.... [ref](http://ubuntuforums.org/showthread.php?t=222450)

1. Close any open file browsers windows (just to be safe).
2. System > Administration > Synaptic Package Manager
3. Search for "nautilus-open-terminal"
4. If you do not see it you need to add the "Universe" repository: https://help.ubuntu.com/ubuntu/deskt...ositories.html
5. Mark it for installation then click Apply.
6. Open a new file browser and right click a folder. You should see "Open in Terminal". If you do not then log off and log in again.

Open as administrator in right click menu
-----------------------------------------

[ref](http://www.indjango.com/ubuntu-open-as-administrator-in-right-click-menu/)

# Ubuntu 14.04

```
sudo add-apt-repository ppa:noobslab/apps
sudo apt-get update
sudo apt-get install open-as-administrator
```

and restart nautilus

```
killall nautilus && nautilus &
```