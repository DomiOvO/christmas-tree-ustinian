@echo off
chcp 65001 >nul
cd /d "%~dp0"
title 圣诞魔法 · 手势圣诞树

set "PAGE=%~dp0index.html"
if not exist "%PAGE%" (
  echo.
  echo 没找到 index.html，请把 start.bat 放回圣诞树文件夹再双击。
  pause
  exit /b 1
)

set "BROWSER="
if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"

if not defined BROWSER (
  echo.
  echo 没找到 Edge 或 Chrome，无法开启手势。
  echo 请先安装 Edge（Windows 自带）或 Chrome，再双击 start.bat。
  echo.
  pause
  exit /b 1
)

echo.
echo   正在用浏览器打开圣诞树，请稍等一两秒 ...
echo.
echo   * 不要直接双击 index.html，那样手势用不了
echo   * 第一次会弹出摄像头权限，点「允许」即可
echo   * 这个黑窗口可以直接关掉，不影响页面
echo.

start "" "%BROWSER%" --allow-file-access-from-files --autoplay-policy=no-user-gesture-required --user-data-dir="%TEMP%\xmastree-browser" --no-first-run --no-default-browser-check --window-size=1440,900 "%PAGE%"

timeout /t 2 >nul
exit /b
