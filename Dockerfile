FROM node:14.21.3-bullseye-slim

WORKDIR /app

RUN apt-get update && apt-get -y upgrade && rm -rf /var/lib/apt/lists/*

COPY package.json ./
RUN npm install

COPY app.js ./

EXPOSE 3000

CMD ["npm", "start"]
