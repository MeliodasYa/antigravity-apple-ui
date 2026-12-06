@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ======================================================
echo   Apple UI Design System - 一键安装
echo ======================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1"
echo.
pause
