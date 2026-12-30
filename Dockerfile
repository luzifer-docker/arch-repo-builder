FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:fd20b9ffc7dc1dc45af68afd1b2ba9d21452b837a819da9790a493bd7fff5473

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
