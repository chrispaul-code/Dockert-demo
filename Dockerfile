#base image
FROM node:24.4.1-alpine3.22


#Copying the source code to docker image
WORKDIR /home/app

COPY package-lock.json package-lock.json
COPY package.json package.json
RUN npm install

COPY index.js index.js

COPY Dockerfile Dockerfile

EXPOSE 3000

CMD ["node","index.js"]