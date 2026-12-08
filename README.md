## Setup of Environment

Install uv, then create the project's Python 3.13 environment and sync the
locked dependencies.

```shell
uv python install 3.13
uv sync --locked --managed-python
uv run --locked python manage.py migrate
uv run --locked python manage.py createsuperuser
uv run --locked python manage.py runserver 8002
```

For IntelliJ, select `.venv/bin/python` as the project interpreter.

```shell
uv run --locked pytest -v
uv run --locked mypy .
uv run --locked black .
```

Alternatively, run Gunicorn with
`uv run --locked gunicorn --bind 0.0.0.0:8002 dogfood.wsgi -w 1`.

---

### Building the docker image

```shell
docker build -t django-dog-food .

docker run -it --rm -p 8002:8002 django-dog-food 
```

What it looks like when the docker container starts
```shell
❯ docker run -it --rm -p 8002:8002 django-dog-food 

[2025-05-18 20:19:39 +0000] [1] [INFO] Starting gunicorn 23.0.0
[2025-05-18 20:19:39 +0000] [1] [INFO] Listening at: http://0.0.0.0:8002 (1)
[2025-05-18 20:19:39 +0000] [1] [INFO] Using worker: sync
[2025-05-18 20:19:39 +0000] [12] [INFO] Booting worker with pid: 12
[2025-05-18 20:19:39 +0000] [13] [INFO] Booting worker with pid: 13
[2025-05-18 20:19:39 +0000] [14] [INFO] Booting worker with pid: 14
[2025-05-18 20:19:39 +0000] [15] [INFO] Booting worker with pid: 15
```

### How I created the service

The Django project was generated with `django-admin startproject dogfood`
and then flattened into the current layout.

You need to get mypy setup, add initial mypy.ini
```
[mypy]
# Global mypy settings (if any)
plugins =
    mypy_django_plugin.main

[mypy.plugins.django-stubs]
django_settings_module = "dogfood.settings"
```

Setup a .gitignore file

Get the Django app going

```shell
uv run --locked python manage.py startapp foodtracker

❯ tree
.
├── db.sqlite3
├── django-dog-food.iml
├── dogfood
│   ├── asgi.py
│   ├── __init__.py
│   ├── settings.py
│   ├── urls.py
│   └── wsgi.py
├── foodtracker
│   ├── admin.py
│   ├── apps.py
│   ├── __init__.py
│   ├── migrations
│   │   └── __init__.py
│   ├── models.py
│   ├── tests.py
│   └── views.py
├── manage.py
├── mypy.ini
├── pyproject.toml
├── uv.lock
└── README.md
```

NOTE - we still haven't dealt with the database (notice the sqlite3 file)
