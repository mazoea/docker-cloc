FROM alpine:3.21

RUN apk update && \
    apk add --no-cache cloc && \
    rm -rf /var/cache/apk/*

WORKDIR /opt/src/

RUN adduser -D maz
USER maz
RUN cloc --version

ENTRYPOINT [ "cloc" ]
CMD [ "--version" ]
