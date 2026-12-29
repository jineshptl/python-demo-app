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

## How it works

    pull request -> test, build, scan -> merge -> publish image

## Files

- `app.py`: the app, it only has `/health`
- `test_app.py`: checks that `/health` works
- `requirements.txt`: packages the app needs
- `requirements-dev.txt`: packages for testing
- `Dockerfile`: builds the image, does not run as root
- `.dockerignore`: keeps other files out of the image
- `check-image.sh`: builds the image, starts it, checks `/health`
- `.github/workflows/ci.yml`: test, build and publish
- `.github/workflows/security.yml`: runs the security scan
