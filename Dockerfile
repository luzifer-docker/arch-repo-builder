FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:b4aff196620b76886670e8b89e468d89424a5d4871f9236c5f5754f66f68ab39

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
