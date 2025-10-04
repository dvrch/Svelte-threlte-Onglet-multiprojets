FROM node:18-alpine

WORKDIR /usr/src/app

COPY package*.json ./

RUN npm install

RUN apk add --no-cache docker-compose

COPY . .

RUN npm install @dimforge/rapier3d-compat
RUN npm run build

EXPOSE 4000

CMD ["npm", "run", "start"]