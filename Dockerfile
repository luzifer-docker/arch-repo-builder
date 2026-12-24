FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:724726554d5eaf1f43e25e6fa85feb676566aebd446de32b0e26c0c6f9ebbf14

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
