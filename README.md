# Cryp2bus — TEST site

Public URL: https://cryp2bus.github.io/cryp2bus-test/

- Built from `cryp2bus/cryp2bus` branch `develop` by `.github/workflows/deploy-test.yml`
  (polls every 10 minutes; a manual run builds any branch or SHA).
- Talks only to the TEST Supabase project (Frankfurt). Synthetic demo data, no real funds,
  e-mail mode `log` (nothing is sent).
- Every page carries `noindex,nofollow`, `robots.txt` disallows everything, and a TEST banner is shown.
- Repository variables (public values only): `VITE_C2B_SUPABASE_URL`, `VITE_C2B_SUPABASE_KEY`
  (publishable key, public by design), `VITE_LEADS_WEBHOOK_URL`.

PROD (cryp2bus.com) is deployed only from `main` of the main repository and is not affected by this repo.
