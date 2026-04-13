@echo off
title JARVIS
node --version > nul 2>&1
if errorlevel 1 (
    echo Node.js bulunamadi. nodejs.org adresinden indirin.
    start https://nodejs.org
    pause
    exit
)
if not exist node_modules (
    echo Yukleniyor...
    npm install
)
npm start
