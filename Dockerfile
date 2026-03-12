FROM node:14.21.3-slim

WORKDIR /app

COPY package.json ./
RUN npm install

COPY app.js ./

EXPOSE 3000

CMD ["npm", "start"]
