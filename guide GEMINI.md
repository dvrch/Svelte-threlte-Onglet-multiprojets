# Guide pour la Création de Documentation avec Gemini

Ce document sert de modèle et de guide pour générer une documentation claire et complète pour un composant ou une route d'application.

---

## 1. Titre et Objectif

Commencez toujours par un titre clair et une section "Objectif" qui décrit en une ou deux phrases le but de la fonctionnalité.

> **Exemple :**
> 
> # Documentation de la Route `/planet`
> 
> ## Objectif
> 
> Cette route a pour but d'afficher une scène 3D contenant un modèle de planète en utilisant Svelte et la bibliothèque Threlte.

---

## 2. Description des Fichiers Clés

Listez les fichiers les plus importants pour la fonctionnalité. Pour chaque fichier, décrivez son rôle et son fonctionnement de manière concise.

> **Exemple :**
> 
> ## Structure des Fichiers
> 
> -   `src/routes/planet/+page.svelte`:
>     -   **Rôle** : C'est le point d'entrée de la route...
>     -   **Contenu** : Ce fichier met en place la scène 3D...
> -   `src/routes/planet/Earth.svelte`:
>     -   **Rôle** : Ce composant est responsable de...
>     -   **Fonctionnement** : Il utilise le hook `useGltf`...
> -   `static/models/scene.gltf`:
>     -   **Rôle** : C'est le fichier du modèle 3D...
>     -   **Emplacement** : Il est placé dans le dossier `static/`...

---

## 3. Arborescence des Fichiers

Fournissez une vue purement structurelle des chemins des fichiers et dossiers pertinents. Utilisez une indentation claire pour montrer la hiérarchie.

> **Exemple :**
> 
> ## Arborescence des Fichiers Pertinents
> 
> ```
> /
> |-- static/
> |   |-- models/
> |       |-- scene.gltf      <-- Le modèle 3D
> |
> |-- src/
>     |-- routes/
>         |-- planet/
>             |-- +page.svelte
>             |-- Earth.svelte
> ```

---

## 4. Explication du Flux de Données / Rendu

Décrivez, étape par étape, ce qui se passe lorsque la fonctionnalité est utilisée. Cela peut être une liste numérotée ou un diagramme.

### Option A : Liste Numérotée

> **Exemple :**
> 
> ## Flux de Rendu
> 
> 1.  L'utilisateur accède à l'URL `/planet`.
> 2.  SvelteKit charge le layout `src/routes/+layout.svelte`.
> 3.  ...

### Option B : Diagramme Visuel (ASCII)

Un diagramme ASCII peut être très efficace pour illustrer les interactions.

> **Exemple :**
> 
> ## Illustration Visuelle du Flux de Données
> 
> ```
> [Navigateur Web]
>       |
>       | 1. Requête pour l'URL "/planet"
>       v
> +------------------+
> | SvelteKit Server |
> ...
> ```

---

## 5. Diagramme de Relations (Mermaid)

Pour des projets plus complexes, un diagramme Mermaid est excellent pour montrer les dépendances et les relations entre les différentes parties du code.

> **Exemple :**
> 
> ## Structure et Hiérarchie (Mermaid)
> 
> ```mermaid
> graph TD
>     subgraph "Structure des Dossiers"
>         A["src/routes"] --> C["planet/"];
>         ...
>     end
> 
>     subgraph "Relations entre Composants"
>         D -- Utilise --> E;
>         ...
>     end
> ```

---

En suivant ces étapes, la documentation sera structurée, facile à comprendre et à maintenir.
