$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

# Auto-locate Vivado bin directory on Windows
$vivadoBin = "D:\sathvik\programs\2025.2\Vivado\bin"
$xvlog = Join-Path $vivadoBin "xvlog.bat"
$xelab = Join-Path $vivadoBin "xelab.bat"
$xsim  = Join-Path $vivadoBin "xsim.bat"

Write-Host "`n[1/4] Preparing 20 unseen FY-2H tiles & checking full INT8 accuracy..." -ForegroundColor Cyan
python prep_batch.py
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "`n[2/4] Compiling untouched OpenPulse RTL with Vivado xvlog..." -ForegroundColor Cyan
& $xvlog ..\rtl\mac_pe.v ..\rtl\systolic_array_4x4.v ..\rtl\vpg_top.v ..\rtl\openpulse_top.v rom_stubs.v tb_batch_openpulse.v
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "`n[3/4] Elaborating & running Vivado xsim (20 tiles back-to-back)..." -ForegroundColor Cyan
& $xelab tb_batch_openpulse -s batch_sim_snap
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $xsim batch_sim_snap -R
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "`n[4/4] Generating visual satellite screening board from RTL outputs..." -ForegroundColor Cyan
python show_batch_results.py