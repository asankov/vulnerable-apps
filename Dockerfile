FROM node:14.17.0

WORKDIR /app

COPY package.json ./
# --- begin vulnerability fix ---
# Upgrade Mercurial to a non-vulnerable version
# Note: Debian Stretch repositories are archived; repoint sources before update to ensure installation succeeds
RUN set -eux; \
    sed -ri 's/deb.debian.org/archive.debian.org/g; s|security.debian.org/debian-security|archive.debian.org/debian-security|g' /etc/apt/sources.list; \
    sed -ri '/stretch-updates/d' /etc/apt/sources.list; \
    apt-get -o Acquire::Check-Valid-Until=false update \
    && apt-get install -y --no-install-recommends python3-pip python3-setuptools python3-wheel python python-pip python-setuptools python-dev build-essential \
    && pip3 install --no-cache-dir --upgrade pip setuptools wheel \
    && pip2 install --no-cache-dir --upgrade "pip<21" "setuptools<45" wheel \
    && pip2 install --no-cache-dir --ignore-installed "mercurial>=4.9.1,<5.0" \
    && rm -rf /var/lib/apt/lists/*
# --- end vulnerability fix ---
RUN npm install

COPY app.js ./

EXPOSE 3000

CMD ["npm", "start"]
