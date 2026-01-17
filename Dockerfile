# Étape 1 : Utiliser l'image officielle nginx
FROM nginx:alpine

# Étape 2 : Supprimer le contenu par défaut de nginx
RUN rm -rf /usr/share/nginx/html/*

# Étape 3 : Copier ton fichier index.html dans le dossier de nginx
COPY index.html /usr/share/nginx/html/index.html

# Étape 4 : Exposer le port 80
EXPOSE 80

# Étape 5 : Commande par défaut pour lancer nginx en mode foreground
CMD ["nginx", "-g", "daemon off;"]