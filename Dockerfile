FROM node:22
WORKDIR /app
COPY package.json ./
COPY package-lock.json ./
RUN npm ci
COPY . .
ENV NODE_ENV=production
RUN useradd --create-home app && find /app -path "*/node_modules" -prune -o -exec chown -h app:app {} +
USER app
EXPOSE 5006
CMD ["sh","-c","exec node index.js"]
