FROM alpine:3.22
# BusyBox crond passes its environment to jobs; the crontab has no user field
COPY crontab /etc/crontabs/root
COPY job.sh /app/job.sh
RUN chmod +x /app/job.sh
CMD ["crond", "-f", "-l", "8"]
