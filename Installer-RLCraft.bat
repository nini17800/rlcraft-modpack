@echo off
chcp 65001 >nul
title Installeur RLCraft 2.9.3
set "OUT=%USERPROFILE%\Downloads\RLCraft-1.12.2-v2.9.3.zip"
echo Telechargement du modpack RLCraft 2.9.3 depuis CurseForge...
curl.exe -L --fail -o "%OUT%" "https://www.curseforge.com/api/v1/mods/285109/files/4612979/download"
if errorlevel 1 (
  echo Echec du telechargement. Reessaie ou utilise le lien dans le README.
  pause
  exit /b 1
)
echo.
echo OK ! Le zip est dans : %OUT%
echo.
echo Dans CurseForge : Minecraft ^> Creer un profil personnalise ^(+^) ^> Importer ^> choisis ce zip.
echo Pense a mettre 6 Go de RAM minimum ^(roue dentee ^> Minecraft ^> Java Settings^).
echo Adresse du serveur : dedication-radiation.tun.ply.gg
explorer.exe /select,"%OUT%"
pause
