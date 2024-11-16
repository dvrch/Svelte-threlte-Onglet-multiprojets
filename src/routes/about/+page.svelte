<script lang="ts">
  import { T, Canvas, useThrelte } from '@threlte/core';
  import { OrbitControls, interactivity } from '@threlte/extras';
  import { onMount } from 'svelte';
  import { writable } from 'svelte/store';
  import * as THREE from 'three';
  import { FontLoader } from 'three/examples/jsm/loaders/FontLoader.js';
  import { TextGeometry } from 'three/examples/jsm/geometries/TextGeometry';
  import type { KeyboardEvent } from 'svelte/elements';

  let color = 0x3fff3f;
  let font: any; // Déclaration de la variable pour la police
  const clock = new THREE.Clock();
  const model = writable<THREE.Group | null>(null);
  const { renderer, scene, camera } = useThrelte();
  let mixer: any; // Déclaration pour l'animation

  function handleCubeClick() {
    color = Math.floor(Math.random() * 0xffffff);
  }

  // Fonction pour charger la police
  async function loadFont() {
    const loader = new FontLoader();
    font = await loader.loadAsync('src/types/fonts/font.json');
  }

  onMount(() => {
    loadFont(); // Charger la police au montage
    animate(); // Démarrer l'animation
  });

  function animate() {
    requestAnimationFrame(animate);
    if (mixer) mixer.update(clock.getDelta());
    if ($model?.rotation) {
      $model.rotation.y += 0.01;
    }
    renderer.render(scene, camera);
  }

  function createTextMesh(text: string, position: [number, number, number], size: number, color: string) {
    if (!font) {
      console.error("Font not loaded yet.");
      return null;
    }

    const geometry = new TextGeometry(text, {
      font: font,
      size: size,
      height: 0.01,
    });
    const material = new THREE.MeshPhongMaterial({ color: color });
    const textMesh = new THREE.Mesh(geometry, material);
    textMesh.position.set(...position);
    textMesh.userData.isClickable = true;

    return textMesh;
  }

  // Gestion des événements pour les meshes
  function handlePointerEnter(event: { object: THREE.Mesh }) {
    const material = event.object.material as THREE.MeshPhongMaterial;
    if (material.emissive) material.emissive.set('#444444');
  }

  function handlePointerLeave(event: { object: THREE.Mesh }) {
    const material = event.object.material as THREE.MeshPhongMaterial;
    if (material.emissive) material.emissive.set('#000000');
  }

  function handleClick() {
    // Logique pour gérer le clic sur le texte
    console.log("Text clicked!");
  }
</script>
<div class="scene-container">
  
</div>
  <Canvas>
    <T.AmbientLight intensity={0.5} />
    <T.DirectionalLight position={[5, 10, 7.5]} intensity={1} />
    <T.PerspectiveCamera makeDefault position={[0, 1.5, 5]} fov={75}>
      <OrbitControls />
    </T.PerspectiveCamera>
    <T.Mesh>
      <interactivity.mesh
        on:click={handleCubeClick}
        on:keydown={(event) => {
          if (event.key === 'Enter' || event.key === ' ') handleCubeClick();
        }}
        interactive
        role="button"
        tabindex="0"
      >
        <T.BoxGeometry args={[1, 1, 1]} />
        <T.MeshStandardMaterial color={color} />
      </interactivity.mesh>
    </T.Mesh>

    {#if font}
      <interactivity.mesh 
        object={createTextMesh('Model Viewer', [0, 2, 0], 0.3, '#ffae00')}
        on:click={handleClick}
        on:keydown={(event) => {
          if (event.key === 'Enter' || event.key === ' ') handleClick();
        }}
        on:pointerenter={handlePointerEnter}
        on:pointerleave={handlePointerLeave}
        role="button"
        tabindex="0"
      />
    {/if}
  </Canvas>
<style>
  .scene-container {
    position: relative;
    width: 100%;
    height: 100vh;
  }
</style>


<!-- <script lang="ts">
  import { T, Canvas } from '@threlte/core';
  import { OrbitControls, interactivity } from '@threlte/extras';
  
  let color = 0x3fff3f;

  function handleCubeClick() {
    color = Math.floor(Math.random() * 0xffffff);
  }

</script>




<div class="scene-container">
<Canvas>
  <T.AmbientLight intensity={0.5} />
  <T.DirectionalLight position={[5, 10, 7.5]} intensity={1} />
  <T.PerspectiveCamera makeDefault position={[0, 0, 5]} fov={75}>
    <OrbitControls enableZoom={true} />
  </T.PerspectiveCamera>

  <T.Mesh>
    <interactivity.mesh
      on:click={handleCubeClick}
      on:keydown={(e: KeyboardEvent) => { // Ajout du type pour 'e'
        if (e.key === 'Enter' || e.key === ' ') handleCubeClick();
      }}
      interactive
      role="button"
      tabindex="0"
    >
      <T.BoxGeometry args={[1, 1, 1]} />
      <T.MeshStandardMaterial {color} />
    </interactivity.mesh>
  </T.Mesh>
</Canvas>
</div>

<style>
  .scene-container {
    width: 100%;
    height: 100vh;
  }
</style> -->

        <!-- mesh.material = new THREE.MeshPhongMaterial({ map: texture, shininess: 10 });
      }

      mixer = new THREE.AnimationMixer(gltf.scene);
      gltf.animations.forEach((clip) => mixer?.clipAction(clip).play());

      const loader = new FontLoader();
      font = await loader.loadAsync('src/types/fonts/font.json');

      if (font) {
        model.set(gltf.scene);
      }
    } catch (error) {
      console.error('Error loading model or texture:', error);
    }
  });

  function handleClick() {
    navigate('/about/scene');
  }

  function createTextMesh(text: string, position: [number, number, number], size: number, color: string) {
    if (!font) {
      console.error("Font not loaded yet.");
      return null;
    }

    const geometry = new TextGeometry(text, {
      font: font,
      size: size,
      height: 0.01,
    });
    const material = new THREE.MeshPhongMaterial({ color: color });
    const textMesh = new THREE.Mesh(geometry, material);
    textMesh.position.set(...position);
    textMesh.userData.isClickable = true;
    
    return textMesh;
  }

  // Event handlers with type annotations
  function handlePointerEnter(event: { object: THREE.Mesh }) {
    const material = event.object.material as THREE.MeshPhongMaterial;
    if (material.emissive) material.emissive.set('#444444');
  }

  function handlePointerLeave(event: { object: THREE.Mesh }) {
    const material = event.object.material as THREE.MeshPhongMaterial;
    if (material.emissive) material.emissive.set('#000000');
  }
</script>

<div class="scene-container">
  <Canvas>
    <script>
      import { useThrelte } from '@threlte/core';
      import { onMount } from 'svelte';
      import { writable } from 'svelte/store';
      import * as THREE from 'three';

      const clock = new THREE.Clock();
      const { renderer, scene, camera } = useThrelte();

      function animate() {
        requestAnimationFrame(animate);
        if (mixer) mixer.update(clock.getDelta());
        if ($model?.rotation) {
          $model.rotation.y += 0.01;
        }
        renderer.render(scene, camera);
      }

      onMount(() => {
        animate();
      });
    </script>
    
    <T.AmbientLight intensity={0.5} />
    <T.DirectionalLight position={[5, 10, 7.5]} intensity={1} />
    <T.PerspectiveCamera makeDefault position={[0, 1.5, 5]} fov={75}>
      <OrbitControls />
    </T.PerspectiveCamera>

    {#if $model && font}
      <T is={$model} />

      <!-- Interactive 3D Text Mesh 
      <interactivity.mesh 
        object={createTextMesh('Model Viewer', [0, 2, 0], 0.3, '#ffae00')}
        on:click={handleClick}
        on:keydown={(e: KeyboardEvent) => {
          if (e.key === 'Enter' || e.key === ' ') handleClick();
        }}
        on:pointerenter={handlePointerEnter}
        on:pointerleave={handlePointerLeave}
        role="button"
        tabindex="0"
      />
    {/if}
  </Canvas>
</div>

<style>
  .scene-container {
    position: relative;
    width: 100%;
    height: 100vh;
  }
</style> -->
