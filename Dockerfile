FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:d118118bf0c552ec7cf382ed62e091757837f818e5bda3b8faca8e9355b01dc1

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
