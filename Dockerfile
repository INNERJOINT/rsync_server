FROM alpine:latest

RUN apk add --no-cache rsync

COPY rsyncd.conf /etc/rsyncd.conf
COPY rsyncd.secrets /etc/rsyncd.secrets
RUN chmod 600 /etc/rsyncd.secrets

EXPOSE 873

CMD ["rsync", "--daemon", "--no-detach"]
