#!/usr/bin/env sh
set -eu

: "${ODOO_MASTER_PASSWORD:?Set ODOO_MASTER_PASSWORD in .env}"
: "${ODOO_DB_PASSWORD:?Set ODOO_DB_PASSWORD in .env}"

: "${ODOO_DB_HOST:=db}"
: "${ODOO_DB_PORT:=5432}"
: "${ODOO_DB_USER:=odoo}"
: "${ODOO_DB_FILTER:=^.*$}"
: "${ODOO_PROXY_MODE:=True}"
: "${ODOO_LIST_DB:=False}"
: "${ODOO_WORKERS:=2}"
: "${ODOO_MAX_CRON_THREADS:=1}"
: "${ODOO_LOG_LEVEL:=info}"
: "${ODOO_WITHOUT_DEMO:=all}"
: "${ODOO_ADDONS_PATH:=/opt/odoo/addons,/opt/odoo/odoo/addons,/mnt/extra-addons}"
: "${ODOO_SMTP_SERVER:=}"
: "${ODOO_SMTP_PORT:=25}"
: "${ODOO_SMTP_SSL:=False}"
: "${ODOO_SMTP_USER:=}"
: "${ODOO_SMTP_PASSWORD:=}"

CONFIG_FILE="${ODOO_CONFIG_FILE:-/tmp/odoo.conf}"

cat > "$CONFIG_FILE" <<EOF
[options]
admin_passwd = ${ODOO_MASTER_PASSWORD}
addons_path = ${ODOO_ADDONS_PATH}
data_dir = /var/lib/odoo
db_host = ${ODOO_DB_HOST}
db_port = ${ODOO_DB_PORT}
db_user = ${ODOO_DB_USER}
db_password = ${ODOO_DB_PASSWORD}
dbfilter = ${ODOO_DB_FILTER}
list_db = ${ODOO_LIST_DB}
proxy_mode = ${ODOO_PROXY_MODE}
workers = ${ODOO_WORKERS}
max_cron_threads = ${ODOO_MAX_CRON_THREADS}
log_level = ${ODOO_LOG_LEVEL}
without_demo = ${ODOO_WITHOUT_DEMO}
smtp_server = ${ODOO_SMTP_SERVER}
smtp_port = ${ODOO_SMTP_PORT}
smtp_ssl = ${ODOO_SMTP_SSL}
smtp_user = ${ODOO_SMTP_USER}
smtp_password = ${ODOO_SMTP_PASSWORD}
EOF

exec "$@" -c "$CONFIG_FILE"
