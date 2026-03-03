FROM node:14.17.0

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    dpkg=1.18.26 \
    libelf1=0.168-1+deb9u1 \
    libexpat1=2.2.0-2+deb9u4 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json ./
RUN npm install

COPY app.js ./

EXPOSE 3000

CMD ["npm", "start"]
