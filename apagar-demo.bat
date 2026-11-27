@echo off
REM Detiene la DEMO: libera puertos 5042 (backend) y 5173 (frontend).
echo Deteniendo DEMO...
for /f "tokens=5" %%p in ('netstat -ano ^| findstr :5042 ^| findstr LISTENING') do taskkill /PID %%p /F
for /f "tokens=5" %%p in ('netstat -ano ^| findstr :5173 ^| findstr LISTENING') do taskkill /PID %%p /F
echo.
echo DEMO detenida (puertos 5042 y 5173 liberados).
echo.
pause