FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:84ddd93ba771b5540c6f0a92627784b34ceb951baae3c9e8f1823c4d4f4b5237

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
