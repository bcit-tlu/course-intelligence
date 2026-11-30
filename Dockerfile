FROM python:3.12-slim

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /app

# Install dependencies first (layer caching)
COPY pyproject.toml ./
RUN uv sync --no-dev --no-install-project

# Copy source
COPY . .
RUN uv sync --no-dev \
    && groupadd --gid 10001 app \
    && useradd --uid 10001 --gid 10001 --create-home --shell /usr/sbin/nologin app \
    && chown -R 10001:10001 /app

ENV HOME=/tmp \
    UV_CACHE_DIR=/tmp/.cache/uv \
    UV_NO_SYNC=1

USER 10001:10001

EXPOSE 8000

CMD ["uv", "run", "python", "main.py", "api"]
