# Python Demo App

[![Security](https://github.com/jineshptl/python-demo-app/actions/workflows/security.yml/badge.svg?branch=main)](https://github.com/jineshptl/python-demo-app/actions/workflows/security.yml)

Checked by [security-platform](https://github.com/jineshptl/security-platform).

A small Flask app with a full pipeline.

A pull request can merge only if:

- the tests pass
- the app builds and starts
- the scan finds no serious vulnerability or secret

After the merge, the image is published to GitHub's registry.

## Run

```bash
pip install -r requirements.txt
gunicorn app:app
curl http://127.0.0.1:8000/health
```
