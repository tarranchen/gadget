@echo off
:: 1. 檢查是否具有系統管理員權限
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo 正在請求系統管理員權限...
    :: 透過 PowerShell 自動以管理員身分重新執行此腳本
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

:: 2. 切換 CMD 為 UTF-8 編碼，解決亂碼問題
chcp 65001 >nul

:: 3. 切換路徑到腳本所在資料夾 (避免提權後路徑跑掉)
cd /d "%~dp0"

echo 正在將畫面切回實體主機並中斷遠端連線...
for /f "tokens=3" %%a in ('query session ^| findstr /c:">"') do (
    tscon %%a /dest:console
)

echo 等待 3 秒確保系統切換完成...
timeout /t 3 /nobreak >nul

echo 啟動程式...
start "" "C:\Program Files\Dragonfly\Dragonfly.exe"