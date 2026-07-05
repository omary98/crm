FROM python:3.12-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        curl \
        fontconfig \
        gcc \
        git \
        libffi-dev \
        libfreetype6-dev \
        libfribidi-dev \
        libharfbuzz-dev \
        libjpeg62-turbo-dev \
        libldap2-dev \
        libopenjp2-7-dev \
        libpq-dev \
        libsasl2-dev \
        libssl-dev \
        libwebp-dev \
        libxcb1 \
        libxml2-dev \
        libxslt1-dev \
        wkhtmltopdf \
        xfonts-75dpi \
        xfonts-base \
        zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/odoo

COPY requirements.txt ./
RUN pip install --upgrade pip \
    && pip install -r requirements.txt

COPY . /opt/odoo
COPY deploy/entrypoint.sh /usr/local/bin/odoo-entrypoint

RUN useradd --create-home --home-dir /var/lib/odoo --shell /usr/sbin/nologin odoo \
    && mkdir -p /mnt/extra-addons /var/log/odoo \
    && chown -R odoo:odoo /opt/odoo /mnt/extra-addons /var/lib/odoo /var/log/odoo \
    && chmod +x /usr/local/bin/odoo-entrypoint

USER odoo

EXPOSE 8069 8072

ENTRYPOINT ["odoo-entrypoint"]
CMD ["./odoo-bin"]
