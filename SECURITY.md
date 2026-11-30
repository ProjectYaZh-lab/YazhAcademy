# YazhAcademy security policy

YazhAcademy is intended for a **trusted local computer or private LAN**. There is **no built-in authentication or account system**. Do not expose port 8765 or any administrative API to the public internet. Anyone who can reach the application may modify its content.

**Default:** bind to 127.0.0.1. External network fetches are disabled unless explicitly opted in. Only import files and videos you are authorized to store. Beware that remote URLs may be unsafe; the importer enforces network and file restrictions but cannot guarantee perfect isolation on every host.

Report suspected security vulnerabilities privately through your repository's security reporting mechanism; do not publish private data, credential dumps, or exploit details in public issues. The repository maintainer should set up GitHub's private vulnerability reporting before public launch.

For backups, copy both SQLite and library blobs to a separate physical disk. Keep Docker, Python and dependencies updated through trusted channels.
