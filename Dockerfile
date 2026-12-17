FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:53d4bfed9f2bd6b56eae2beefb59aac68e8be0a74cf38cde285d99c0b860858f

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
