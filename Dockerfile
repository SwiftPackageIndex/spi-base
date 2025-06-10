# swiftlang/swift:nightly-6.2-jammy swift-6.2-DEVELOPMENT-SNAPSHOT-2025-05-30-a
FROM swiftlang/swift@sha256:c40cd00d376c8a06fd4769cadd6d6cfa7c205275437b795b564ecea3d8b8f913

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
