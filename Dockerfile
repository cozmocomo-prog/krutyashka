FROM node:20-alpine

WORKDIR /app

RUN apk add --no-cache unzip

COPY app.zip /tmp/app.zip
RUN unzip -q /tmp/app.zip -d /app && rm /tmp/app.zip

RUN cd server && npm install --omit=dev --no-audit --no-fund

ENV NODE_ENV=production
ENV DISABLE_TLS=1
ENV INLINE_MEDIA=1
ENV PORT=3000

EXPOSE 3000

CMD ["node", "server/src/index.js"]
