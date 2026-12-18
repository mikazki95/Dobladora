[CmdletBinding()]
param(
    [string]$Xc8 = "",
    [switch]$Clean
)

$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$fw = Join-Path $root "firmware.X"
$dfpRoot = Join-Path $root "dfp\PIC18F4550_mini_DFP\xc8"
$out = Join-Path $root "build"
$hex = Join-Path $out "dobladora_pic.hex"
$sources = @("main.c", "protocol.c", "usb_cdc_lib.c", "usb_descriptors.c",
             "usb_device.c", "usb_device_cdc.c", "usb_device_events.c")

if (-not (Test-Path -LiteralPath (Join-Path $dfpRoot "pic\include\proc\pic18f4550.h"))) {
    throw "No se encontro el DFP minimo en $dfpRoot"
}

if (-not $Xc8) {
    $cmd = Get-Command xc8-cc.exe -ErrorAction SilentlyContinue
    if ($cmd) {
        $Xc8 = $cmd.Source
    } else {
        $candidates = @()
        foreach ($base in @("C:\Program Files\Microchip\xc8",
                            "D:\Program Files\Microchip\xc8",
                            "C:\Program Files (x86)\Microchip\xc8")) {
            if (Test-Path -LiteralPath $base) {
                $candidates += Get-ChildItem -LiteralPath $base -Directory -ErrorAction SilentlyContinue |
                    ForEach-Object { Join-Path $_.FullName "bin\xc8-cc.exe" } |
                    Where-Object { Test-Path -LiteralPath $_ }
            }
        }
        if ($candidates.Count -eq 0) {
            throw "No se encontro xc8-cc.exe. Instala XC8 o pasa -Xc8 <ruta>."
        }
        $Xc8 = $candidates | Sort-Object -Descending | Select-Object -First 1
    }
}
if (-not (Test-Path -LiteralPath $Xc8)) {
    throw "No existe el compilador: $Xc8"
}

New-Item -ItemType Directory -Force -Path $out | Out-Null
if ($Clean) {
    Get-ChildItem -LiteralPath $out -File -ErrorAction SilentlyContinue | Remove-Item -Force
}

$log = Join-Path $out "build.log"
$xcArgs = @("-mcpu=18F4550", "-mdfp=$dfpRoot", "-O1") + $sources + @("-o", $hex)

Write-Host "Compilador: $Xc8"
Write-Host "DFP local : $dfpRoot"
Write-Host "Salida    : $hex"

Push-Location $fw
try {
    $ErrorActionPreference = "Continue"
    & $Xc8 @xcArgs 2>&1 | Tee-Object -FilePath $log
    $rc = $LASTEXITCODE
} finally {
    $ErrorActionPreference = "Stop"
    Pop-Location
}

if ($rc -ne 0) {
    Write-Host "ERROR: XC8 fallo. Revisa $log" -ForegroundColor Red
    exit $rc
}
if (-not (Test-Path -LiteralPath $hex)) {
    Write-Host "ERROR: no se genero el HEX" -ForegroundColor Red
    exit 1
}
$item = Get-Item -LiteralPath $hex
Write-Host ("LISTO: {0} ({1} bytes)" -f $item.FullName, $item.Length) -ForegroundColor Green
Write-Host "Cargalo con PICkit2 / MPLAB 8 (Programador, PIC18F4550, Importar HEX)."
