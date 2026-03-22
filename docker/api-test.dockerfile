FROM ghcr.io/userver-framework/ubuntu-24.04-userver:v2.14 AS generator

# install zeromq and cppzmq wrapper
RUN apt install -y libzmq5 cppzmq-dev

RUN if [ ! -z "$(id 1001 2>&1 | grep 'no such')" ] ; then useradd -u 1001 api-test; fi
USER 1001

WORKDIR /app

# # copy only trdparty and cmake
# COPY --chown=1001:1001 ./backend/CMakeLists.txt ./backend/Makefile ./
# COPY --chown=1001:1001 ./backend/third_party ./third_party
#
# # build trdparty libs and remove cache
# RUN make trdparty-only
# RUN rm ./build-release/CMakeCache.txt

# FROM generator AS builder
#
# WORKDIR /app

# copy the rest of files
COPY --chown=1001:1001 ./backend/ .
COPY --chown=1001:1001 ./init ./init

RUN make release

ENTRYPOINT bash

