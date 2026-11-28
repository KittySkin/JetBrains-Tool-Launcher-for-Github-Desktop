# JetBrains Tool Launcher for Github Desktop

Open a new terminal and run Setup-And-Build.ps1

It will generate Choose-JetBrainsIDE.exe

Add it as an external editor to GitHub Desktop to use it.



It will popup a horrible window with the tools you installed from the JetBrains toolbox as long as they have a shell script.



Profit.



## Windows right-click menu

After building, run:

```powershell
.\JetBrains-Toolbox-ContextMenu-Setup.ps1
```

A small window shows whether the menu entry is installed and offers **Install** or **Uninstall**. To skip the window, use `-Install` or `-Uninstall`.

This adds an **Open with JetBrains IDE** entry when you right-click a folder, or the empty space inside one. It shows the same IDE picker and opens that folder in the IDE you click.

- No admin rights needed. It is registered for the current user only (`HKCU`).
- On Windows 11 it's under **Show more options** (or Shift+Right-click / Shift+F10).
- The registry stores the full path to `Choose-JetBrainsIDE.exe`. If you move the exe, run the installer again, or pass `-ExePath <path>`.

To remove it:

```powershell
.\JetBrains-Toolbox-ContextMenu-Setup.ps1 -Uninstall
```

