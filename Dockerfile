# Image of the homelab Argo Workflows templates (self-healing, github-token-check in homelab-gitops
# infrastructure/workflows): kubectl plus the tools their scripts call (bash, GNU date, curl, jq,
# nsenter), nothing else. It replaces alpine/k8s (helm, kustomize, aws-cli, ... ~390 Trivy findings
# in code that never ran) and ubuntu:24.04 (heal-host-action, which only needs nsenter).
#
# Tag: <KUBECTL_VERSION>-r<REVISION>, built and pushed once by .github/workflows/image.yml (an
# existing tag is never overwritten, so a node's cached copy is always the published one and heals
# work without internet access). To update:
#   - kubectl: KUBECTL_VERSION and KUBECTL_SHA256 (dl.k8s.io/release/v<version>/bin/linux/amd64/kubectl.sha256),
#     reset REVISION to 1; keep within one minor of the cluster;
#   - base or packages only (the weekly scan reports fixable HIGH/CRITICAL): REVISION + 1;
#   - then point the image: lines in homelab-gitops infrastructure/workflows at the new tag.
FROM alpine:3.25

ARG KUBECTL_VERSION=1.37.4
ARG KUBECTL_SHA256=dbb78632a3ce9f64c5dbe98bf4200d3063ef67f806745cdf95caf0e1497f4ca8
ARG REVISION=1

RUN apk upgrade --no-cache \
 && apk add --no-cache bash ca-certificates coreutils curl jq util-linux-misc \
 && curl -fsSLo /usr/local/bin/kubectl "https://dl.k8s.io/release/v${KUBECTL_VERSION}/bin/linux/amd64/kubectl" \
 && echo "${KUBECTL_SHA256}  /usr/local/bin/kubectl" | sha256sum -c - \
 && chmod 0755 /usr/local/bin/kubectl \
 && kubectl version --client

LABEL org.opencontainers.image.source="https://github.com/alexiscarbillet/homelab-kubectl" \
      org.opencontainers.image.description="kubectl and shell tools for the homelab Argo Workflows templates" \
      org.opencontainers.image.version="${KUBECTL_VERSION}-r${REVISION}"

CMD ["bash"]
