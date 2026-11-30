# YazhAcademy / ЯжАкадемия

**Free, self-hosted, offline-first learning platform.**

> Knowledge belongs to everyone.

[English](README.md) · [Русский](README.ru.md)

YazhAcademy lets you create courses from a JSON blueprint or a visual editor, organize modules, lessons, quizzes, embedded images and 3D models, use spaced-repetition flashcards, add books and videos to a local library, track progress, and study without a continuous internet connection.

**Version 1.3.5-rc.1 (public review candidate):** The interface defaults to **English**. Open **Settings → Interface language → Русский** to switch to Russian. The preference is saved in that browser and does not alter course content. All essential interface translation files are packaged locally; no translation service is contacted.

> **Release status:** Source release candidate; 88 automated tests pass, but desktop↔Android sync and some advanced media features are incomplete. See [release readiness](docs/PUBLIC_RELEASE_READINESS.md).

## Quick start

| Platform | Start |
| --- | --- |
| Windows 10/11 x64 | Unzip and double-click `Start_YazhAcademy.cmd` |
| macOS | Unzip and open `Open_YazhAcademy_Mac.command` (you may need to approve execution) |
| Linux desktop | Run `Start_YazhAcademy_Linux.sh` |
| Linux server | Run `bash Start_YazhAcademy_Server.sh` |
| Debian with Docker | `cp .env.example .env && docker compose up -d --build` |

Open **http://127.0.0.1:8765** on the computer running YazhAcademy. The default binding is local only. For iPhone or another device on your own Wi-Fi, explicitly enable LAN access from the Windows launcher or configure the private LAN IP on Linux.

For first-time source installation, Python and its packages (or Docker images) may need to be downloaded. Once installed, **the existing local materials, notes, quizzes and progress work without internet**. External resources such as YouTube links require a connection unless lawfully stored locally.

### Windows without Docker

The Windows `.cmd` script downloads a verified Python installer on first run and installs it to the application directory along with dependencies. Subsequent launches do not require WAN access. The project includes a GitHub Actions workflow for building a Windows portable `.exe`, but the source ZIP is **not** a compiled exe. See [Windows setup (English)](docs/WINDOWS_EN.md).

## Features

- **Course builder:** JSON Schema 1.0/1.1, preview and updates, visual editing, export.
- **Resources:** PDFs, local video/audio, images, text, embedded GLB 3D models, links, SHA-256 file de-duplication.
- **Learning:** course and lesson progress, notes, multiple-choice quizzes, spaced-repetition flashcards (also importable from JSON), search.
- **Knowledge Studio:** topic atlas, graph, timelines, planning, research records, citations, portable knowledge packs.
- **Offline-first:** SQLite, local library, offline readiness checks, backups, no account required.
- **Platform:** Windows/macOS/Linux quick launch, optional Docker Compose on Debian.

**Limitations:** bundled course content remains mostly in Russian; switching the UI language does not machine-translate existing lessons. The 3D viewer supports a useful subset of glTF 2.0 and not every 3D animation extension. There is no guarantee that arbitrary YouTube videos can be downloaded; external imports are opt-in and subject to rights and provider restrictions. This release uses vanilla JavaScript/CSS and `sqlite3`, not the originally proposed React/SQLAlchemy stack.

## Security and privacy

By default the app listens on **127.0.0.1**. There are no sign-in accounts; **never expose the app to the public internet**. Network import is disabled by default and must be explicitly enabled, with rights verification where applicable. Data is stored under `storage/` in source-install mode; **back up this folder before updating**.

## Upgrade

1. Stop the application.
2. Back up `storage/` (preferably to another drive).
3. Extract the new release over program files; **do not remove** `storage`, `.runtime` or `.env`.
4. Start the application and check **Settings → Interface language**.

## Development

```bash
python -m pip install -r backend/requirements.txt
PYTHONPATH=backend:. python -m pytest -q tests
PYTHONPATH=backend:. python tests/browser_i18n_133.py  # optional Chromium / Playwright
```

The code, documentation, and bundled original sample models are distributed under the project license (`LICENSE`). Respect third-party copyrights for resources imported by individual users. See [CONTRIBUTING](CONTRIBUTING.md), [SECURITY](SECURITY.md), [JSON 1.1 documentation](docs/COURSE_JSON_1.1.md), and [roadmap](docs/ROADMAP.md).


## Android pairing (host side)
Open Settings on the host or **Pair Android** in the Windows launcher. Pairing issues a one-time local 8-digit code, but the existing Android 0.11.x app uses another sync protocol and is not yet integrated with this release. See [docs/PAIR_ANDROID.md](docs/PAIR_ANDROID.md).

## Publication and contributing

This repository contains **source code** and does not contain user accounts or hosted services. Read the [release readiness](docs/PUBLIC_RELEASE_READINESS.md), [GitHub publishing guide](docs/GITHUB_PUBLISH.md), [community conduct](CODE_OF_CONDUCT.md) and [security policy](SECURITY.md).
