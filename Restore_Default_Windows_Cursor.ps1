$ErrorActionPreference = 'Stop'
$regPath = 'HKCU:\Control Panel\Cursors'
$windir = Join-Path $env:WINDIR 'Cursors'

# Restore the standard Windows cursor files without touching Zenya's pre-install backup.
$defaults = [ordered]@{
    Arrow       = 'aero_arrow.cur'
    Help        = 'aero_helpsel.cur'
    AppStarting = 'aero_working.ani'
    Wait        = 'aero_busy.ani'
    Crosshair   = 'aero_cross.cur'
    IBeam       = 'aero_ibeam.cur'
    NWPen       = 'aero_pen.cur'
    No          = 'aero_unavail.cur'
    SizeNS      = 'aero_ns.cur'
    SizeWE      = 'aero_ew.cur'
    SizeNWSE    = 'aero_nwse.cur'
    SizeNESW    = 'aero_nesw.cur'
    SizeAll     = 'aero_move.cur'
    UpArrow     = 'aero_up.cur'
    Hand        = 'aero_link.cur'
    Person      = 'aero_person.cur'
    Pin         = 'aero_pin.cur'
}

foreach ($name in $defaults.Keys) {
    $filePath = Join-Path $windir $defaults[$name]
    if (Test-Path -LiteralPath $filePath) {
        Set-ItemProperty -LiteralPath $regPath -Name $name -Value $filePath
    } else {
        # If this Windows build does not contain the named asset, remove the override
        # so Windows can fall back to its built-in/default role mapping.
        Remove-ItemProperty -LiteralPath $regPath -Name $name -ErrorAction SilentlyContinue
    }
}

Add-Type -Namespace Win32 -Name NativeMethods -MemberDefinition '[System.Runtime.InteropServices.DllImport("user32.dll", SetLastError=true)] public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, System.IntPtr pvParam, uint fWinIni);' -ErrorAction SilentlyContinue
[void][Win32.NativeMethods]::SystemParametersInfo(0x0057, 0, [IntPtr]::Zero, 0)
Write-Host ''
Write-Host 'Windows default cursor settings have been restored.' -ForegroundColor Green
Write-Host 'Note: this does not delete the backup used by the Zenya Restore script.' -ForegroundColor Yellow
