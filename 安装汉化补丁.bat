@echo off
chcp 65001 >nul
setlocal
set "ROOT=%~dp0"

rem ===== 移植版 game 目录 =====
rem 若下面这行留空，会自动探测补丁同级的 ShigatsuYouka-PC\game
rem 自动探测不到时，把你的移植版 game 目录完整路径填到引号内即可，例如：
rem set "TARGET=D:\Games\ShigatsuYouka-PC\game"
set "TARGET="

if "%TARGET%"=="" if exist "%ROOT%..\ShigatsuYouka-PC\game" set "TARGET=%ROOT%..\ShigatsuYouka-PC\game"

if "%TARGET%"=="" (
  echo [未自动找到移植版 game 目录]
  echo 请把本补丁 game 文件夹里的全部内容，复制并覆盖到移植版的 game 目录。
  echo 移植版 game 目录内应有 translations、グラフィック、データベース 等文件夹。
  pause
  exit /b 1
)

echo 目标目录: %TARGET%
echo 即将把汉化文件覆盖到移植版 game 目录...
xcopy "%ROOT%game\*" "%TARGET%\" /E /Y /I /Q
echo.
echo 完成。若提示覆盖文件，选择“全部覆盖”即可。
pause
