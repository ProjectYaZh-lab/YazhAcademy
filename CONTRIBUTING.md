# Contributing to YazhAcademy

Thanks for helping improve this free, offline-first education platform! Bug reports, new course formats, translations, accessibility fixes, and tests are welcome.

1. Open an issue describing the problem or proposed improvement.
2. Fork the repository and create a focused branch.
3. Add tests for new behavior or bug fixes.
4. Run `PYTHONPATH=backend:. python -m pytest -q tests` before submitting.
5. Submit a pull request with a concise explanation and screenshots where relevant.

**Translations:** The UI translation layer lives in `frontend/i18n.js`, with Russian source strings and English translations. Add translations for new UI labels and notifications when modifying or creating views. Update the browser i18n tests. Do not automatically translate user-authored course content.

Never commit credentials, personal files, private data, copyrighted books or videos without redistribution rights.
