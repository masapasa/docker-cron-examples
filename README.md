# Cron in Docker: three setups that work

Cron jobs inside a container fail quietly in a few specific ways. This repo has three minimal setups that avoid them, and CI checks every week that each one runs its job and that the job sees the container's environment variables.

[![test](https://github.com/masapasa/docker-cron-examples/actions/workflows/test.yml/badge.svg)](https://github.com/masapasa/docker-cron-examples/actions/workflows/test.yml)

| Setup | Environment variables reach the job? | Notes |
|---|---|---|
| [`debian/`](debian) — Debian's `cron -f` | **No**, until copied into `/etc/environment` at start ([`start.sh`](debian/start.sh)) | `/etc/cron.d` files need a user field, no dot in the name, mode 0644 and a final newline |
| [`alpine/`](alpine) — BusyBox `crond -f` | Yes | crontab in `/etc/crontabs/root`, no user field |
| [`supercronic/`](supercronic) — [supercronic](https://github.com/aptible/supercronic) | Yes | made for containers: logs job output and results to stdout, handles SIGTERM |

```sh
docker build -t cron-debian debian
docker run --rm -e APP_ENV=production cron-debian   # prints "job ran, APP_ENV=[production]" every minute
```

What we saw with plain Debian cron and no `/etc/environment` step: `APP_ENV=[]` and `PATH=/usr/bin:/bin`. Jobs log to `/proc/1/fd/1` so their output shows up in `docker logs`.

The full write-up, including the `/etc/cron.d` file name and newline rules: **https://crondoctor.site/guides/cron-in-docker/**

## Knowing when the job stops running

Everything above fails without an error: the container is up and the job hasn't run for a week. A heartbeat catches it. End the job's line with a ping that carries the exit code and the output, for example with [CronDoctor](https://crondoctor.site/) (free for 5 jobs):

```
17 3 * * * root /app/nightly.sh > /tmp/nightly.log 2>&1; code=$?; cat /tmp/nightly.log >> /proc/1/fd/1; curl -fsS -m 10 --retry 3 --data-binary @/tmp/nightly.log https://crondoctor.site/api/ping/YOUR_TOKEN/$code
```

## License

MIT. By Nubri GmbH, the company behind CronDoctor.
