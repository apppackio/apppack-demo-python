# AppPack Demo App (Python)

A simple "Hello World" Python application for [AppPack](https://apppack.io).

## Local development

This app uses [uv](https://docs.astral.sh/uv/) to manage dependencies.

```bash
uv sync
uv run python -m unittest tests.py
uv run flask --app app run
```

## Deploying

AppPack builds the app with the `heroku/python` buildpack. It detects `uv.lock` and installs the locked dependencies, and the Python version comes from `.python-version`. Use `uv add <package>` to add dependencies and commit the updated `pyproject.toml` and `uv.lock`.
