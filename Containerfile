ARG AKMODS_TAG=coreos-stable-45-7.2.11-300.fc45.x86_64

FROM ghcr.io/ublue-os/akmods:${AKMODS_TAG} AS akmods

FROM ghcr.io/ublue-os/bluefin:stable

ARG IMAGE_VERSION=dev
LABEL org.opencontainers.image.source="https://github.com/Enerzein/bluefin-mac"
LABEL org.opencontainers.image.version="${IMAGE_VERSION}"

RUN --mount=type=bind,from=akmods,src=/rpms,dst=/ctx/rpms \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    dnf5 install -y --disablerepo='*' \
        /ctx/rpms/common/broadcom-wl*.rpm \
        /ctx/rpms/kmods/kmod-wl*.rpm && \
    rm -rf /run/dnf && \
    find /usr/lib/modules -name 'wl.ko*' | grep -q . && \
    ls /usr/lib/modprobe.d/ /etc/modprobe.d/ 2>/dev/null | grep -i broadcom

RUN bootc container lint
