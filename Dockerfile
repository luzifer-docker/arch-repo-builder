FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:7fd3ecfc23a0e5746fe4a1bdc1e90103781d4dfca01a248f7ea967dfcc996b95

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
