# JetBrains Tool Launcher for Github Desktop

Open a new terminal and run Setup-And-Build.ps1

It will generate Choose-JetBrainsIDE.exe

Add it as an external editor to GitHub Desktop to use it.



It will popup a horrible window with the tools you installed from the JetBrains toolbox as long as they have a shell script.



Profit.



## Windows right-click menu

After building, run the setup script:

```powershell
.\JetBrains-Toolbox-ContextMenu-Setup.ps1
```

A small window shows whether the menu entry is installed:

- **Not installed:** it shows the exe it will register and an **INSTALL** button.
- **Installed:** it shows the registered command and an **UNINSTALL** button.

Once installed, right-clicking a folder, or the empty space inside one, offers **Open with JetBrains IDE**. It shows the same IDE picker and opens that folder in the IDE you click.

Installing copies everything it needs to `%LOCALAPPDATA%\JetBrains TB Launcher`, so you can move or delete the folder you built it in. That folder contains:

- `Choose-JetBrainsIDE.exe`, the launcher the menu entry runs
- `JetBrains-Toolbox-ContextMenu-Setup.ps1`, the setup script, to reinstall or uninstall
- `Uninstall.cmd`: double-click it to remove the menu entry and the folder

- No admin rights needed. It is registered for the current user only (`HKCU`).
- On Windows 11 it's under **Show more options** (or Shift+Right-click / Shift+F10).
- After rebuilding the exe, run the setup script again (uninstall, then install) to copy the new version over.
- You can point GitHub Desktop at the installed `Choose-JetBrainsIDE.exe` too, so it keeps working if the build folder moves.
- Drives don't get the entry in the main view, but Explorer's side panel offers it on drives anyway, like it does with other apps' folder entries. That's how Explorer treats the side panel.

To install or remove it without the window:

```powershell
.\JetBrains-Toolbox-ContextMenu-Setup.ps1 -Install
.\JetBrains-Toolbox-ContextMenu-Setup.ps1 -Uninstall
```
