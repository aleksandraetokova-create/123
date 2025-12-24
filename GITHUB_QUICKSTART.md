# 🚀 Быстрая загрузка на GitHub

## Вариант 1: Автоматическая подготовка (Windows)

1. Запустите файл `setup-github.bat` двойным кликом
2. Скрипт автоматически:
   - Проверит наличие Git
   - Инициализирует репозиторий
   - Добавит все файлы
   - Создаст первый коммит

3. Затем создайте репозиторий на GitHub и выполните команды, которые покажет скрипт

## Вариант 2: Ручная подготовка

### Шаг 1: Убедитесь, что Git установлен

```bash
git --version
```

Если Git не установлен, скачайте с https://git-scm.com/download/win

### Шаг 2: Настройте Git (если еще не настроен)

```bash
git config --global user.name "Ваше Имя"
git config --global user.email "ваш.email@example.com"
```

### Шаг 3: Инициализируйте репозиторий

Откройте терминал в папке проекта и выполните:

```bash
# Инициализация
git init

# Добавление всех файлов
git add .

# Первый коммит
git commit -m "Initial commit: ElectroHub - интернет-магазин электроники"

# Переименование ветки в main
git branch -M main
```

### Шаг 4: Создайте репозиторий на GitHub

1. Перейдите на https://github.com/new
2. Введите название репозитория (например: `electrohub`)
3. Выберите Public или Private
4. **НЕ** ставьте галочки на "Initialize with README"
5. Нажмите "Create repository"

### Шаг 5: Подключите и загрузите

После создания репозитория GitHub покажет инструкции. Выполните:

```bash
# Замените YOUR_USERNAME и REPO_NAME на ваши данные
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Загрузка на GitHub
git push -u origin main
```

## ✅ Готово!

Ваш проект теперь на GitHub!

## 📄 Публикация на GitHub Pages

Чтобы опубликовать сайт бесплатно:

1. Перейдите в Settings → Pages
2. В Source выберите:
   - Branch: `main`
   - Folder: `/ (root)`
3. Нажмите Save
4. Через 1-2 минуты сайт будет доступен по адресу:
   `https://YOUR_USERNAME.github.io/REPO_NAME/`

## 📚 Подробная инструкция

См. файл [GITHUB.md](GITHUB.md) для более детальной информации.

