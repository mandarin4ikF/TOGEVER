@echo off
mode con: cols=90 lines=25
color 0B
title TOGEVER Watch Party Server
echo ==============================================================
echo                 Запуск серверов TOGEVER...
echo ==============================================================
echo.

:: Переходим в папку проекта (используем динамический путь, чтобы винда не ломалась об русские буквы в имени "Огузок")
cd /d "%~dp0TOGEVER"

:: Убиваем любые возможные зависшие процессы (зомби) на 5000 порту
FOR /F "tokens=5" %%T IN ('netstat -a -n -o ^| findstr :5000') DO TaskKill.exe /PID %%T /F 2>nul

:: Запускаем локальный сервер (передавая папку напрямую через флаг /D)
start "TOGEVER Local Server" /D "%~dp0TOGEVER" cmd /k "color 0A & echo --- TOGEVER BACKEND --- & npm start"

echo Локальный сервер запущен в фоне (порт 5000).
echo Пробиваем надежный туннель (localhost.run)...
echo.
echo --------------------------------------------------------------
echo ВАЖНО: Сейчас откроется дополнительное окно с туннелем.
echo localhost.run дает ссылку вида https://...lhr.life
echo Копируй её и скидывай брату!
echo --------------------------------------------------------------
echo.

:: Запускаем туннель localhost.run
start "Tunnel: localhost.run" cmd /k "color 0B & echo --- ТУННЕЛЬ: localhost.run (жми Ctrl+C чтоб скопировать) --- & ssh -R 80:127.0.0.1:5000 nokey@localhost.run"

echo Туннель запущен в отдельном окне. Это окно можно свернуть.
pause
