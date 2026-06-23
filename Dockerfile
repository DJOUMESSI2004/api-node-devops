# Étape 1 : Image de base légère avec Node.js
FROM node:18-alpine

# Étape 2 : Définir le dossier de travail dans le conteneur
WORKDIR /usr/src/app

# Étape 3 : Copier les fichiers de dépendances d'abord (optimisation du cache Docker)
COPY package*.json ./

# Étape 4 : Installer les dépendances
RUN npm install --only=production

# Étape 5 : Copier le reste du code source
COPY . .

# Étape 6 : Exposer le port 3000
EXPOSE 3000

# Étape 7 : Commande de démarrage
CMD [ "npm", "start" ]