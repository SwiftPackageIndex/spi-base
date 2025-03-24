# nightly-6.1-jammy
# swift-6.1-DEVELOPMENT-SNAPSHOT-2025-03-20-a
FROM swiftlang/swift@sha256:ace168ac74bcb2482df6b1380838c4afd64b151a97382a276c6d85a44777e1c2

# install required tools
RUN apt-get update \
    && apt-get dist-upgrade -y \
    && apt-get install -y \
    ca-certificates tzdata \
    curl git make unzip \
    libjemalloc-dev \
    sqlite3 libsqlite3-dev  `# dependencies for building SPM` \
    libcurl4-openssl-dev    `# Foundation networking` \
    && rm -r /var/lib/apt/lists/*


# install swift toolchain so we can run `swift package dump-package`
# (enable this whenever we need to support an upcoming Swift version before updating the
# base image's swift version)
# WORKDIR /
# RUN mkdir swift-5.4 \
#     && cd swift-5.4 \
#     && curl https://swift.org/builds/swift-5.4-release/ubuntu1804/swift-5.4-RELEASE/swift-5.4-RELEASE-ubuntu18.04.tar.gz \
#     | tar -xvz --strip-components 1
