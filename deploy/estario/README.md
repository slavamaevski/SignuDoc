# Estario staging of SignuDoc

- Image: `deploy/estario/build-image.sh` (native `next build` with
  `NEXT_OUTPUT=standalone`, then a COPY-only linux/amd64 image pushed to
  `ghcr.io/slavamaevski/signudoc:<sha>`).
- Staging: `compose.staging.yml` lives on the staging host in
  `/opt/signudoc-staging/` next to a `.env` (mode 600) with
  `POSTGRES_PASSWORD`, `BETTER_AUTH_SECRET`, `SETUP_TOKEN`, `CRON_SECRET`
  and the API key `SIGNUDOC_API_KEY` Estario uses. Secrets are never committed.
- Mail goes to Mailpit (STARTTLS with a local CA in `certs/`); nothing leaves
  the host. Mailpit UI: `127.0.0.1:18025` on the host, reach it over ssh.
- Site: https://sign-staging.estario.pro (Cloudflare proxied, Traefik on
  `dokploy-network`).

Upstream releases are merged into `estario` by hand: `main` mirrors
NYLLON-SOFTWARE/SignuDoc, its own update workflow needs GitHub Actions.
