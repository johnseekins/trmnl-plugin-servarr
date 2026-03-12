# TRMNL Servarr Collector
# Collects data from Servarr apps and sends to TRMNL webhook
#
# Build:
#   docker build -t trmnl-servarr-collector ./collector
#
# Run with config file (recommended for multiple instances):
#   docker run -d \
#     -v ./config.yaml:/app/config.yaml:ro \
#     trmnl-servarr-collector
#
# Run with environment variables (single instance):
#   docker run -d \
#     -e SERVARR_URL=http://sonarr:8989 \
#     -e API_KEY=your-api-key \
#     -e WEBHOOK_URL=https://usetrmnl.com/api/custom_plugins/xxx \
#     -e INTERVAL=900 \
#     trmnl-servarr-collector

FROM python:3.12-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONIOENCODING="utf-8"
ENV LANG="C.UTF-8"
ENV UV_NO_DEV=true

# Copy requirements and install Python dependencies
COPY entrypoint.sh pyproject.toml uv.lock trmnl_collector.py config.example.yaml /app/
RUN pip install --no-cache-dir --upgrade pip wheel uv \
  && uv sync --frozen -q

# Environment variables for single-instance mode (optional)
ENV SERVARR_URL=""
ENV API_KEY=""
ENV WEBHOOK_URL=""
ENV APP_NAME=""
ENV APP_TYPE=""
ENV CALENDAR_DAYS="7"
ENV CALENDAR_DAYS_BEFORE="0"
ENV CALENDAR_ONLY=""
ENV INTERVAL="0"
ENV TZ="UTC"

ENTRYPOINT ["/app/entrypoint.sh"]
