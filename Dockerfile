FROM node:20-alpine
WORKDIR /app
COPY package.json ./
COPY server.js ./
COPY index.html ./
COPY suites.json ./
COPY images/ ./images/
EXPOSE 8080
CMD ["node", "server.js"]
