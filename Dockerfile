FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:47dfd6e73ed86585f8c2a99021ca55d247b4dac9fa069a36ab6fb255cdbce4d8

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
