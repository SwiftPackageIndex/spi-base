FROM swiftlang/swift@sha256:64dce17379e0add2acae3a935f8fa3a3bbdbe2232e2a3fa1f1512fa90d25a7f1
    # ^^ swift-5.5-DEVELOPMENT-SNAPSHOT-2021-08-11-a
    # nightly-5.5-focal from https://hub.docker.com/r/swiftlang/swift/tags?page=1&ordering=last_updated
# FROM ubuntu:18.04  # fails (missing system libxml2.so.2)
# FROM vapor/ubuntu:18.04  # fails with invalid linker name in argument '-fuse-ld=gold'

# install required tools
RUN apt-get update && apt-get install -y curl git make unzip

# install swift toolchain so we can run `swift package dump-package`
# (enable this whenever we need to support an upcoming Swift version before updating the
# base image's swift version)
# WORKDIR /
# RUN mkdir swift-5.4 \
#     && cd swift-5.4 \
#     && curl https://swift.org/builds/swift-5.4-release/ubuntu1804/swift-5.4-RELEASE/swift-5.4-RELEASE-ubuntu18.04.tar.gz \
#     | tar -xvz --strip-components 1
