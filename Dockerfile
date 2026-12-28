FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:975c87d8f7eaa0c125d9a38b61e72c88962a4bb7aec194820a0c22ec8f7333e1

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
