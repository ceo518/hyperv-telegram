@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

rem 設定桌面路徑
set desktopPath=%UserProfile%\Desktop\startup

rem 尋找以 Telegram 開頭的所有捷徑
for %%i in ("%desktopPath%\Telegram_*.lnk") do (
    echo 開啟 %%i 捷徑中...
    rem 開啟捷徑
    start "" "%%i"
    rem add timeout
    timeout /t 3 /nobreak >nul
)

endlocal
