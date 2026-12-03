# Legion-Control — карта репозитория

Диагностика и управление Android-устройством. Карта охватывает основные точки входа ветки `main`.

## Где искать по задаче

| Задача | С чего начать |
|---|---|
| Главный экран и разделы | [LegionHubActivity.kt](app/src/main/java/dev/lolokeksu/legioncontrol/LegionHubActivity.kt) → [UNIFIED-FEATURE-MAP.md](docs/UNIFIED-FEATURE-MAP.md) → [UNIFIED-ARCHITECTURE-0.2.0.md](docs/UNIFIED-ARCHITECTURE-0.2.0.md) |
| Архив измерений батареи | [BatteryLabArchive.kt](app/src/main/java/dev/lolokeksu/legioncontrol/BatteryLabArchive.kt) → [BatteryLabArchiveInstrumentedTest.kt](app/src/androidTest/java/dev/lolokeksu/legioncontrol/BatteryLabArchiveInstrumentedTest.kt) |
| Нативное ядро и проверка сборки | [lib.rs](rust-core/src/lib.rs) → [android.yml](.github/workflows/android.yml) |
| Резервная копия и приёмка | [FullBackupInstrumentedTest.kt](app/src/androidTest/java/dev/lolokeksu/legioncontrol/FullBackupInstrumentedTest.kt) → [TESTING-LEVELS.md](TESTING-LEVELS.md) |

## Дерево ключевых файлов

- [.github/workflows/](.github/workflows)
  - [android.yml](.github/workflows/android.yml)
- [app/src/](app/src)
  - [androidTest/java/dev/lolokeksu/legioncontrol/](app/src/androidTest/java/dev/lolokeksu/legioncontrol)
    - [BatteryLabArchiveInstrumentedTest.kt](app/src/androidTest/java/dev/lolokeksu/legioncontrol/BatteryLabArchiveInstrumentedTest.kt)
    - [FullBackupInstrumentedTest.kt](app/src/androidTest/java/dev/lolokeksu/legioncontrol/FullBackupInstrumentedTest.kt)
  - [main/java/dev/lolokeksu/legioncontrol/](app/src/main/java/dev/lolokeksu/legioncontrol)
    - [BatteryLabArchive.kt](app/src/main/java/dev/lolokeksu/legioncontrol/BatteryLabArchive.kt)
    - [LegionHubActivity.kt](app/src/main/java/dev/lolokeksu/legioncontrol/LegionHubActivity.kt)
- [docs/](docs)
  - [UNIFIED-ARCHITECTURE-0.2.0.md](docs/UNIFIED-ARCHITECTURE-0.2.0.md)
  - [UNIFIED-FEATURE-MAP.md](docs/UNIFIED-FEATURE-MAP.md)
- [PROJECT.md](PROJECT.md)
- [README.md](README.md)
- [rust-core/src/lib.rs](rust-core/src/lib.rs)
- [TESTING-LEVELS.md](TESTING-LEVELS.md)

## Как продолжить работу

Чтобы посмотреть остальные отслеживаемые файлы выбранной части проекта, выполните из корня:

```sh
git ls-files -- app/src/main/java/dev/lolokeksu/legioncontrol
```

Структура сверена с коммитом `8c1b3a957856`. При продолжении в другой ревизии проверьте, какие пути добавились, исчезли или переехали:

```sh
git diff --name-status --diff-filter=ADR -M 8c1b3a957856 HEAD
```

При переносе указанного файла или появлении нового основного модуля обновите его маршрут в этой карте вместе с изменением.
