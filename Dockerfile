FROM node:14.21.3

WORKDIR /app

RUN apt-get update && \
    apt-get upgrade -y dpkg libelf1 libexpat1 && \
    rm -rf /var/lib/apt/lists/*

COPY package.json ./
RUN npm install

COPY app.js ./

EXPOSE 3000

CMD ["npm", "start"]
