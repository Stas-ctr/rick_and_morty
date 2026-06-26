# Rick & Morty

Flutter-приложение для [Rick and Morty API](https://rickandmortyapi.com).

## Возможности

- Список персонажей с пагинацией и pull-to-refresh
- Поиск, фильтры по статусу и полу, сортировка
- Экран деталей с Hero-анимацией
- Избранное (Hive)
- Светлая и тёмная тема (Material 3)
- Обработка ошибок, пустого списка и отсутствия сети

## Стек

Dart, Flutter, Riverpod, Dio, GoRouter, Hive, cached_network_image, shimmer

## Запуск

```bash
flutter pub get
flutter run
```

## Тесты

```bash
flutter test
```

## Структура

```
lib/
├── core/           # сеть, тема, роутинг, общие виджеты
├── features/
│   ├── characters/ # список, детали, поиск
│   └── favorites/  # локальное избранное
└── shared/         # оболочка с нижней навигацией
```
