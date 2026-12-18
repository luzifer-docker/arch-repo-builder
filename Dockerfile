FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:361ca10b2a67b57a479c92ef8a5cb029c5612928731424a31c50e836590c7a00

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
