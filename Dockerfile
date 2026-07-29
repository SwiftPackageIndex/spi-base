FROM swiftlang/swift@sha256:805c5f57d2cb73adfee6821813afbc411d414e885122dd13a741c5192e74ce57 # swift-6.4.x-DEVELOPMENT-SNAPSHOT-2026-07-23-a swiftlang/swift:nightly-6.4.x-jammy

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
