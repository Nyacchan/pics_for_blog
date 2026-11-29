@echo off
setlocal enabledelayedexpansion
set PY=C:\Python315\python.exe
set GAL=E:\blogËØ²Ä\»­ÀÈ
set BLOG=E:\blog
cd /d "%GAL%"

echo ==========================================
echo    Gallery Publish
echo ==========================================
echo.

echo [1/4] convert images ...
"%PY%" gallery.py
if errorlevel 1 goto fail

echo.
echo [2/4] push picture repo ...
git add -A
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "gallery update"
    git push
    if errorlevel 1 goto fail
) else (
    echo     no new pictures, skipped.
)

echo.
echo [3/4] build album pages ...
for /f "tokens=1" %%m in ('powershell -NoProfile -Command "(Get-Date).ToString(\u0027yyyy-MM\u0027)"') do set THISMONTH=%%m
"%PY%" gallery.py --make-index !THISMONTH!
if errorlevel 1 goto fail

echo.
echo [4/4] build and push blog ...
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
    echo     blog unchanged, skipped.
)

echo.
echo DONE. https://nyacchan.qzz.io/box/gallery/
echo.
pause
exit /b 0

:fail
echo.
echo FAILED - check the log above.
echo.
pause
exit /b 1
