@echo off
cd /d "%~dp0"
title Universo de Glifos - servidor local
powershell -NoProfile -ExecutionPolicy Bypass -File serve.ps1
pause
