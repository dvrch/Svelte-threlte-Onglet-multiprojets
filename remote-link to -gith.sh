
#!/bin/bash

# Vérifiez le chemin du fichier
FILE_PATH=$1
if [ ! -f "$FILE_PATH" ]; then
  echo "Le fichier $FILE_PATH n'existe pas."
  exit 1
fi

# Vérifiez la configuration des remotes
if ! git remote -v | grep -q 'origin'; then
  echo "Aucun remote 'origin' trouvé. Ajoutez un remote avec la commande suivante :"
  echo "git remote add origin <URL-de-votre-dépôt>"
  exit 1
fi

# Vérifiez les fichiers à ajouter
git status

# Ajoutez les fichiers manquants
git add "$FILE_PATH"

# Commitez les changements
git commit -m "Ajout du fichier $FILE_PATH"

echo "Fichier $FILE_PATH ajouté et commit avec succès."

# -------- Markdawn

# Pour résoudre ce problème, voici quelques étapes à suivre :

# 1. **Vérifiez le chemin du fichier** : Assurez-vous que le chemin du fichier que vous essayez d'ajouter est correct et que le fichier existe réellement dans votre dépôt.

# 2. **Vérifiez la configuration des remotes** : Il semble que votre dépôt git n'a pas de remotes configurés. Vous pouvez vérifier cela avec la commande suivante :
#    ```sh
#    git remote -v
#    ```
#    Si aucun remote n'est configuré, vous pouvez en ajouter un avec :
#    ```sh
#    git remote add origin <URL-de-votre-dépôt>
#    ```

# 3. **Vérifiez les fichiers à ajouter** : Utilisez la commande suivante pour voir les fichiers qui sont prêts à être ajoutés au commit :
#    ```sh
#    git status
#    ```

# 4. **Ajoutez les fichiers manquants** : Si le fichier manquant n'est pas listé, ajoutez-le manuellement :
#    ```sh
#    git add <chemin-du-fichier>
#    ```

# 5. **Commitez les changements** : Une fois que tous les fichiers sont ajoutés, vous pouvez faire le commit :
#    ```sh
#    git commit -m "Votre message de commit"
#    ```

# Si vous avez besoin d'aide supplémentaire pour une commande spécifique ou une configuration, faites-le moi savoir.