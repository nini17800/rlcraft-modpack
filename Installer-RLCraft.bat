@echo off
title Installation RLCraft 2.9.3
echo Installation de RLCraft 2.9.3 : telechargement des mods en cours, ne ferme pas cette fenetre...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$p = Join-Path $env:TEMP rlcraft_install.ps1; Invoke-WebRequest https://github.com/nini17800/rlcraft-modpack/raw/main/install.ps1 -OutFile $p -UseBasicParsing; & $p"
pause
