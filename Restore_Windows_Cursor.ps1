$ErrorActionPreference = 'Stop'
$regPath = 'HKCU:\Control Panel\Cursors'
$dest = Join-Path $env:LOCALAPPDATA 'Zenya Cursor'
$backup = Join-Path $dest 'original-cursors-backup.json'

if (Test-Path -LiteralPath $backup) {
    $values = Get-Content -LiteralPath $backup -Raw | ConvertFrom-Json
    foreach ($prop in $values.PSObject.Properties) {
        if ($null -eq $prop.Value -or [string]::IsNullOrEmpty([string]$prop.Value)) {
            Remove-ItemProperty -LiteralPath $regPath -Name $prop.Name -ErrorAction SilentlyContinue
        } else {
            Set-ItemProperty -LiteralPath $regPath -Name $prop.Name -Value ([string]$prop.Value)
        }
    }
    Remove-Item -LiteralPath $backup -Force
    Write-Host 'Your cursor settings from before Zenya was installed have been restored.' -ForegroundColor Green
} else {
    # No backup found: restore Windows' standard cursor file paths.
    $windir = Join-Path $env:WINDIR 'Cursors'
    $defaults = [ordered]@{
        Arrow='aero_arrow.cur'; Help='aero_helpsel.cur'; AppStarting='aero_working.ani'; Wait='aero_busy.ani';
        Crosshair=''; IBeam=''; NWPen=''; No='aero_unavail.cur'; SizeNS='aero_ns.cur'; SizeWE='aero_ew.cur';
        SizeNWSE='aero_nwse.cur'; SizeNESW='aero_nesw.cur'; SizeAll='aero_move.cur'; UpArrow='aero_up.cur';
        Hand='aero_link.cur'; Person='aero_person.cur'; Pin='aero_pin.cur'
    }
    foreach ($name in $defaults.Keys) {
        $file = $defaults[$name]
        if ($file -and (Test-Path -LiteralPath (Join-Path $windir $file))) {
            Set-ItemProperty -LiteralPath $regPath -Name $name -Value (Join-Path $windir $file)
        } else {
            Remove-ItemProperty -LiteralPath $regPath -Name $name -ErrorAction SilentlyContinue
        }
    }
    Write-Host 'Standard Windows cursor paths restored (no pre-install backup was found).' -ForegroundColor Yellow
}
Add-Type -Namespace Win32 -Name NativeMethods -MemberDefinition '[System.Runtime.InteropServices.DllImport("user32.dll", SetLastError=true)] public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, System.IntPtr pvParam, uint fWinIni);' -ErrorAction SilentlyContinue
[void][Win32.NativeMethods]::SystemParametersInfo(0x0057, 0, [IntPtr]::Zero, 0)
Write-Host 'Cursor refresh complete.'
