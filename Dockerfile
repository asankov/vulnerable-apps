## ---------- builder ----------
FROM node:20 AS builder
WORKDIR /app
COPY package*.json ./
# Prefer reproducible installs; fall back to npm install when no lockfile is present
RUN npm ci --only=production || npm install --only=production
COPY app.js ./

## ---------- runtime ----------
FROM node:20-alpine3.19 AS runtime
RUN apk --no-cache upgrade

# create an unprivileged user (UID 10001)
RUN addgroup -S app && adduser -S -g app -u 10001 app
USER app

WORKDIR /app
COPY --from=builder /app /app
EXPOSE 3000
CMD ["node", "app.js"]
