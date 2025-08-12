FROM node:18
WORKDIR /app
RUN apt-get update && apt-get install -y git
RUN git clone https://github.com/heroku/node-js-getting-started.git node-source
WORKDIR /app/node-source
RUN npm install
ENV PORT=8080
EXPOSE 8080
CMD ["npm", "start"]
