FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:a92025f744e8d1a0acc1a91d4888726c3991232277d2c8820f678c405e172e69

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
