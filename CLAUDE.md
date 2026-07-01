# crudmonkey.in

Personal portfolio + blog site for the domain **crudmonkey.in**, deployed to **Azure Container Apps**.

## Goal

A small, classy, minimalistic site to:
- Serve as a personal portfolio (about, projects).
- Host multiple blog posts / write-ups over time.

No admin panel, no database, no accounts. Content is edited by hand and shipped in the Docker image.

## Architecture decisions (and why)

- **Astro, static output** (`app/`) — chosen for a minimal-JS, fast, classy blog+portfolio. `astro.config.mjs` has `output: "static"`.
- **No database.** Considered SQLite for editable posts without rebuilding, but Azure Container Apps storage is ephemeral by default (no volume mounted) — a local DB would lose data on every restart/redeploy/scale event. Decided against it for cost/simplicity: **blog posts are Markdown files baked into the image at build time.**
- **Blog posts live in `app/src/content/blog/*.md`**, validated via an Astro content collection schema (`app/src/content/config.ts`): `title`, `description`, `pubDate`, `tags`, `draft`.
- **To publish a new post:** add a `.md` file to `app/src/content/blog/`, rebuild the Docker image, push, and redeploy the Container App revision. That's the whole workflow — no CMS.
- **Docker image is multi-stage:** `node:20-alpine` builds the static site, then it's served by `nginx:1.27-alpine` on port 8080 (`app/Dockerfile`, `app/nginx.conf`). Cheapest possible runtime — no Node process, just static files behind nginx.
- **Design:** single global stylesheet (`app/src/styles/global.css`), no CSS framework, no client-side JS beyond what Astro needs (effectively none for this static content). Sans-serif type, blue accent, generous whitespace, subtle hover states on list items — modeled loosely after bhupeshkumar.blog's clean list-based post layout. Each post can optionally set `coverImage` in frontmatter; read time is computed automatically from word count (`app/src/lib/readingTime.ts`). Post list rendering (cover, date, read time, title, description, tags) is shared via `app/src/components/PostListItem.astro`, used on both the homepage and `/blog/`.
- **Homepage (`app/src/pages/index.astro`)** follows the same section structure as bhupeshkumar.blog: hero (name/title/tagline/initials-avatar/social icons) → tech stack grid → featured projects → recent posts → "let's talk" CTA box. Profile info, skills, and the projects list are centralized in `app/src/data/profile.ts` so the homepage and `/projects` page stay in sync — edit that one file to update name, tagline, social links, skills, and projects everywhere. Social/email icons are inline SVGs in `app/src/components/SocialIcon.astro` (no icon-font/JS dependency). No real avatar photo yet — falls back to an initials circle; drop a photo into `app/public/` and swap the avatar markup in `index.astro` when ready.

## Infra (Terraform, repo root)

This repo already contained a Terraform learning project (originally named "invigrid") provisioning a VNet + Azure Container Apps environment + an (Azure SQL Server module, since removed from the wiring). Repurposed for this site:

- `main.tf` / `variables.tf` / `output.tf` — root wiring.
- `modules/vnet` — VNet + subnets (container subnet is VNet-integrated for the Container Apps environment; a `sql` subnet still exists from the original project but is unused now — harmless, kept per user preference rather than ripped out).
- `modules/containerapp` — Container Apps environment + the container app itself. SQL env vars/secrets were removed since there's no DB.
- `modules/sqlserver` — **still present but not wired into `main.tf`** (module block was already commented out). Not used. Leave it alone unless a DB is reintroduced later.
- `environment/prod-app.tfvars` — non-secret vars, renamed from `invigrid-*` to `crudmonkey-*`. **`container_image` is a placeholder (`<your-registry>/crudmonkey-site:latest`) — update it to wherever the image actually gets pushed** (e.g. Azure Container Registry, Docker Hub, ghcr.io) before applying.
- `secret.tfvars` — gitignored, contains `subscription_id` only now. Previously also held a real SQL admin username/password for the old `invigrid-sqlserver` resource; those were removed here since the variables no longer exist. If that Azure SQL Server is still deployed anywhere, consider rotating that password since it lived in plaintext.

Not yet done / left for later:
- No container registry or CI/CD wired up — building and pushing the image is currently manual.
- No custom domain / DNS binding for crudmonkey.in on the Container App — needs a custom domain + managed certificate added in Terraform (`azurerm_container_app_custom_domain`) plus DNS records pointed at the app's FQDN.
- `app/src/data/profile.ts` has placeholder social links (GitHub/LinkedIn/X all point at the bare domains) and one placeholder project — fill in the real URLs/projects.
- No real avatar photo — currently an initials placeholder.

## Local development

```
cd app
npm install
npm run dev
```

## Building the Docker image

```
cd app
docker build -t crudmonkey-site:latest .
docker run -p 8080:8080 crudmonkey-site:latest
```

## Deploying

```
terraform init
terraform apply -var-file="environment/prod-app.tfvars" -var-file="secret.tfvars"
```
