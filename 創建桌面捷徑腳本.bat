@echo off
chcp 65001 >nul
title 創建桌面捷徑開機
REM 作者: yomisana
powershell -Command "Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force"


powershell -File "%~dp0create_lnk_script.ps1" -ShowProcessInfo
pause
