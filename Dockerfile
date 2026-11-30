FROM python:3.12-slim

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

RUN groupadd --gid 10001 app \
    && useradd --uid 10001 --gid 10001 --create-home --shell /usr/sbin/nologin app \
    && mkdir -p /app \
    && chown 10001:10001 /app

ENV HOME=/tmp \
    UV_CACHE_DIR=/tmp/.cache/uv

WORKDIR /app
USER 10001:10001

# Install dependencies first (layer caching)
COPY --chown=10001:10001 pyproject.toml ./
RUN uv sync --no-dev --no-install-project

# Copy source
COPY --chown=10001:10001 . .
RUN uv sync --no-dev

ENV UV_NO_SYNC=1

EXPOSE 8000

CMD ["uv", "run", "python", "main.py", "api"]
