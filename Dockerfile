# Use official Python image
FROM python:3.13-slim

# Set environment vars
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Create work directory
WORKDIR /app

# Install only the locked runtime dependencies.
COPY --from=ghcr.io/astral-sh/uv:0.13.13 /uv /bin/uv
ENV PATH="/app/.venv/bin:$PATH"

COPY pyproject.toml uv.lock /app/
RUN uv sync --locked --no-dev --no-cache --no-python-downloads

# Copy remaining code
COPY . /app/

EXPOSE 8002

# TODO - switch over to hosted DB
RUN python manage.py migrate

# Run the app
CMD ["gunicorn", "--bind", "0.0.0.0:8002", "dogfood.wsgi:application", "-w", "4", "--log-level", "debug", "--access-logfile", "-", "--error-logfile", "-"]
