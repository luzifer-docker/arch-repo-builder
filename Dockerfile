FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:3a10331f2a1825fa0c784440e30fdf6f2f54d1780c61a113f220e6859de62e8c

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
