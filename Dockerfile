# swiftlang/swift:nightly-6.2-jammy swift-6.2-DEVELOPMENT-SNAPSHOT-2025-07-09-a
FROM swiftlang/swift@sha256:5765a1bd4c7ff05e35a1095598a70bcaf6a5a8e3e8fc48141e5cb0307a295852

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

# install xcbeautify
ARG XCBEAUTIFY_VERSION=2.28.0
RUN git clone https://github.com/cpisciotta/xcbeautify.git
RUN cd xcbeautify && git checkout $XCBEAUTIFY_VERSION && make install
RUN cd .. && rm -rf xcbeautify
