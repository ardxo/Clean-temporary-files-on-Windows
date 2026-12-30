@echo off
title cleaning temporary files
powershell -NoProfile -ExecutionPolicy Bypass -Command "$espaceAvant = (Get-PSDrive C).Free; $folders = @($env:TEMP, \"$env:SystemRoot\Temp\"); foreach ($folder in $folders) { if (Test-Path $folder) { Get-ChildItem -Path $folder -Force -ErrorAction SilentlyContinue | ForEach-Object { Remove-Item -Path $_.FullName -Recurse -Force -ErrorAction SilentlyContinue } } }; $espaceApres = (Get-PSDrive C).Free; $gainOctets = [math]::Max(0, $espaceApres - $espaceAvant); if ($gainOctets -ge 1GB) { $gainFormate = '{0:N2} Go' -f ($gainOctets / 1GB) } else { $gainFormate = '{0:N2} Mo' -f ($gainOctets / 1MB) }; Write-Host \"Cleaning finished ! Freed space : $gainFormate\" -ForegroundColor Green"
echo.
pause
