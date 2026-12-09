FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:e829ec34b3ac033cc29a0c7093246459f1ed9a942f6ac871d9923ecdc422c128

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
