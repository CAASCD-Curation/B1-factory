@echo off
chcp 65001 >nul
title 7/infinity Factory Preview
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0preview-server.ps1"
pause
