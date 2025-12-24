# Инструкция по отправке проекта на GitHub

## Шаг 1: Установка Git (если еще не установлен)

### Windows:
1. Скачайте Git с официального сайта: https://git-scm.com/download/win
2. Установите Git, следуя инструкциям установщика
3. Откройте командную строку или PowerShell

### Проверка установки:
```bash
git --version
```

## Шаг 2: Настройка Git (первый раз)

```bash
git config --global user.name "Ваше Имя"
git config --global user.email "ваш.email@example.com"
```

## Шаг 3: Инициализация репозитория

1. Откройте терминал в папке проекта (`C:\Users\Дмитрий\Desktop\web`)
2. Выполните команды:

```bash
# Инициализация Git репозитория
git init

# Добавление всех файлов в репозиторий
git add .

# Первый коммит
git commit -m "Initial commit: ElectroHub - интернет-магазин электроники"
```

## Шаг 4: Создание репозитория на GitHub

1. Зайдите на https://github.com
2. Войдите в свой аккаунт (или создайте новый)
3. Нажмите кнопку **"New"** (или **"+"** → **"New repository"**)
4. Заполните форму:
   - **Repository name**: `electrohub` (или другое название)
   - **Description**: `Интернет-магазин электроники ElectroHub`
   - Выберите **Public** или **Private**
   - **НЕ** ставьте галочки на "Initialize this repository with a README"
5. Нажмите **"Create repository"**

## Шаг 5: Подключение локального репозитория к GitHub

После создания репозитория GitHub покажет инструкции. Выполните команды:

```bash
# Добавление удаленного репозитория (замените YOUR_USERNAME на ваш username)
git remote add origin https://github.com/YOUR_USERNAME/electrohub.git

# Переименование основной ветки в main (если нужно)
git branch -M main

# Отправка кода на GitHub
git push -u origin main
```

## Шаг 6: Проверка

1. Обновите страницу репозитория на GitHub
2. Вы должны увидеть все файлы проекта

## Дальнейшая работа с проектом

### Добавление изменений:

```bash
# Просмотр изменений
git status

# Добавление измененных файлов
git add .

# Создание коммита
git commit -m "Описание изменений"

# Отправка на GitHub
git push
```

### Просмотр истории коммитов:

```bash
git log
```

## Публикация на GitHub Pages

После отправки проекта на GitHub вы можете опубликовать его бесплатно:

1. Зайдите в настройки репозитория (Settings)
2. Перейдите в раздел **Pages** (в левом меню)
3. В разделе **Source** выберите:
   - Branch: `main`
   - Folder: `/ (root)`
4. Нажмите **Save**
5. Через несколько минут ваш сайт будет доступен по адресу:
   `https://YOUR_USERNAME.github.io/electrohub/`

## Структура файлов проекта

```
web/
├── index.html              # Главная страница
├── product.html            # Страница товара
├── order.html             # Страница заказа
├── gallery.html           # Галерея товаров
├── css/
│   └── style.css          # Стили
├── js/
│   ├── main.js           # Основная функциональность
│   ├── cart.js           # Корзина
│   ├── product.js        # Страница товара
│   ├── product-loader.js # Загрузка товаров
│   ├── order.js          # Форма заказа
│   ├── gallery.js        # Галерея
│   └── products-data.js  # Данные товаров
├── images/               # Изображения
├── .gitignore          # Игнорируемые файлы
├── README.md           # Основная документация
├── DEPLOY.md           # Инструкции по деплою
├── QUICKSTART.md       # Быстрый старт
└── GITHUB.md           # Эта инструкция
```

## Полезные команды Git

```bash
# Просмотр статуса
git status

# Просмотр изменений
git diff

# Отмена изменений в файле
git checkout -- filename

# Просмотр истории
git log --oneline

# Создание новой ветки
git checkout -b feature-name

# Переключение между ветками
git checkout branch-name

# Слияние веток
git merge branch-name
```

## Решение проблем

### Если забыли добавить файл в коммит:
```bash
git add забытый-файл.html
git commit --amend --no-edit
```

### Если нужно отменить последний коммит:
```bash
git reset --soft HEAD~1
```

### Если нужно обновить удаленный репозиторий:
```bash
git pull origin main
```

## Контакты и поддержка

Если возникли вопросы по использованию Git или GitHub, обратитесь к официальной документации:
- Git: https://git-scm.com/doc
- GitHub: https://docs.github.com

