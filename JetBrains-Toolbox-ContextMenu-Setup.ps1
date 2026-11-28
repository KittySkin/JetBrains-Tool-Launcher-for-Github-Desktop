<#
.SYNOPSIS
    Adds (or removes) an "Open with JetBrains IDE" entry to the Windows Explorer
    right-click menu for folders.

.DESCRIPTION
    Registers the entry under HKEY_CURRENT_USER, so no administrator rights are needed.
    The entry appears when right-clicking:
      - a folder
      - the empty background inside an open folder

    On Windows 11 the entry lives in the classic menu ("Show more options" / Shift+F10).

    Run without switches to open a small window that shows whether the entry is
    installed and offers Install or Uninstall accordingly.

.PARAMETER ExePath
    Path to the compiled Choose-JetBrainsIDE.exe. Defaults to the one next to this script.
    The registry stores this absolute path, so re-install if you move the exe.

.PARAMETER Install
    Installs the context menu entries without showing the window.

.PARAMETER Uninstall
    Removes the context menu entries without showing the window.

.EXAMPLE
    .\JetBrains-Toolbox-ContextMenu-Setup.ps1              # window
    .\JetBrains-Toolbox-ContextMenu-Setup.ps1 -Install     # no window
    .\JetBrains-Toolbox-ContextMenu-Setup.ps1 -Uninstall   # no window
#>
param (
    [string]$ExePath = (Join-Path $PSScriptRoot "Choose-JetBrainsIDE.exe"),
    [switch]$Install,
    [switch]$Uninstall
)

$ErrorActionPreference = "Stop"

$MenuKeyName = "OpenWithJetBrainsIDE"
$MenuText    = "Open with JetBrains IDE"

$Targets = @(
    "HKCU:\Software\Classes\Directory\shell\$MenuKeyName",
    "HKCU:\Software\Classes\Directory\Background\shell\$MenuKeyName"
)

function Get-InstalledCommand {
    # Returns the registered command line, or $null when not installed
    $cmdKey = "$($Targets[0])\command"
    if (-not (Test-Path -LiteralPath $cmdKey)) { return $null }
    return (Get-Item -LiteralPath $cmdKey).GetValue("")
}

function Install-Menu {
    if (-not (Test-Path -LiteralPath $ExePath)) {
        throw "Launcher not found at:`n$ExePath`n`nRun Setup-And-Build.ps1 first, or pass -ExePath."
    }
    $exe = (Resolve-Path -LiteralPath $ExePath).Path

    # Prefer the JetBrains Toolbox icon for the menu entry, fall back to the launcher's own icon
    $toolboxExe = Join-Path $env:LOCALAPPDATA "JetBrains\Toolbox\bin\jetbrains-toolbox.exe"
    $icon = if (Test-Path -LiteralPath $toolboxExe) { "`"$toolboxExe`",0" } else { "`"$exe`",0" }

    # %V = the clicked folder (works for both folder and folder-background clicks)
    $command = "`"$exe`" `"%V`""

    foreach ($key in $Targets) {
        New-Item -Path $key -Force | Out-Null
        Set-ItemProperty -LiteralPath $key -Name "(default)" -Value $MenuText
        Set-ItemProperty -LiteralPath $key -Name "Icon" -Value $icon

        New-Item -Path "$key\command" -Force | Out-Null
        Set-ItemProperty -LiteralPath "$key\command" -Name "(default)" -Value $command
    }
}

function Uninstall-Menu {
    foreach ($key in $Targets) {
        if (Test-Path -LiteralPath $key) {
            Remove-Item -LiteralPath $key -Recurse -Force
        }
    }
}

# ---- Command-line mode -------------------------------------------------------------

if ($Install -and $Uninstall) {
    Write-Error "Use either -Install or -Uninstall, not both."
}
if ($Uninstall) {
    Uninstall-Menu
    Write-Host "Context menu entry removed."
    return
}
if ($Install) {
    Install-Menu
    Write-Host "Done. Right-click a folder (Windows 11: 'Show more options') and pick '$MenuText'."
    return
}

# ---- Window mode (same WinForms look as Choose-JetBrainsIDE.ps1) --------------------

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$Form = New-Object System.Windows.Forms.Form
$Form.Text = "JetBrains Context Menu"
$Form.Size = New-Object System.Drawing.Size(380, 215)
$Form.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterScreen
$Form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedDialog
$Form.MaximizeBox = $false
$Form.MinimizeBox = $false
$Form.TopMost = $true

$Label = New-Object System.Windows.Forms.Label
$Label.Location = New-Object System.Drawing.Point(20, 15)
$Label.Size = New-Object System.Drawing.Size(330, 85)
$Form.Controls.Add($Label)

$ActionBtn = New-Object System.Windows.Forms.Button
$ActionBtn.Location = New-Object System.Drawing.Point(20, 105)
$ActionBtn.Size = New-Object System.Drawing.Size(325, 36)
$ActionBtn.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$ActionBtn.UseVisualStyleBackColor = $true
$Form.Controls.Add($ActionBtn)

function Show-MenuState {
    $installed = Get-InstalledCommand
    if ($installed) {
        $Label.Text = "'$MenuText' is INSTALLED.`n`nCommand:`n$installed"
        $ActionBtn.Text = "UNINSTALL"
    }
    else {
        $Label.Text = "'$MenuText' is NOT installed.`n`nLauncher:`n$ExePath"
        $ActionBtn.Text = "INSTALL"
    }
}

$ActionBtn.Add_Click({
    try {
        if (Get-InstalledCommand) {
            Uninstall-Menu
            $msg = "Context menu entry removed."
        }
        else {
            Install-Menu
            $msg = "Installed. Right-click a folder (Windows 11: 'Show more options') and pick '$MenuText'."
        }
        [System.Windows.Forms.MessageBox]::Show(
            $msg, "JetBrains Context Menu",
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Information
        ) | Out-Null
    }
    catch {
        [System.Windows.Forms.MessageBox]::Show(
            $_.Exception.Message, "JetBrains Context Menu Error",
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Error
        ) | Out-Null
    }
    Show-MenuState
})

Show-MenuState
[void]$Form.ShowDialog()
