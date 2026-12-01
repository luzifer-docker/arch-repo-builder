FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:c555b5cd4bcd0e2a38e1419c69949b908c2dd78fce1563d0c10463130ec2e560

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
