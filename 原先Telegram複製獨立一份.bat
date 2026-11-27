@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

:: 設定預設路徑
set "defaultSourceFolder=%userprofile%\AppData\Roaming\Telegram Desktop"
set "defaulttargetBaseFolder=%userprofile%\Documents\Hyper-V\Sharefolder"

echo 設定來源與目標的基礎路徑
set /p sourceFolder=請輸入想複製的TG路徑 (預設: %defaultSourceFolder%):
set /p targetBaseFolder=請輸入儲存複製後的路徑 (預設: %defaulttargetBaseFolder%):

:: 檢查使用者是否有輸入，如果沒有則使用預設路徑
if "%sourceFolder%"=="" (
    set "sourceFolder=%defaultSourceFolder%"
)
if "%targetBaseFolder%"=="" (
    set "targetBaseFolder=%defaulttargetBaseFolder%"
)

:: 顯示設置好的路徑
echo 使用者想複製的TG路徑是: %sourceFolder%
echo 使用者目標儲存的路徑是: %targetBaseFolder%

rem 輸入開始與結束的數字
set /p startNum=請輸入開始的數字:
set /p endNum=請輸入結束的數字:

for /l %%i in (%startNum%, 1, %endNum%) do (

    set "targetFolder=!targetBaseFolder!\%%i"

    xcopy "!sourceFolder!" "!targetFolder!" /E /I /H /C /Y

    echo 資料夾已複製到: !targetFolder!
)

endlocal
pause
