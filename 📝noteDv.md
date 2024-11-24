Pour utiliser et afficher un modèle GLTF dans une scène Threlte avec une caméra et un éclairage ambiant, voici comment procéder :

## Configuration de la scène

Commencez par créer un composant pour votre scène :

```svelte
<script lang="ts">
import { Canvas, T } from '@threlte/core'
import { OrbitControls } from '@threlte/extras'
import Model from './Model.svelte'

</script>

<Canvas>
  <T.PerspectiveCamera position={[0, 1, 5]} makeDefault>
    <OrbitControls />
  </T.PerspectiveCamera>

  <T.AmbientLight intensity={0.5} />

  <Model />
</Canvas>
```

Dans ce composant, nous avons :

1. Une caméra perspective avec des contrôles orbitaux pour permettre à l'utilisateur de naviguer autour du modèle.
2. Une lumière ambiante pour éclairer uniformément la scène.
3. Le composant `Model` qui contiendra notre modèle GLTF.

## Chargement et affichage du modèle GLTF

Ensuite, créez un composant `Model.svelte` pour charger et afficher votre modèle GLTF :

```svelte
<script lang="ts">
import { T } from '@threlte/core'
import { useGltf } from '@threlte/extras'

const gltf = useGltf('/path/to/your/model.glb')
</script>

{#if $gltf}
  <T is={$gltf.scene} />
{/if}
```

Ce composant utilise le hook `useGltf` pour charger le modèle GLTF[1]. Une fois le modèle chargé, il est affiché dans la scène.

## Utilisation des animations (optionnel)

Si votre modèle contient des animations, vous pouvez les utiliser comme suit :

```svelte
<script lang="ts">
import { T } from '@threlte/core'
import { useGltf, useGltfAnimations } from '@threlte/extras'

const gltf = useGltf('/path/to/your/model.glb')
const { actions } = useGltfAnimations(gltf)

// Jouer une animation spécifique
$: if ($actions['NomDeVotreAnimation']) {
  $actions['NomDeVotreAnimation'].play()
}
</script>

{#if $gltf}
  <T is={$gltf.scene} />
{/if}
```

## Optimisation (optionnel)

Pour optimiser votre modèle GLTF, vous pouvez utiliser l'outil CLI `@threlte/gltf`[2]. Cela créera un composant Svelte réutilisable pour votre modèle :

```bash
npx @threlte/gltf@latest /path/to/your/model.glb --transform
```

Cette commande générera un fichier `Model.svelte` optimisé que vous pourrez utiliser directement dans votre scène.

En suivant ces étapes, vous aurez une scène Threlte complète avec un modèle GLTF, une caméra contrôlable et un éclairage ambiant. N'oubliez pas d'ajuster les positions et les intensités selon vos besoins spécifiques.

Citations:
[1] https://threlte.xyz/docs/reference/extras/use-gltf
[2] https://threlte.xyz/docs/reference/gltf/getting-started

---------------------$-----------------------------------$

```npx
npx @threlte/gltf@latest "static\public\bibi.glb" --transform
```

```svelte
const gltf = useGltf('static\public\bibi.glb')
```
