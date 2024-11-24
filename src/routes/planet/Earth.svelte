<script lang="ts">
	import { T } from '@threlte/core';
	import { useGltf } from '@threlte/extras';
	import { onMount } from 'svelte';

	let earth: any | undefined;

	// Charger le modèle GLTF lors de l'initialisation
	onMount(async () => {
		earth = await useGltf('src/routes/planet/scene.gltf'); // Appel de useGltf ici
	});
</script>

<!-- afficher mon earth dans la scene -->
{#if earth}
	<T.Group>
		<T.Mesh />
	</T.Group>
{/if}
