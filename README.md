# Электронная очередь для Насти

Статический сайт для Vercel + Supabase. Все посетители видят одну общую очередь; список обновляется автоматически.

## 1. Подготовить Supabase

1. Откройте свой проект на https://supabase.com/dashboard (или создайте новый).
2. В меню **SQL Editor** создайте запрос, вставьте содержимое `supabase-setup.sql` и нажмите **Run**.
3. Откройте **Project Settings → API** (в некоторых версиях: **Connect**) и скопируйте:
   - Project URL
   - anon / publishable key (это публичный ключ для браузера; `service_role` key НЕ используйте).

## 2. Подключить сайт к базе

Откройте `index.html` и внизу замените значения:
- `ВСТАВЬТЕ_SUPABASE_PROJECT_URL`
- `ВСТАВЬТЕ_SUPABASE_ANON_OR_PUBLISHABLE_KEY`

Сохраните файл.

## 3. Опубликовать на Vercel

Самый простой способ:
1. Создайте новый GitHub repository, например `queue-for-nastya`.
2. Загрузите в него `index.html` (и можно `supabase-setup.sql`, он сайту не нужен).
3. Войдите на https://vercel.com/new и выберите **Import Git Repository**.
4. Выберите репозиторий и нажмите **Deploy**. Framework Preset: **Other**; Build Command и Output Directory оставьте пустыми, либо Output Directory `.`.
5. После публикации Vercel выдаст публичную ссылку вида `https://....vercel.app`.

## Важно

- Не вставляйте `service_role` key в сайт. Используйте только anon/publishable key.
- Сейчас посетители могут добавлять записи и читать очередь. Удаление записей не предусмотрено.
- Для публичной формы без регистрации возможен спам. Для небольшого круга людей этого часто достаточно; при открытой публикации ссылки стоит добавить CAPTCHA/rate limit.
