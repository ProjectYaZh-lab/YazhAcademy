## 1.3.5-rc.1 — public-source release candidate (2026-11-30)

- Added DNS-rebinding protection by rejecting untrusted HTTP Host headers (IP/localhost or explicit YAZH_ALLOWED_HOSTS).
- Added direct-launch HTTP response security headers.
- Added 3 new regression tests; full Python suite: 88 tests.
- Added GitHub issue templates, dependency update settings, a community conduct policy, and honest release-readiness matrix.
- Not a completed desktop↔Android sync; the existing Android 0.11.x protocol remains incompatible.

## 1.3.4 — Local Android pairing foundation (14 November 2026)

- Added a one-time LAN pairing code generated from the host, lasting 5 minutes.
- Paired devices list, revocation, token validation, persistent rate limits and browser panel in Settings.
- Windows controller gets a Pair Android button.
- Limited CORS for Android academy.local origin only on pairing claim/info/me.
- Kept the Android 0.11.0 sync protocol explicitly separate until a matching mobile update exists; **no course sync yet**.
- Security and regression tests plus docs/PAIR_ANDROID.md.

## 1.3.3 — English by default, Russian optional (12 November 2026)

- English interface is now the default; switch to Russian in Settings → Interface language. Selection persists in the local browser and requires no account or network service.
- Translated main navigation, course builder, library, knowledge studio, repetition, 3D controls, settings, alerts, confirmation dialogs, and common error messages; added English form placeholders and accessibility labels.
- English starter sample for JSON courses; language-specific date and byte formatting; preserved all user-authored course content and Russian bundled lessons.
- Updated Windows launcher, automatic Python setup messages and macOS/Linux console starter to English; added `Open_YazhAcademy_Mac.command` alias.
- English `README.md`, `CONTRIBUTING.md`, `SECURITY.md`, Windows guide and localization documentation; Russian originals retained.
- Versioned frontend and PWA shell to ensure browsers load new translation assets after upgrading.
- Added browser localization regression tests and static guards for language asset deployment.

Known limitations: some advanced diagnostics or external provider messages may not be localized, and existing bundled course texts are mostly Russian. The initial Windows source setup still requires internet; no actual native Windows/macOS testing was performed here.

## 1.3.2 — исправление дискового пространства и надёжности

- Исправлена ошибочная блокировка маленьких курсов при свободных 7 ГБ на диске 256 ГБ: порог 10% теперь предупреждение, а не запрет.
- Введён системный резерв 1024 МиБ (настраивается в `.env` через `YAZH_MIN_FREE_MB`) и потоковая проверка фактического места для каждой части файла.
- Частичные загрузки удаляются при любой ошибке; ошибка заполнения диска возвращает HTTP 507 вместо ложного успешного ответа.
- Worker проверяет предполагаемый размер загрузки и не повторяет бессмысленно ошибки нехватки места.
- Полная резервная копия предварительно проверяет возможность разместить весь архив; незавершённый ZIP удаляется.
- Имена резервных копий БД больше не совпадают при двух вызовах за одну секунду.
- Повтор/отмена отсутствующих или завершённых заданий теперь возвращают понятные HTTP 404/409 вместо `ok: true`.
- Проверено сохранение совместимости с JSON 1.0/1.1 и прежними базами данных.
- Повторное добавление повреждённого blob восстанавливает правильный файл по SHA-256.
- Неожиданно некорректный JSON валидации/предпросмотра не должен приводить к HTTP 500.
- CI использует изолированное временное хранилище и не может писать в реальную базу установленной ЯжАкадемии.
- Добавлены регрессионные тесты для 256 ГБ / 7 ГБ свободно, ошибок записи и резервного копирования.

## 1.3.1 — карточки повторения внутри JSON курсов

- Поддержка `modules[].lessons[].flashcards` в JSON 1.1.
- Привязка карточек к урокам и автоматическое создание при импорте.
- Безопасное повторное обновление без дублей и потери прогресса; повторное изучение изменённых карточек.
- Тестовый курс `examples/course-with-flashcards.json`.

# История изменений

## 1.3.0 — 12 ноября 2026

- Визуальный конструктор JSON 1.1 для курсов, занятий, заданий, тестов, общей библиотеки, тем и связей.
- WebGL2-просмотрщик GLB/glTF с анимациями, текстурами и управлением клипами; OBJ и STL; резервный 2D-режим.
- Анимированная орбита в примерах и курсе астрономии; новые тесты и документация.


## 1.2.1 — 12 ноября 2026

- Объёмный blueprint JSON 1.1: цели, учебные маршруты, общие ресурсы, задания, проверочные тесты, зависимости, межпредметные связи, узлы и рёбра знания; совместим с JSON 1.0.
- Вложенные компактные файлы внутри JSON (PNG, GLB, PDF, TXT и др.) с проверкой контрольных сумм и автоматической локальной публикацией, пределы 5/8/12 МиБ.
- Пять оригинальных 3D-моделей и пять схем, встроенных в пять обновлённых курсов по 20 уроков.
- Большой междисциплинарный JSON-курс: 100 уроков, 25 модулей, 10 вложений и граф знаний.
- Шесть программ устанавливаются из локального каталога одной кнопкой. На страницах уроков — материалы и 3D, в курсе — цели и связи.
- 56 тестов pytest, Chromium smoke с внутрипроцессным API, валидация встроенных файлов и зависимостей.
- Не включены внешние видеоролики и книги, требующие отдельной лицензии. Онлайн-ссылки не считаются офлайн-файлами.

## 1.2.0 — 12 ноября 2026

- Фирменный логотип в UI, favicon, PWA иконки. Контрастный вариант для тёмной темы.
- 25 идей включены в карту функций: часть полноценно, часть как честно обозначенные базовые инструменты — см. docs/IDEAS_25_STATUS.md.
- Мастерская знаний, атлас и связи, хронологии, исследовательский стол, планировщик, концентрация, базовый 3D-просмотр, пакеты знаний.
- Пять автономных программ по 20 уроков: биология, история науки, сети, математика и астрономия.
- Потоковая загрузка ZIP-пакетов с проверкой SHA-256 без чтения целого архива в память.
- PWA service worker для локальных статических файлов интерфейса.
- 48 серверных тестов и отдельный Chromium smoke test; реальные Windows/macOS/iPhone тесты предстоят.


## 1.1.1 — 12 ноября 2026

- Исправлен переход в новые разделы после обновления (версионирование HTML-ресурсов, запрет кеша, явные сообщения ошибок).
- «Изменить» и «Удалить» добавлены прямо в список «Мои курсы», с подтверждением удаления.
- Нативные быстрые стартеры macOS, Linux desktop и Linux server, независимые от Docker; отдельное Python-окружение; фоновые API и Worker.
- Проверка новых сценариев в браузере Chromium и тест нативного Linux-запуска.

## 1.1.0 — 12 ноября 2026
- Редактирование и удаление курсов из интерфейса, визуальное редактирование модулей и уроков, подтверждения удаления и сохранение прогресса.
- Сохранение пропущенных модулей/уроков/ресурсов в описании курса при отказе от удаления.
- Мировая библиотека: поиск Gutendex / Open Library по ручному запросу, кеш ответов и импорт разрешённых файлов.
- Карточки для интервального повторения; отдельная вкладка и API.
- Ручной импорт разрешённых YouTube-видео из ресурса/урока и автоматическая постановка в очередь из JSON с двойным явным разрешением. Опциональный сторонний yt-dlp, не официальный YouTube API.
- Настройки Windows для включения исходящего сетевого доступа без командной строки (по умолчанию выключено).
- Новые регрессионные тесты, документация, подготовка обновлённого Windows EXE workflow.

## 1.0.2 — исправление сохранения курсов и тестов (12.11.2026)

- Исправлен SQL INSERT вопросов теста: число значений теперь соответствует схеме SQLite.
- Исправлены идентификаторы вопросов при повторном импорте: изменение вопроса не создаёт его дубликат.
- Добавлен тестовый курс биологии с двумя реальными внешними ссылками на видео Crash Course (YouTube), 3 уроками и тестами.
- Добавлен регрессионный тест: проверка JSON, сохранение, список курсов, открытие, прохождение теста и обновление с сохранением прогресса.
- Автоматические внешние загрузки в Windows остаются выключенными; YouTube — ссылка, требующая интернета для просмотра.

## 1.0.1 — Windows Quick Start (12.11.2026)

- Добавлен `Start_YazhAcademy.cmd`: распаковать, дважды нажать, использовать без Docker/WSL/командной строки.
- Автоматическая первоначальная установка официального Python 3.12 в `.runtime` и зависимостей; повторные запуски автономны.
- Оконное управление запуском и остановкой, открытием браузера, просмотром данных и домашним LAN-режимом.
- Принудительно отключены исходящие импорты для Windows GUI; локальные функции работают без WAN.
- Исправлена несовместимость `os.statvfs` с Windows; добавлена остановка Worker через событие.
- Добавлен GitHub Actions workflow сборки автономного Windows x64 EXE с проверкой на Windows.
- Уточнены инструкции и ограничения для пользователей Windows.


## 1.0.0 — 11.11.2026

- По умолчанию все внешние HTTP-импорты отключены, LAN binding без аккаунтов.
- Безопасные обновления JSON-курсов с сохранением прогресса и отдельным подтверждением удаления.
- Система файловых заглушек, которые можно заполнить локальными документами в самом уроке.
- Статистика, избранное, страница очереди задач, улучшенный конструктор и обновлённый адаптивный стиль.
- Проверка URL при валидации, DNS pinning в опциональном импортёре, подтверждение права сохранения.
- DOI, PubMed, YouTube oEmbed — доступные метаданные при явно включённой сети; YouTube video download отсутствует.
- Полный резервный ZIP с манифестом SHA-256 и проверкой целостности.
- Caddy reverse proxy, startup scripts и локальное развертывание.
- Дополнительные backend regression/security tests, JSON Schema 1.0 с запретом неизвестных полей.

## 0.8.0 — предварительная сборка

- Библиотека, SQLite FTS5, заметки, тесты, Worker, резервное копирование.

## 1.2.0 (предварительный выпуск) — 2026-11-12

- Добавлен выбранный бренд ЯжАкадемии: оригинальный ёжик с книгой, favicon.ico, PNG-иконки для разных размеров и web app manifest.
- Добавлены семь новых экранов: мастерская знаний, атлас, хронологии, планировщик, исследовательский стол, 3D-модели, пакеты знаний.
- Добавлено API локальных знаний: CRUD, граф связей, хронологии, сравнение текстов, цитаты, поиск похожих записей по словам, автооглавление и учёт занятий.
- Добавлен безопасный ZIP-экспорт/импорт знаний, описаний курсов и (опционально) локальной библиотеки.
- Добавлен минимальный офлайн GLB/glTF просмотрщик и демо-куб.
- Включено 60 уроков автономных образовательных курсов с контрольными вопросами.
- Добавлено опциональное PWA-кеширование публичных статических файлов; API не кешируется.
- Документированы ограничения реализации 25 идей и несоответствия исходному полному ТЗ, в том числе отсутствие React/SQLAlchemy/Alembic.
