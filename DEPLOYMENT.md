# Deployment Checklist

This repository contains Odoo 19 source code plus deployment templates for `crm.doitrous.com`.

## Current Review Findings

- The folder was not initialized as a Git repository.
- The GitHub target `https://github.com/omary98/crm.git` is reachable and appears to have no refs yet.
- Local Odoo does not currently start because Python dependencies are not installed. The first missing module reported is `babel`.
- No production `.env`, Docker Compose, reverse proxy, TLS, DNS, or Odoo production config was present before these templates.
- No custom CRM module was found outside the standard Odoo addons. The CRM app currently appears to be Odoo's built-in `addons/crm`.

## Required Secrets And Configuration

Create a server-side `.env` from `.env.example` and fill these values:

- `POSTGRES_PASSWORD`: strong PostgreSQL password.
- `ODOO_DB_PASSWORD`: same value as `POSTGRES_PASSWORD` unless using a separately managed database user.
- `ODOO_MASTER_PASSWORD`: strong Odoo database-manager master password.
- `ODOO_DB_NAME`: production database name, recommended `crm`.
- `ODOO_DB_FILTER`: recommended `^crm$` so the public domain can only reach that database.
- `ODOO_WEB_BASE_URL`: `https://crm.doitrous.com`, then set the matching `web.base.url` system parameter inside Odoo after database creation.
- `ODOO_SMTP_*`: SMTP host, port, user, password, and TLS mode for outgoing CRM emails.

Optional keys depend on enabled Odoo modules:

- Google OAuth, Calendar, Gmail, Maps, or reCAPTCHA client IDs/secrets.
- Payment provider keys such as Stripe, PayPal, Adyen, Paymob, Razorpay, or other installed payment modules.
- Odoo IAP credits/account configuration for lead enrichment, SMS, OCR, or other IAP-backed services.
- LDAP/OAuth/SAML settings if external login is required.
- Object storage credentials if attachments will be stored on S3, Google Cloud Storage, Azure, or another provider.

## Infrastructure Still Needed

- A production server or container platform with Docker and Docker Compose.
- DNS access for `doitrous.com`; create an `A` or `CNAME` record for `crm.doitrous.com`.
- HTTPS certificate, typically via Certbot/Let's Encrypt or Cloudflare.
- Nginx or another reverse proxy using `deploy/nginx/crm.doitrous.com.conf`.
- Firewall allowing inbound `80` and `443`; keep Odoo ports `8069` and `8072` bound to localhost.
- Backups for both PostgreSQL data and `/var/lib/odoo` filestore.
- GitHub write access through SSH key, GitHub CLI auth, or a personal access token.

## Basic Launch Flow

1. Push this repository to GitHub.
2. On the server, clone the repository.
3. Copy `.env.example` to `.env` and fill real values.
4. Run `docker compose up -d --build`.
5. Install the Nginx config, issue the TLS certificate, and reload Nginx.
6. Open `https://crm.doitrous.com`, create the `crm` database, and install the CRM app.
7. Configure `web.base.url`, SMTP, users, backups, and any third-party provider keys.
