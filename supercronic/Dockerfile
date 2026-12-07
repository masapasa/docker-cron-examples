FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y curl ca-certificates && rm -rf /var/lib/apt/lists/*
ARG SUPERCRONIC=v0.2.52
RUN ARCH=$(dpkg --print-architecture) \
 && curl -fsSLo /usr/local/bin/supercronic "https://github.com/aptible/supercronic/releases/download/${SUPERCRONIC}/supercronic-linux-${ARCH}" \
 && chmod +x /usr/local/bin/supercronic
COPY job.sh /app/job.sh
RUN chmod +x /app/job.sh
# standard 5-field lines, no user field; output goes to stdout by itself
COPY crontab /crontab
CMD ["supercronic", "/crontab"]
