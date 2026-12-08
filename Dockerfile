# The container stays root: cron needs it to run its jobs
# checkov:skip=CKV_DOCKER_3:cron needs root to run its jobs
# trivy:ignore:DS-0002
# No health check: this batch container serves nothing, and stops if cron does
# trivy:ignore:DS-0026
FROM ubuntu:26.04

# Package versions are not pinned: Ubuntu removes old versions from its archive, which would break the build
# postfix and ca-certificates are listed because --no-install-recommends would leave them out:
# mail needs a transfer agent to send, and HTTPS needs the certificate authorities
# hadolint ignore=DL3008
RUN apt-get update \
	&& apt-get install -y --no-install-recommends ca-certificates cron mailutils postfix python3 \
	&& rm -rf /var/lib/apt/lists/*

COPY . /opt/reviewer-stats
RUN chmod 777 /opt/reviewer-stats
CMD ["cron", "-f"]
