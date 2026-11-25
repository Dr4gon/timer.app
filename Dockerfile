FROM node:lts-alpine

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm install

COPY timer-app.html server.js ./

EXPOSE 3000

CMD ["node","server.js"]
