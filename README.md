# homelab-kubectl

A small image for the homelab's Argo Workflows templates: Alpine with kubectl, bash, GNU coreutils,
curl, jq and nsenter, and nothing else.

- Image: `ghcr.io/alexiscarbillet/homelab-kubectl:<kubectl version>-r<revision>`
- Built by [.github/workflows/image.yml](.github/workflows/image.yml): build, smoke test, Trivy scan,
  then push. An existing tag is never overwritten.
- The update steps are in the [Dockerfile](Dockerfile) header.
