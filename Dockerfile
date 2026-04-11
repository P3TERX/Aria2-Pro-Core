# Define the default version here
ARG BUILDER_IMAGE=debian:12

FROM $BUILDER_IMAGE AS builder

# Ensure we are using the latest package lists for Debian 12
RUN apt-get update && apt-get install -y \
    bash \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /P3TERX/aria2-builder

COPY . .

ENV DEBIAN_FRONTEND=noninteractive
ENV CFLAGS="-D_FILE_OFFSET_BITS=64"
ENV CPPFLAGS="-D_FILE_OFFSET_BITS=64"

# You can override this at build time with --build-arg BUILD_SCRIPT=...
ARG BUILD_SCRIPT=aria2-gnu-linux-build.sh

# Run the build script
RUN bash $BUILD_SCRIPT

FROM scratch

# Ensure the output path matches what your script produces
COPY --from=builder /root/output /
