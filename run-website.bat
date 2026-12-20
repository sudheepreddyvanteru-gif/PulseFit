@echo off
setlocal
cd /d "%~dp0"
echo Starting PulseFit local website...
where python >nul 2>nul
if not errorlevel 1 (
  start "PulseFit" http://localhost:8000
  python -m http.server 8000 --directory www
  goto end
)
where py >nul 2>nul
if not errorlevel 1 (
  start "PulseFit" http://localhost:8000
  py -m http.server 8000 --directory www
  goto end
)
echo Python was not found. You can open www\index.html directly, but PWA install and offline mode require a local web server.
start "" "%~dp0www\index.html"
:end
