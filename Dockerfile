FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:d454f69f602315f2ed81ca9a5e93647e777a30197e5ce5227c028d299eccfebb

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
