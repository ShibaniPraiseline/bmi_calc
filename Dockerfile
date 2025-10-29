# Step 1: Use official Node.js image as base
FROM node:18-alpine

# Step 2: Set working directory inside container
WORKDIR /app

# Step 3: Copy package.json and install dependencies
COPY package*.json ./
RUN npm install

# Step 4: Copy the rest of your app
COPY . .

# Step 5: Build your React app for production
RUN npm run build

# Step 6: Install a lightweight static server
RUN npm install -g serve

# Step 7: Expose the port your app will run on
EXPOSE 3000

# Step 8: Serve the built React app
CMD ["serve", "-s", "build", "-l", "3000"]
