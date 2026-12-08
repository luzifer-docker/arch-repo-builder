FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:a55acca4b3b3f8c2f8b3b2be6fff2a5b07939a492acdd7998a9e7b9a78d2f9b4

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
