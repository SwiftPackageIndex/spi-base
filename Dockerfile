FROM swift:6.3.1-jammy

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
