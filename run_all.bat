@echo off
SETLOCAL EnableDelayedExpansion

:: ---------------------------------------------------------
:: STATIONARY STORE - FULL STACK ECOSYSTEM STARTUP SCRIPT
:: ---------------------------------------------------------

title STATIONARY STORE - CONTROL CENTER
color 0B

echo.
echo  =======================================================
echo   STATIONARY STORE : IMMERSIVE EDUCATIONAL MARKETPLACE
echo  =======================================================
echo.

:: 1. DATABASE INITIALIZATION
echo [1/3] CHECKING DATABASE STATUS...
tasklist /FI "IMAGENAME eq mongod.exe" 2>NUL | find /I /N "mongod.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo  [OK] MongoDB is already running.
) else (
    echo  [!!] MongoDB not detected. Attempting to start service...
    start "STATIONARY_DB" /min mongod
    echo  [OK] Database launch command issued.
)
timeout /t 2 >nul

:: 2. BACKEND API INITIALIZATION
echo.
echo [2/3] STARTING BACKEND API (PORT 5000)...
start "STATIONARY_BACKEND" cmd /k "title STATIONARY BACKEND && cd backend && npm start"
echo  [OK] Backend module active.

:: 3. FRONTEND UI INITIALIZATION
echo.
echo [3/3] STARTING FRONTEND UI (PORT 3000)...
start "STATIONARY_FRONTEND" cmd /k "title STATIONARY FRONTEND && cd fronted && npm start"
echo  [OK] Frontend interface launching...

echo.
echo -------------------------------------------------------
echo  STATIONARY ECOSYSTEM IS NOW INITIALIZING
echo -------------------------------------------------------
echo  * Database: MongoDB (Default Port)
echo  * Backend: http://localhost:5000
echo  * Frontend: http://localhost:3000
echo -------------------------------------------------------
echo.
echo  Exiting Control Center in 5 seconds...
timeout /t 5 >nul
exit
