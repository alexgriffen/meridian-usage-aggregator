# syntax=docker/dockerfile:1.7
FROM python:3.13-slim AS base
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app

# psycopg[binary] ships prebuilt wheels with libpq bundled, and the remaining
# deps are pure-Python — so no system toolchain / libpq-dev is needed.

COPY services/usage-aggregator/pyproject.toml ./
COPY services/usage-aggregator/src ./src
RUN pip install --no-cache-dir -e .

CMD ["python", "-m", "usage_aggregator"]
