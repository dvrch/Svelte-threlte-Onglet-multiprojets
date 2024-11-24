<script lang="ts">
  import { onMount, createEventDispatcher } from 'svelte';
  import { T, Canvas } from '@threlte/core';
  import { Grid, OrbitControls, TransformControls } from '@threlte/extras';
  import * as THREE from 'three';
  import { GLTFLoader } from 'three/examples/jsm/loaders/GLTFLoader.js';
  import { OrbitControls as ThreeOrbitControls } from 'three/examples/jsm/controls/OrbitControls.js';

  export let width = 100;
  export let height = 100;
  export let position: [number, number, number] = [0, 0, 0];
  export let rotation: [number, number, number] = [0, 0, 0];

  let canvas: HTMLCanvasElement;
  let animationId: number;
  let controls: ThreeOrbitControls;
  let bibiScene: THREE.Scene;
  let bibiCamera: THREE.Camera;
  let bibiRenderer: THREE.WebGLRenderer;
  let mixer: THREE.AnimationMixer;
  let mesh: THREE.Mesh;
  let clock: THREE.Clock;

  const dispatch = createEventDispatcher();

  async function loadModel() {
    try {
      const gltf = await new GLTFLoader().loadAsync('src/routes/planet/scene.gltf'); 
      // const gltf = await new GLTFLoader().loadAsync('/public/cloth_sim.glb');
      const texture = await new THREE.TextureLoader().loadAsync('/public/zaki.png');
      
      mesh = gltf.scene.children[0] as THREE.Mesh;
      if (mesh.material) {
        mesh.material = new THREE.MeshPhongMaterial({ map: texture, shininess: 10 });
      }

      mixer = new THREE.AnimationMixer(mesh);
      if (gltf.animations?.length > 0) {
        gltf.animations.forEach(clip => mixer.clipAction(clip).play());
      }

      return mesh;
    } catch (error) {
      console.error("Erreur lors du chargement:", error);
      throw error;
    }
  }

  async function initializeScene() {
    // Chargement du modèle
    mesh = await loadModel();
    bibiScene.add(mesh);
  }

  onMount(async () => {
    if (!canvas) return undefined; // Retourne undefined explicitement

    try {
      // Initialisation de la scène
      bibiScene = new THREE.Scene();
      bibiCamera = new THREE.PerspectiveCamera(75, canvas.clientWidth / canvas.clientHeight, 0.1, 1000);
      bibiCamera.position.set(0, 1.5, 5.2);

      await initializeScene();

      // Renderer
      bibiRenderer = new THREE.WebGLRenderer({ canvas });
      bibiRenderer.setSize(window.innerWidth * 0.89, window.innerHeight * 0.89);
      bibiRenderer.setClearColor(0x000000, 0);

      // Controls 
      controls = new ThreeOrbitControls(bibiCamera, bibiRenderer.domElement);

      // Animation
      const clock = new THREE.Clock();
      function animate() {
        const dt = clock.getDelta();
        mixer?.update(dt);
        mesh.rotation.y += dt;
        bibiScene.rotation.y += 0.001;
        controls.update();
        bibiRenderer.render(bibiScene, bibiCamera);
        dispatch('render', { scene: bibiScene, camera: bibiCamera, renderer: bibiRenderer });
        animationId = requestAnimationFrame(animate);
      }

      animate();

      dispatch('sceneInitialized', { 
        scene: bibiScene, 
        camera: bibiCamera, 
        renderer: bibiRenderer, 
        controls 
      });

      return () => {
        cancelAnimationFrame(animationId);
        bibiRenderer.dispose();
      };

    } catch (error) {
      console.error("Erreur d'initialisation:", error);
      return undefined;
    }
  });
</script>

<div class="scene-container">
  <T.Group {position} {rotation}>
    <Canvas>
      <T.PerspectiveCamera makeDefault position={[0, 5, 10]} fov={75}>
        <OrbitControls />
      </T.PerspectiveCamera>

      // Lumières
      <T.PointLight intensity={0.2} position={[0, 4, 4]} color=0xFFFFFF />
      <T.AmbientLight intensity={1.2} position={[0, 4, 4]} color=0x555555 />

      <T.Scene>
        {#if bibiScene}
          <T is={bibiScene} />
        {/if} 
      </T.Scene>
    </Canvas>
  

    <div class="bibi-container">
      <canvas bind:this={canvas} {width} {height}></canvas> <!-- EXPLICATION: bind:this={canvas} permet de lier le canvas à la variable canvas -->
    </div>
  </T.Group>
</div>


<style>
  .scene-container {
    position: relative;
    width: 100%;
    height: 100vh;
  }

  .bibi-container {
    position: absolute;
    bottom: 20px;
    right: 20px;
    width: 400px;
    height: 300px;
  }

  canvas {
    width: 100%;
    height: 100%;
  }
</style>
