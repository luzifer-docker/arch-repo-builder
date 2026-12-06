FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:889fed131c9c4df764293404c6d668cb543f7aedf04d0f1b4435da3fdbb13267

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
