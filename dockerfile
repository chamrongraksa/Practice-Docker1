FROM node:20-slim

WORKDIR /app

# Copy only the 'lists' first to save time
COPY package*.json ./

# Install the dependencies listed in package.json
RUN npm install

# Copy the rest of your code (index.html, server.js)
COPY . .

EXPOSE 3000

CMD ["node", "server.js"]