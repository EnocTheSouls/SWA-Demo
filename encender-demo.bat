@echo off
REM Enciende la DEMO (SWA-Demo) en modo local: backend 5042 + frontend 5173.
REM Usa la BD local almacen_db_demo (datos ficticios ricos).
REM No ejecutar junto con la version real (mismos puertos).
cd /d "%~dp0"
set "ConnectionStrings__AlmacenDB=Server=127.0.0.1;Port=3306;Database=almacen_db_demo;User ID=almacen_app;Password=SWA_Admin1#;"
set "Jwt__Key=clave_demo_super_larga_0123456789_abcdefghij"
set "Jwt__Issuer=swa-demo"
set "Jwt__Audience=swa-demo-aud"
echo ============================================
echo   Iniciando DEMO SWA...
echo   Usuario demo: demo / demo123
echo   Backend  -> http://localhost:5042
echo   Frontend -> http://localhost:5173
echo ============================================
start "SWA Demo Backend" cmd /k call "%~dp0run-backend-demo.bat"
echo.
echo Esperando a que el backend responda en 5042...
powershell -NoProfile -Command "for($i=0;$i -lt 90;$i++){ try{ $c=New-Object Net.Sockets.TcpClient; $c.Connect('127.0.0.1',5042); $c.Close(); exit 0 }catch{ Start-Sleep -Seconds 1 } }; exit 1"
if %errorlevel% neq 0 (
    echo El backend no respondio. Cierra la version real y reintenta.
    pause
    exit /b
)
start "SWA Demo Frontend" cmd /k call "%~dp0run-frontend-demo.bat"
echo.
echo Esperando frontend en 5173...
powershell -NoProfile -Command "for($i=0;$i -lt 60;$i++){ try{ $c=New-Object Net.Sockets.TcpClient; $c.Connect('127.0.0.1',5173); $c.Close(); exit 0 }catch{ Start-Sleep -Seconds 1 } }; exit 1"
powershell -NoProfile -Command "$ip=(Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -notmatch '^(127\.|169\.254\.)' } | Select-Object -First 1).IPAddress; if($ip){ Start-Process ('http://'+$ip+':5173') } else { Start-Process 'http://localhost:5173' }"
echo.
echo Demo iniciada. Para apagar: apagar-demo.bat
echo.
pause