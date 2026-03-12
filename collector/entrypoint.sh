#!/bin/bash
set -eo pipefail

# Check if config file exists
if [[ -f "/app/config.yaml" ]]; then
    echo "Starting with config file..."
    exec python /app/trmnl_collector.py --config /app/config.yaml
fi

# Fall back to environment variables (single instance mode)
if [[ -z "$SERVARR_URL" || -z "$API_KEY" ]]; then
    echo "ERROR: Either mount a config.yaml file or provide SERVARR_URL and API_KEY environment variables"
    exit 1
fi

# Build command arguments from environment variables
ARGS="-u $SERVARR_URL -k $API_KEY"

if [[ -n "$WEBHOOK_URL" ]]; then
    ARGS="$ARGS -w $WEBHOOK_URL"
fi

if [[ -n "$APP_NAME" ]]; then
    ARGS="$ARGS -n $APP_NAME"
fi

if [[ -n "$APP_TYPE" ]]; then
    ARGS="$ARGS -t $APP_TYPE"
fi

if [[ -n "$CALENDAR_DAYS" ]]; then
    ARGS="$ARGS -d $CALENDAR_DAYS"
fi

if [[ -n "$CALENDAR_DAYS_BEFORE" && "$CALENDAR_DAYS_BEFORE" != "0" ]]; then
    ARGS="$ARGS -b $CALENDAR_DAYS_BEFORE"
fi

if [[ -n "$CALENDAR_ONLY" && "$CALENDAR_ONLY" == "true" ]]; then
    ARGS="$ARGS -c"
fi

if [[ -n "$INTERVAL" && "$INTERVAL" != "0" ]]; then
    ARGS="$ARGS -i $INTERVAL"
fi

if [[ -n "$TZ" ]]; then
    ARGS="$ARGS -z $TZ"
fi

# Run the Python collector
# shellcheck disable=SC2086
exec python /app/trmnl_collector.py $ARGS
