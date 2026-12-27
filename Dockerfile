FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:e72301f798062daa89ae8ffcdfa06960a04d0d7ec4ee8e239810a53775e55419

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
