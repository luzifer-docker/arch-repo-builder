FROM ghcr.io/luzifer-docker/archlinux:latest@sha256:00392ef26e7848c2ecff95d0b06b6cb764c65fba3e24711b4303367b6abd76b4

COPY build.sh /usr/local/bin/
RUN bash /usr/local/bin/build.sh

VOLUME ["/src", "/repo", "/config"]
WORKDIR /src

COPY run.sh /usr/local/bin/
COPY getkeys.sh /usr/local/bin/

ENTRYPOINT ["/usr/local/bin/run.sh"]
