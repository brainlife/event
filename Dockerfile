FROM node:16

RUN npm install -g pm2

WORKDIR /app

# install the npm packages in the image; node_modules is in .dockerignore, so COPY doesn't bring them
COPY package.json package-lock.json /app/
RUN npm ci --omit=dev --no-audit --no-fund

COPY . /app

HEALTHCHECK CMD curl --fail http://localhost:8080/health || exit 1

CMD ["pm2-runtime", "start", "api/event.js"]