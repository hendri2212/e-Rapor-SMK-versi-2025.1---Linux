@echo off
setlocal
cd /d "%~dp0" || goto :failed
git --version >nul 2>&1
if errorlevel 1 (
    echo Git tidak dapat dijalankan. Coba git --version di Command Prompt.
    goto :failed
)

>>"README.md" echo # e-Rapor-SMK-versi-2025.1---Linux
if errorlevel 1 goto :failed
git init || goto :failed
git add README.md || goto :failed
git commit -m "first commit" || goto :failed
git branch -M main || goto :failed
git remote add origin https://github.com/hendri2212/e-Rapor-SMK-versi-2025.1---Linux.git || goto :failed
git push -u origin main || goto :failed

echo.
echo Push ke GitHub berhasil.
pause
exit /b 0

:failed
echo.
echo Proses berhenti. Periksa pesan di atas.
pause
exit /b 1
