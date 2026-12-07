#!/bin/sh
# Debian's cron doesn't pass the container's environment to jobs: copy what they need into /etc/environment.
printenv | grep -E '^(APP_ENV|DATABASE_URL|PING_URL)=' >> /etc/environment
exec cron -f
