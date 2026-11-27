# 複製後的 Telegram 資料夾根目錄（與「原先Telegram複製獨立一份.bat」的預設目標相同）
$shareRoot = Join-Path $env:USERPROFILE 'Documents\Hyper-V\Sharefolder'

# 取得使用者桌面路徑
$desktopPath = [System.Environment]::GetFolderPath('Desktop')

# 定義 Startup 資料夾路徑
$startupFolderPath = Join-Path -Path $desktopPath -ChildPath 'Startup'

# 檢查 Startup 資料夾是否存在
if (-Not (Test-Path -Path $startupFolderPath)) {
    # 如果資料夾不存在，則創建之
    New-Item -ItemType Directory -Path $startupFolderPath
}
else {
    # 資料夾已存在，不做任何動作
    Write-Output "Startup folder already exists at $startupFolderPath"
}


# 提示使用者輸入要複製的數字或範圍
$num = Read-Host Read-Host "請輸入要複製的數字或範圍：
- 單個數字：直接輸入數字，例如 '75'。
- 多個數字：以逗號分隔，例如 '70,75,80'。
- 範圍：使用破折號指定起始和結束數字，例如 '70-79'。"

# 檢查用戶輸入的格式並進行相應的操作
if ($num -match '^(\d+)$') {
    # 如果是單個數字，複製單個數字
    $targetExe = "$shareRoot\$num\Telegram Desktop\Telegram.exe"
    $shortcutName = [System.IO.Path]::Combine([Environment]::GetFolderPath("Desktop"), "startup" , "Telegram_$num.lnk")

    $WScriptShell = New-Object -ComObject WScript.Shell
    $Shortcut = $WScriptShell.CreateShortcut($shortcutName)
    $Shortcut.TargetPath = $targetExe
    $Shortcut.Save()

    Write-Output "創建了 $num 捷徑在此執行腳本的桌面上"
}
elseif ($num -match '^(\d+)(,\d+)+$') {
    # 如果是多個數字，複製多個指定的數字
    $numbers = $num -split ','
    foreach ($n in $numbers) {
        $targetExe = "$shareRoot\$n\Telegram Desktop\Telegram.exe"
        $shortcutName = [System.IO.Path]::Combine([Environment]::GetFolderPath("Desktop"), "startup" , "Telegram_$n.lnk")

        $WScriptShell = New-Object -ComObject WScript.Shell
        $Shortcut = $WScriptShell.CreateShortcut($shortcutName)
        $Shortcut.TargetPath = $targetExe
        $Shortcut.Save()

        Write-Output "創建了 $n 捷徑在此執行腳本的桌面上"
    }
}
elseif ($num -match '^(\d+)-(\d+)$') {
    # 如果是範圍，複製範圍內的數字
    $range = $num -split '-'
    $n = [int]$range[0]
    $m = [int]$range[1]

    for ($i = $n; $i -le $m; $i++) {
        $targetExe = "$shareRoot\$i\Telegram Desktop\Telegram.exe"
        $shortcutName = [System.IO.Path]::Combine([Environment]::GetFolderPath("Desktop"), "startup" , "Telegram_$i.lnk")

        $WScriptShell = New-Object -ComObject WScript.Shell
        $Shortcut = $WScriptShell.CreateShortcut($shortcutName)
        $Shortcut.TargetPath = $targetExe
        $Shortcut.Save()

        Write-Output "創建了 $i 捷徑在此執行腳本的桌面上"
    }
}
else {
    Write-Output Read-Host "請輸入要複製的數字或範圍：
- 單個數字：直接輸入數字，例如 '75'。
- 多個數字：以逗號分隔，例如 '70,75,80'。
- 範圍：使用破折號指定起始和結束數字，例如 '70-79'。"
}
