| Операция | Вызов или топик | Кто обращается |
|---|---|---|
| [Список ПВЗ](https://github.com/Abe-Mazullin/PVZ_Proj/wiki/API-%D0%A1%D0%BF%D0%B8%D1%81%D0%BE%D0%BA-%D0%9F%D0%92%D0%97) | `GET /api/v1/cards` | Система оформления заказов |
| [Создание карточки](https://github.com/Abe-Mazullin/PVZ_Proj/wiki/API-%D0%A1%D0%BE%D0%B7%D0%B4%D0%B0%D0%BD%D0%B8%D0%B5-%D0%BA%D0%B0%D1%80%D1%82%D0%BE%D1%87%D0%BA%D0%B8) | `POST /api/v1/cards` | Оператор |
| [Изменение карточки](https://github.com/Abe-Mazullin/PVZ_Proj/wiki/API-%D0%98%D0%B7%D0%BC%D0%B5%D0%BD%D0%B5%D0%BD%D0%B8%D0%B5-%D0%BA%D0%B0%D1%80%D1%82%D0%BE%D1%87%D0%BA%D0%B8) | `PATCH /api/v1/cards/{id}` | Оператор |
| [Архивирование карточки](https://github.com/Abe-Mazullin/PVZ_Proj/wiki/API-%D0%90%D1%80%D1%85%D0%B8%D0%B2%D0%B8%D1%80%D0%BE%D0%B2%D0%B0%D0%BD%D0%B8%D0%B5-%D0%BA%D0%B0%D1%80%D1%82%D0%BE%D1%87%D0%BA%D0%B8) | `POST /api/v1/cards/{id}/archive` | Оператор |
| [Kafka — событие архивирования](https://github.com/Abe-Mazullin/PVZ_Proj/wiki/API-Kafka-%D0%90%D1%80%D1%85%D0%B8%D0%B2%D0%B8%D1%80%D0%BE%D0%B2%D0%B0%D0%BD%D0%B8%D0%B5) | `pvz.card-events` | Каталог ПВЗ публикует, система оформления заказов читает |

Примеры используют карточку 112. После первой публикации она появляется в списке, затем оператор меняет её и архивирует. [Сценарий входа в АРМ](https://github.com/Abe-Mazullin/PVZ_Proj/wiki/%D0%90%D1%83%D1%82%D0%B5%D0%BD%D1%82%D0%B8%D1%84%D0%B8%D0%BA%D0%B0%D1%86%D0%B8%D1%8F-%D0%B8-%D0%B0%D0%B2%D1%82%D0%BE%D1%80%D0%B8%D0%B7%D0%B0%D1%86%D0%B8%D1%8F)
