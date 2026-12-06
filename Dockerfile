FROM node:lts-alpine

RUN apk upgrade --no-cache libcrypto3 libssl3 

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm install

COPY timer-app.html server.js ./

EXPOSE 3000

CMD ["node","server.js"]
