FROM node:14.21.3
# --- remediate CVE(s) in mercurial 4.8.2 ---
RUN set -eux; \
    sed -i 's|deb.debian.org|archive.debian.org|g' /etc/apt/sources.list; \
    sed -i 's|security.debian.org|archive.debian.org|g' /etc/apt/sources.list || true; \
    sed -i '/^deb .*buster-updates/s|^|# |' /etc/apt/sources.list || true; \
    apt-get -o Acquire::Check-Valid-Until=false update; \
    apt-get purge -y mercurial || true; \
    apt-get install -y --no-install-recommends ca-certificates build-essential python2 python-pip python-setuptools python2-dev; \
    pip2 install --no-cache-dir --disable-pip-version-check "mercurial==4.9.1" --global-option='--pure'; \
    rm -rf /var/lib/apt/lists/*
# --- end remediation block ---

WORKDIR /app

COPY package.json ./
RUN npm install

COPY app.js ./

EXPOSE 3000

CMD ["npm", "start"]
