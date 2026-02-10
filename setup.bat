@echo off
echo.
echo ======================================
echo   PrimeTrade Assignment - Quick Start
echo ======================================
echo.

echo [1/3] Installing Backend Dependencies...
cd backend
call npm install
if errorlevel 1 (
    echo ERROR: Backend installation failed!
    pause
    exit /b 1
)

echo.
echo [2/3] Installing Frontend Dependencies...
cd ..\frontend
call npm install
if errorlevel 1 (
    echo ERROR: Frontend installation failed!
    pause
    exit /b 1
)

cd ..

echo.
echo ======================================
echo   Installation Complete!
echo ======================================
echo.
echo Next steps:
echo   1. Start MongoDB: mongod
echo   2. Start Backend: cd backend ^&^& npm run dev
echo   3. Start Frontend: cd frontend ^&^& npm run dev
echo.
echo   Backend will run on: http://localhost:5000
echo   Frontend will run on: http://localhost:5173
echo   API Docs: http://localhost:5000/api-docs
echo.
pause
