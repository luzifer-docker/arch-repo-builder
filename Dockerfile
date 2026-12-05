FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:a3f55980e7053ae53a717ea71a6f791ac19f2cc6d085fb784478a92bc6762a6c

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
