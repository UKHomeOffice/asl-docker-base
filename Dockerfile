FROM node:24.24.0-alpine

RUN apk add shadow --no-cache
RUN apk upgrade --no-cache
RUN npm install -g npm@12.2.3

RUN usermod -s /sbin/nologin node

RUN addgroup -S app
RUN adduser -S app -G app -u 999 -h /app/
RUN chown -R app:app /app/

WORKDIR /app

CMD node index.js
