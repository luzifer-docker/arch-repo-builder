FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:54ad5b472eab9ec3272449f5544bc535842bc617d44478c6992394674e1054a9

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
