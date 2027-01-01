FROM scratch

ARG DISK_IMAGE
COPY --chown=107:107 ${DISK_IMAGE} /disk/disk.qcow2
