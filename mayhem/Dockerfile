# syntax=docker/dockerfile:1.7
# Commit image for rellic (LLVM bitcode -> C decompiler). Small form on the org base.
FROM ghcr.io/savantenvs/base:20261023

ARG COMMIT
ARG REPO_URL
ARG SOURCE_DATE_EPOCH
ARG SANITIZER_FLAGS
ARG COVERAGE_FLAGS=
ARG MAYHEM_JOBS=

# rellic's dependencies. Upstream master targets LLVM/Clang 16 (it uses APIs LLVM 17 removed, e.g.
# APInt::getNullValue) via a 1.5 GB cxx-common vcpkg bundle. trixie ships no LLVM 16, so the
# LLVM/Clang 16 packages come from Debian bookworm at their exact final version; the bookworm
# source is pinned to priority 100 so every other package (Z3, glog, gflags, libc) stays trixie's.
USER root
ARG LLVM16_VER=1:16.0.6-15~deb12u1
RUN [ -n "$SOURCE_DATE_EPOCH" ] && repro-sources-list.sh || true ; \
    printf 'Types: deb\nURIs: http://deb.debian.org/debian\nSuites: bookworm\nComponents: main\nSigned-By: /usr/share/keyrings/debian-archive-keyring.gpg\n' \
      > /etc/apt/sources.list.d/bookworm-llvm16.sources ; \
    printf 'Package: *\nPin: release n=bookworm\nPin-Priority: 100\n' > /etc/apt/preferences.d/bookworm-llvm16 ; \
    apt-get update && apt-get install -yq --no-install-recommends \
      llvm-16-dev=${LLVM16_VER} libclang-16-dev=${LLVM16_VER} clang-16=${LLVM16_VER} \
      libz3-dev libgoogle-glog-dev libgflags-dev zlib1g-dev libzstd-dev libxml2-dev libedit-dev libffi-dev \
 && rm -rf /var/lib/apt/lists/*
USER mayhem

WORKDIR /mayhem
COPY --chown=2000:2000 . /mayhem

RUN if [ -x /opt/mayhem/ccache/prefill ]; then /opt/mayhem/ccache/prefill bash mayhem/build.sh; \
    else bash mayhem/build.sh; fi

RUN if [ -f mayhem/test.sh ]; then bash mayhem/test.sh; else echo "no mayhem/test.sh"; fi

LABEL org.opencontainers.image.source="${REPO_URL}" \
      org.opencontainers.image.revision="${COMMIT}" \
      rlenv.tier="commit" \
      rlenv.source_date_epoch="${SOURCE_DATE_EPOCH}" \
      rlenv.user="mayhem"

USER mayhem
WORKDIR /mayhem
