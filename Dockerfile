FROM node:14.17.0

WORKDIR /app

RUN sed -i 's/deb.debian.org/archive.debian.org/g' /etc/apt/sources.list \
    && sed -i 's|security.debian.org/debian-security|archive.debian.org/debian-security|g' /etc/apt/sources.list \
    && sed -i '/stretch-updates/d' /etc/apt/sources.list \
    && apt-get -o Acquire::Check-Valid-Until=false update \
    && apt-get install -y --no-install-recommends python3-pip python-pip \
    && ln -sf /usr/bin/pip3 /usr/bin/pip \
    && rm -rf /var/lib/apt/lists/*

COPY package.json ./
RUN npm install
# Patch CVE affecting Python package "configobj" for both Python 2 and Python 3
RUN apt-get -o Acquire::Check-Valid-Until=false update \
    && apt-get install -y --no-install-recommends build-essential python-dev python3-dev \
    && pip2 install --no-cache-dir -U setuptools==44.1.1 wheel==0.34.2 \
    && pip2 install --no-cache-dir mercurial==5.2.2 configobj==5.0.8 \
    && pip  install --no-cache-dir -U setuptools==50.3.2 wheel==0.34.2 \
    && pip  install --no-cache-dir mercurial==5.2.2 configobj==5.0.8 \
    && apt-get purge -y build-essential python-dev python3-dev python-configobj \
    && apt-get autoremove -y \
    && rm -rf /var/lib/apt/lists/*

COPY app.js ./

EXPOSE 3000

CMD ["npm", "start"]
