FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:80996192c4e8bc523e5af08e5f2d57e3f15ab59852568258bc8a51284f89cb67

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
