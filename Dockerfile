FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:348a8c805261fbbc1c8f6b9856bd97684ac92ecd2491f2ea581d70c2406604e3

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
