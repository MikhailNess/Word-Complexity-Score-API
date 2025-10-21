# Word Complexity Score API

API для расчета "сложности" слов на основе количества синонимов, антонимов и определений.

**Формула:** `complexity_score = (synonyms_count + antonyms_count) / definitions_count`

## Установка

1. Установите зависимости:
```bash
bundle install
```

2. Настройте базу данных:
```bash
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed
```

3. Убедитесь, что Redis запущен:
```bash
redis-cli ping  # должен вернуть PONG
```

4. Запустите приложение:
```bash
bin/dev
```

API будет доступно на `http://localhost:3000`

## API

### POST /complexity-score

Отправить список слов для анализа.

```bash
curl -X POST http://localhost:3000/complexity-score \
  -H "Content-Type: application/json" \
  -d '["happy", "joyful", "sad", "angry", "beautiful"]'
```

Ответ:
```json
{
  "job_id": "abc123xyz"
}
```

### GET /complexity-score/:job_id

Получить статус и результаты задачи.

```bash
curl http://localhost:3000/complexity-score/abc123xyz
```

Ответ (в процессе):
```json
{
  "status": "pending"
}
```

Ответ (готово):
```json
{
  "status": "completed",
  "result": {
    "happy": 3.0,
    "joyful": 0.0,
    "sad": 1.8,
    "angry": 4.0,
    "beautiful": 13.5
  }
}
```

## Настройка слов для анализа

Вы можете изменить этот список на свои слова. После изменения запустите:
```bash
bin/rails db:seed
```

## Технологии

- Ruby 3.x
- Rails 8.0.3
- SQLite3
- Sidekiq + Redis
- [API](https://api.dictionaryapi.dev/api/v2/entries/en/<word>)
