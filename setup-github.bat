@echo off
chcp 65001 >nul
echo ========================================
echo Подготовка проекта для GitHub
echo ========================================
echo.

REM Проверка наличия Git
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo [ОШИБКА] Git не установлен!
    echo Скачайте Git с https://git-scm.com/download/win
    pause
    exit /b 1
)

echo [✓] Git установлен
echo.

REM Проверка, не инициализирован ли уже репозиторий
if exist .git (
    echo [!] Git репозиторий уже инициализирован
    echo.
    choice /C YN /M "Продолжить и добавить все файлы"
    if errorlevel 2 exit /b 0
) else (
    echo [1/4] Инициализация Git репозитория...
    git init
    if %errorlevel% neq 0 (
        echo [ОШИБКА] Не удалось инициализировать репозиторий
        pause
        exit /b 1
    )
    echo [✓] Репозиторий инициализирован
    echo.
)

echo [2/4] Добавление всех файлов...
git add .
if %errorlevel% neq 0 (
    echo [ОШИБКА] Не удалось добавить файлы
    pause
    exit /b 1
)
echo [✓] Файлы добавлены
echo.

echo [3/4] Создание первого коммита...
git commit -m "Initial commit: ElectroHub - интернет-магазин электроники"
if %errorlevel% neq 0 (
    echo [ОШИБКА] Не удалось создать коммит
    echo Возможно, нужно настроить Git:
    echo   git config --global user.name "Ваше Имя"
    echo   git config --global user.email "ваш.email@example.com"
    pause
    exit /b 1
)
echo [✓] Коммит создан
echo.

echo [4/4] Переименование ветки в main...
git branch -M main
echo [✓] Ветка переименована
echo.

echo ========================================
echo ✓ Проект готов к загрузке на GitHub!
echo ========================================
echo.
echo Следующие шаги:
echo.
echo 1. Создайте репозиторий на GitHub:
echo    https://github.com/new
echo.
echo 2. После создания репозитория выполните:
echo    git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
echo    git push -u origin main
echo.
echo Или следуйте инструкциям в файле GITHUB.md
echo.
pause

