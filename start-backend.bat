@echo off
title PrimeTrade Backend Server

echo.
echo ======================================
echo   Starting PrimeTrade Backend Server
echo ======================================
echo.

cd backend

echo Checking for .env file...
if not exist .env (
    echo WARNING: .env file not found!
    echo Copying from .env.example...
    copy .env.example .env
    echo.
    echo IMPORTANT: Please edit backend/.env with your MongoDB URI and JWT secret
    echo.
    pause
)

echo Starting server in development mode...
echo.
npm run dev
