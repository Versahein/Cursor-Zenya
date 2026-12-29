$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$source = Join-Path $root 'Cursors'
$dest = Join-Path $env:LOCALAPPDATA 'Zenya Cursor'
$regPath = 'HKCU:\Control Panel\Cursors'
$backup = Join-Path $env:LOCALAPPDATA 'Zenya Cursor\original-cursors-backup.json'

$required = @('Arrow-zenya.cur','Beam-zenya.cur','Busy-zenya.ani','cross-zenya.cur','ew-zenya.cur','Link-zenya.cur','move-zenya.cur','nesw-zenya.cur','ns-zenya.cur','nwse-zenya.cur','pen-zenya.cur','unavail-zenya.cur','up-zenya.cur')
foreach ($file in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $source $file))) { throw "Missing cursor file: $file" }
}
New-Item -ItemType Directory -Path $dest -Force | Out-Null

# Preserve the user's original cursor settings once, so Restore can put them back exactly.
if (-not (Test-Path -LiteralPath $backup)) {
    $current = Get-ItemProperty -LiteralPath $regPath
    $values = [ordered]@{}
    $names = @('Arrow','Help','AppStarting','Wait','Crosshair','IBeam','NWPen','No','SizeNS','SizeWE','SizeNWSE','SizeNESW','SizeAll','UpArrow','Hand','Person','Pin')
    foreach ($name in $names) {
        $prop = $current.PSObject.Properties[$name]
        if ($null -ne $prop) { $values[$name] = [string]$prop.Value } else { $values[$name] = $null }
    }
    $values | ConvertTo-Json | Set-Content -LiteralPath $backup -Encoding UTF8
}
Copy-Item -Path (Join-Path $source '*') -Destination $dest -Force

$cursor = [ordered]@{
    Arrow      = 'Arrow-zenya.cur'
    Help       = 'Link-zenya.cur'
    AppStarting= 'Busy-zenya.ani'
    Wait       = 'Busy-zenya.ani'
    Crosshair  = 'cross-zenya.cur'
    IBeam      = 'Beam-zenya.cur'
    NWPen      = 'pen-zenya.cur'
    No         = 'unavail-zenya.cur'
    SizeNS     = 'ns-zenya.cur'
    SizeWE     = 'ew-zenya.cur'
    SizeNWSE   = 'nwse-zenya.cur'
    SizeNESW   = 'nesw-zenya.cur'
    SizeAll    = 'move-zenya.cur'
    UpArrow    = 'up-zenya.cur'
    Hand       = 'Link-zenya.cur'
    Person     = 'Link-zenya.cur'
    Pin        = 'Link-zenya.cur'
}
foreach ($name in $cursor.Keys) {
    Set-ItemProperty -LiteralPath $regPath -Name $name -Value (Join-Path $dest $cursor[$name])
}
Add-Type -Namespace Win32 -Name NativeMethods -MemberDefinition '[System.Runtime.InteropServices.DllImport("user32.dll", SetLastError=true)] public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, System.IntPtr pvParam, uint fWinIni);' -ErrorAction SilentlyContinue
[void][Win32.NativeMethods]::SystemParametersInfo(0x0057, 0, [IntPtr]::Zero, 0)
Write-Host ''
Write-Host 'Zenya Cursor installed and applied successfully.' -ForegroundColor Green
Write-Host 'Your previous cursor settings were backed up for Restore.'
