FROM docker.io/library/ubuntu:24.04

RUN apt-get update
RUN apt-get install -y ca-certificates apt-utils
COPY acnext.list /etc/apt/sources.list.d/acnext.list
RUN apt-get update
RUN apt-get install -y anycubicslicernext
RUN apt-get install -y libcanberra-gtk-module
RUN mkdir -p /root/.config

ENTRYPOINT ["/usr/bin/AnycubicSlicerNext"]
