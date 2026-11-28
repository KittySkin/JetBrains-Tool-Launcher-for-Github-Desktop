# JetBrains Tool Launcher for Github Desktop

Open a new terminal and run Setup-And-Build.ps1

It will generate Choose-JetBrainsIDE.exe

Add it as an external editor to GitHub Desktop to use it.

**Recommended:** install the right-click menu first (see [below](#windows-right-click-menu)) and point GitHub Desktop at the installed copy instead:

```
%LOCALAPPDATA%\JetBrains TB Launcher\Choose-JetBrainsIDE.exe
```

That's `C:\Users\<you>\AppData\Local\JetBrains TB Launcher\Choose-JetBrainsIDE.exe`. Use the full path if GitHub Desktop doesn't accept `%LOCALAPPDATA%`. This way GitHub Desktop keeps working when you move or delete the folder you built it in. Uninstalling the right-click menu removes that folder too, so point GitHub Desktop somewhere else first if you still want it.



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
- GitHub Desktop can use the installed `Choose-JetBrainsIDE.exe` too (see the top of this README).
- Drives don't get the entry in the main view, but Explorer's side panel offers it on drives anyway, like it does with other apps' folder entries. That's how Explorer treats the side panel.

To install or remove it without the window:

```powershell
.\JetBrains-Toolbox-ContextMenu-Setup.ps1 -Install
.\JetBrains-Toolbox-ContextMenu-Setup.ps1 -Uninstall
```
