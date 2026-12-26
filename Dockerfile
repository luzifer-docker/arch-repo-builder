FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:e9c488ecb8e7e8df9846c543eadbe3497e7c28715fc74ada702009db6a55d06e

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
