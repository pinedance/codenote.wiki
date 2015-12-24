Git on windows
==============

[Open Windows Environment Variables/Path Window](http://blog.countableset.ch/2012/06/07/adding-git-to-windows-7-path/)

* Right-Click on __My Computer__
* Click __Advanced System Settings__ link from the left side column
* Click __Environment Variables__ in the bottom of the window
* Then under __System Variables__ look for the __path__ variable and click __edit__
* Add the pwd to git's bin and cmd at the end of the string like this:

```
;C:\Program Files (x86)\Git\bin;C:\Program Files (x86)\Git\cmd
```