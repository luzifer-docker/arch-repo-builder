FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:12f6b87723d2a5968e28cdb4485399bc98d6fb284bcacdd9cd293a34ed85f12f

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
