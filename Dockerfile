FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:aa73e8064bcfb17da8e6eff6ec73372a01ffd235bd303b5bea9f681cbc610fdf

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
