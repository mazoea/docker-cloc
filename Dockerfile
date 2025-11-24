FROM alpine:3.22

WORKDIR /opt/src/

RUN apk update && \
    apk info cloc && \
    apk add --no-cache cloc

RUN addgroup -g 1000 user \
    && adduser -D -u 1000 -G user user

USER user

RUN cloc --version

ENTRYPOINT [ "cloc" ]
CMD [ "--version" ]
