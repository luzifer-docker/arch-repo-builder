FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:7d268ebacb0c9fd7ea5a48773daf580f5cd6a575cacdd7ab927113c729987d92

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
