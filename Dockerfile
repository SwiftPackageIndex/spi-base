# swiftlang/swift:nightly-5.9-focal 2023-09-05
FROM swiftlang/swift@sha256:29e7c55bd479280dcd6261f3c11963d2c9acdb4e6ff1dcf6aa689e79e25ca1ee

# install required tools
RUN apt-get update \
    && apt-get dist-upgrade -y \
    && apt-get install -y \
    ca-certificates tzdata \
    curl git make unzip \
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
