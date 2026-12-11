FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:2a9211cdbfc378a8f95c9748b035fe921fd49712eecd99bcd510ab6b25d49408

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
