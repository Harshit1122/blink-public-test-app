FROM node:22-alpine

ENV NODE_ENV=production \
    PORT=5006

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --omit=dev && npm cache clean --force

COPY . .

RUN addgroup -S publictest && adduser -S publictest -G publictest && chown -R publictest:publictest /app

USER publictest

EXPOSE 5006

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -qO- http://127.0.0.1:${PORT}/ >/dev/null 2>&1 || exit 1

CMD ["npm", "start"]