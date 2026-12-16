FROM 123456789012.dkr.ecr.us-east-1.amazonaws.com/docker-hub/library/node:19.9.0-alpine3.16

COPY package.json ./
RUN npm install
COPY src src
ARG tag=main
EXPOSE 80
ENTRYPOINT ["node", "src/index.js"]