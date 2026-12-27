# Contribuer

[![English](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/en/outline.svg)](CONTRIBUTING.en.md)
[![한국어](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ko/outline.svg)](CONTRIBUTING.ko.md)
[![Español](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/es/outline.svg)](CONTRIBUTING.es.md)
[![Tiếng Việt](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/vi/outline.svg)](CONTRIBUTING.vi.md)
[![العربية](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/ar/outline.svg)](CONTRIBUTING.ar.md)
[![Français](https://raw.githubusercontent.com/leejongyoung/egovframe-badge/main/badges/lang/fr/flat.svg)](CONTRIBUTING.fr.md)

## Avant d'ouvrir une pull request

Modifiez les sources de chaque langue dans `docs/`, pas les fichiers générés. `docs/config.yml` définit la langue par défaut. À la racine du dépôt, régénérez les quatre documents et lancez les tests avec Python 3.10 ou une version ultérieure :

```bash
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install PyYAML==6.0.3
python3 scripts/sync_readme.py
python3 -m unittest discover -s tests -v
```

## Sécurité

Ne signalez pas de vulnérabilités dans les issues ; suivez la procédure décrite dans [SECURITY.fr.md](../security/SECURITY.fr.md).
