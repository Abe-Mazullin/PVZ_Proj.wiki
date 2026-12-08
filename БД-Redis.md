[← База данных](https://github.com/Abe-Mazullin/PVZ_Proj/wiki/%D0%91%D0%B0%D0%B7%D0%B0-%D0%B4%D0%B0%D0%BD%D0%BD%D1%8B%D1%85)

Модуль управления доступом хранит одну запись на refresh-сессию. Ключ — `refresh:{session_id}`.

| Атрибут | Тип | Назначение |
|---|---|---|
| `session_id` | Строка | Случайный идентификатор, создаётся при входе. Входит в ключ Redis и refresh-токен. |
| `user_id` | Число | ID сотрудника из `app_user.id` в PostgreSQL. |
| `refresh_token_hash` | Строка | Хэш действующего refresh-токена. При ротации модуль атомарно заменяет его. |
| `expires_at` | Момент времени | Срок окончания сессии, 7 дней от входа. Ротация сохраняет этот срок. |
| `TTL` | Секунды | Срок жизни ключа в Redis. Равен оставшемуся времени сессии. |

[![Модель refresh-сессии Redis][модель]][модель]

[Открыть диаграмму в полном размере][модель] · [Аутентификация и авторизация](https://github.com/Abe-Mazullin/PVZ_Proj/wiki/%D0%90%D1%83%D1%82%D0%B5%D0%BD%D1%82%D0%B8%D1%84%D0%B8%D0%BA%D0%B0%D1%86%D0%B8%D1%8F-%D0%B8-%D0%B0%D0%B2%D1%82%D0%BE%D1%80%D0%B8%D0%B7%D0%B0%D1%86%D0%B8%D1%8F)

[модель]: https://raw.githubusercontent.com/wiki/Abe-Mazullin/PVZ_Proj/assets/database/redis-sessions.png
