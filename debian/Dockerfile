FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y cron curl && rm -rf /var/lib/apt/lists/*
# /etc/cron.d files: no dot in the name, mode 0644, a user field, and a final newline
COPY nightly /etc/cron.d/nightly
RUN chmod 0644 /etc/cron.d/nightly
COPY job.sh /app/job.sh
RUN chmod +x /app/job.sh
COPY start.sh /start.sh
CMD ["/bin/sh", "/start.sh"]
