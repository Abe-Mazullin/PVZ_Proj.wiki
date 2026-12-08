Оператор создаёт карточку ПВЗ. После сохранения она попадает на первую модерацию.

### Запрос

```http
POST /api/v1/cards
Authorization: Bearer <operator_jwt>
Content-Type: application/json

{
  "city_code": "EKB",
  "address": "ул. Клёновая, 14",
  "availability_status": "AVAILABLE",
  "schedule": {
    "time_zone": "Asia/Yekaterinburg",
    "days": [
      {"day_of_week": 1, "is_day_off": false, "start_of_day": "09:00", "end_of_day": "20:00"},
      {"day_of_week": 2, "is_day_off": false, "start_of_day": "09:00", "end_of_day": "20:00"},
      {"day_of_week": 3, "is_day_off": false, "start_of_day": "09:00", "end_of_day": "20:00"},
      {"day_of_week": 4, "is_day_off": false, "start_of_day": "09:00", "end_of_day": "20:00"},
      {"day_of_week": 5, "is_day_off": false, "start_of_day": "09:00", "end_of_day": "20:00"},
      {"day_of_week": 6, "is_day_off": false, "start_of_day": "09:00", "end_of_day": "20:00"},
      {"day_of_week": 7, "is_day_off": true, "start_of_day": null, "end_of_day": null}
    ]
  }
}
```

### Ответ 201

```json
{"id": 112, "version": 1, "publication_state": "PENDING_REVIEW"}
```

### Ошибки и особые случаи

| Условие | HTTP | Код или результат |
|---|---|---|
| Обязательное поле отсутствует или значение недопустимо | 400 | `VALIDATION_ERROR` |
| Токен отсутствует или недействителен | 401 | `UNAUTHENTICATED` |
| Нет права на операцию | 403 | `FORBIDDEN` |

### Алгоритм

1. Проверить право оператора на создание и данные карточки.
2. Сохранить карточку с версией 1 и состоянием «На модерации».
3. Вернуть ID, версию и состояние публикации.
