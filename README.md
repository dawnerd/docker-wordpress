# docker-wordpress (memcached)

Minimal image extending the official `wordpress` image and enabling the PHP `memcached` extension.

## Local build

```bash
docker build -t docker-wordpress-memcached:local .
```

## GitHub Actions

The workflow builds and publishes to GHCR as `ghcr.io/<owner>/<repo>:latest`.
It runs on PRs (including Dependabot PRs) and on merges to `main`.

## Dependabot

Dependabot watches the `FROM wordpress:latest@sha256:...` digest in `Dockerfile` and will open a PR when the digest changes.

If GitHub "Allow auto-merge" is enabled for the repo, Dependabot PRs are auto-approved and set to auto-merge once required checks pass.
