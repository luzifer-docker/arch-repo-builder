FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:e981b7e4185b7bc8a5d3f58010063ea947dca5eceebc67add8d038c7b974456e

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
