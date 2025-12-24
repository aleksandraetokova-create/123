# Инструкция по публикации на GitHub

## Быстрая публикация

### 1. Создание репозитория на GitHub

1. Перейдите на https://github.com/new
2. Заполните:
   - **Repository name:** `techstore` (или другое название)
   - **Description:** `Интернет-магазин электроники`
   - **Visibility:** Public или Private
3. **НЕ** ставьте галочки на "Add a README file", ".gitignore", "license"
4. Нажмите **Create repository**

### 2. Загрузка проекта через командную строку

Откройте терминал (PowerShell, CMD или Git Bash) в папке проекта:

```bash
# Инициализация Git
git init

# Добавление всех файлов
git add .

# Создание первого коммита
git commit -m "Initial commit: TechStore интернет-магазин"

# Добавление удаленного репозитория
# ЗАМЕНИТЕ YOUR_USERNAME и REPO_NAME на свои значения!
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Переименование ветки в main (если нужно)
git branch -M main

# Загрузка на GitHub
git push -u origin main
```

**Пример:**
Если ваш username `ivanov` и репозиторий `techstore`:
```bash
git remote add origin https://github.com/ivanov/techstore.git
```

### 3. Настройка GitHub Pages

1. Откройте ваш репозиторий на GitHub
2. Перейдите в **Settings** (вкладка справа вверху)
3. В левом меню найдите **Pages**
4. В разделе **Source**:
   - Branch: выберите `main`
   - Folder: выберите `/ (root)`
5. Нажмите **Save**
6. Подождите 1-2 минуты
7. Ваш сайт будет доступен по адресу:
   `https://YOUR_USERNAME.github.io/REPO_NAME/`

### 4. Обновление сайта

После внесения изменений в код:

```bash
# Добавить все изменения
git add .

# Создать коммит с описанием
git commit -m "Описание изменений"

# Отправить на GitHub
git push
```

Изменения появятся на сайте через 1-2 минуты.

## Альтернативный способ: через GitHub Desktop

1. Скачайте и установите [GitHub Desktop](https://desktop.github.com/)
2. Войдите в свой аккаунт GitHub
3. File → Add Local Repository
4. Выберите папку проекта
5. Нажмите "Publish repository"
6. Следуйте инструкциям для настройки Pages

## Проверка работы

После публикации проверьте:
- ✅ Главная страница открывается
- ✅ Все изображения загружаются
- ✅ Навигация работает
- ✅ Корзина функционирует
- ✅ Форма заказа работает
- ✅ Галерея фильтруется

## Полезные ссылки

- [GitHub Pages документация](https://docs.github.com/en/pages)
- [Git команды](https://git-scm.com/docs)
- [GitHub Desktop](https://desktop.github.com/)

