@echo off
rem Removes the "Open with JetBrains IDE" context menu entry and its install folder
rem (%LOCALAPPDATA%\JetBrains TB Launcher). JetBrains-Toolbox-ContextMenu-Setup.ps1 copies this file there.
rem
rem It leaves the folder first: a folder that is the current directory can't be deleted.
rem The uninstall deletes this file while it runs, so the work stays on one line (cmd parses a line before
rem running it), and "(goto) 2>nul" ends the batch without cmd looking for the deleted file again
rem ("exit /b" there prints "The system cannot find the path specified.").
cd /d "%TEMP%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0JetBrains-Toolbox-ContextMenu-Setup.ps1" -Uninstall & pause & (goto) 2>nul
