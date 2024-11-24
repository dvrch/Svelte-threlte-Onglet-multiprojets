# Use an official Node.js runtime as a parent image
FROM node:18-alpine

# Set the working directory inside the container
WORKDIR /usr/src/app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Install docker-compose
RUN apk add --no-cache docker-compose

# Copy the rest of the application code
COPY . .

# Build the Svelte app
RUN npm install @dimforge/rapier3d-compat
RUN npm run build

# Expose the port the app runs on
EXPOSE 4000

# Start the app
CMD ["npm", "run", "start"]


// ...existing code...
# FROM node:16

# WORKDIR /app

# # Installation de SvelteKit globalement
# RUN npm install -g @sveltejs/kit

# # Copie des fichiers de configuration
# COPY package*.json svelte.config.js ./

# # Installation des dépendances en tant que root
# RUN npm install

# # Copie du reste des fichiers
# COPY . .

# # Construction de l'application SvelteKit en tant que root
# RUN npm run build

# # Création d'un utilisateur non-root
# RUN useradd -m svelteuser && chown -R svelteuser /app

# USER svelteuser

# EXPOSE 3000

# # Démarrage en mode développement
# CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]