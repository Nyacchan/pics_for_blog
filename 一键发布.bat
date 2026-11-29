@echo off
setlocal enabledelayedexpansion
set PY=C:\Python315\python.exe
set GAL=E:\blog素材\画廊
set BLOG=E:\blog
cd /d "%GAL%"

echo ==========================================
echo    画廊一键发布
echo ==========================================
echo.

echo [1/4] 转图...
"%PY%" gallery.py
if errorlevel 1 goto fail

echo.
echo [2/4] 推图片仓库...
git add -A
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "gallery update"
    git push
    if errorlevel 1 goto fail
) else (
    echo    没有新图，跳过。
)

echo.
echo [3/4] 生成相册页...
for /f "tokens=1" %%m in ('powershell -NoProfile -Command "(Get-Date).ToString(\u0027yyyy-MM\u0027)"') do set THISMONTH=%%m
"%PY%" gallery.py --make-index !THISMONTH!
if errorlevel 1 goto fail

echo.
echo [4/4] 构建并推博客...
cd /d "%BLOG%"
call npm run build
if errorlevel 1 goto fail
git add -A
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "gallery update"
    git push
    if errorlevel 1 goto fail
) else (
    echo    博客没有变化，跳过。
)

echo.
echo 全部完成，等一分钟左右线上就是新的。
echo   画廊大厅 https://nyacchan.qzz.io/box/gallery/
echo.
pause
exit /b 0

:fail
echo.
echo 出错了，往上翻看是哪一步。
echo.
pause
exit /b 1
