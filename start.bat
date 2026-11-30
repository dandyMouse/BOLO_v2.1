@echo off
docker compose up -d --build
timeout /t 4 /nobreak >nul
start msedge http://localhost:3000
