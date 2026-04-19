FROM node:20-bookworm-slim

WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev

COPY . .

ENV NODE_ENV=production
ENV PORT=3007
ENV DATA_DIR=/app/data

EXPOSE 3007

CMD ["node", "src/server.js"]
