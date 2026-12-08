Система оформления запрашивает список опубликованных ПВЗ по HTTPS, когда покупатель открывает выбор пункта выдачи.

### Запрос

```http
GET /api/v1/cards?city_code=EKB&availability_status=AVAILABLE&page=1&page_size=20
Authorization: Bearer <service_token>
```

Фильтры по городу и статусу необязательны. По умолчанию `page=1`, `page_size=20` (от 1 до 100) и сортировка по адресу по возрастанию. `sort_dir=desc` меняет направление. При равном адресе порядок задаёт ID по возрастанию.

### Ответ 200

```json
{
  "data": [{
    "id": 112, "version": 1, "city_code": "EKB",
    "address": "ул. Клёновая, 14", "availability_status": "AVAILABLE",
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
  }],
  "page": 1, "page_size": 20, "has_next": false
}
```

### Ошибки и особые случаи

| Условие | HTTP | Код или результат |
|---|---|---|
| Недопустимый параметр | 400 | `VALIDATION_ERROR` и имя параметра |
| Токен отсутствует или недействителен | 401 | `UNAUTHENTICATED` |
| У потребителя нет права чтения | 403 | `FORBIDDEN` |
| Пустая страница | 200 | `data: []` |

### Алгоритм

1. Фронт обращается к бэкенду оформления заказов. Он передаёт фильтры каталогу.
2. Каталог проверяет доступ и параметры, отбирает текущие версии опубликованных карточек, исключает архивные, применяет фильтры и сортировку.
3. Каталог возвращает страницу. Бэкенд оформления передаёт фронту данные для показа.
