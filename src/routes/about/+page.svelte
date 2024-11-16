<script lang="ts">
  import * as THREE from 'three';
  import { onMount } from 'svelte';
  import { OrbitControls } from 'three/examples/jsm/controls/OrbitControls.js';
  import Cube from './cube.svelte'
  
  let scene: THREE.Scene;
  let camera: THREE.PerspectiveCamera;
  let renderer: THREE.WebGLRenderer;
  let controls: OrbitControls;
  
  onMount(() => {
    renderer = new THREE.WebGLRenderer({
      canvas: document.getElementById('canvas') as HTMLCanvasElement,
      antialias: true
    });
  
    // Initialize the scene
    scene = new THREE.Scene();
  
    // Initialize the camera
    camera = new THREE.PerspectiveCamera(75, 500 / 500, 0.1, 1000);
    camera.position.z = 5;
  
    // Initialize OrbitControls
    controls = new OrbitControls(camera, renderer.domElement);
    controls.enableZoom = true;
  
    // Animate the scene
    function animate() {
      requestAnimationFrame(animate);
      controls.update();
      renderer.render(scene, camera);
    }
    animate();
  });
  </script>
  
  <canvas id="canvas" width="500" height="500"></canvas>
  {#if scene && camera}
    <Cube {scene} {camera} />
  {/if}




  
<!-- <script lang="ts">
  import { writable } from 'svelte/store';
  import { T, Canvas } from '@threlte/core';
  import { OrbitControls, interactivity } from '@threlte/extras';
  import * as THREE from 'three';
  import { GLTFLoader } from 'three/examples/jsm/loaders/GLTFLoader.js';
  import { onMount } from 'svelte';
  import { navigate } from 'svelte-routing';
  import { TextGeometry } from 'three/examples/jsm/geometries/TextGeometry';
  import { FontLoader, Font } from 'three/examples/jsm/loaders/FontLoader.js';

  const model = writable<THREE.Object3D | null>(null);
  let mixer: THREE.AnimationMixer | null = null;
  let font: Font | null = null;

  // Load model and font on mount
  onMount(async () => {
    try {
      const gltf = await new GLTFLoader().loadAsync('/public/cloth_sim.glb');
      const texture = await new THREE.TextureLoader().loadAsync('/public/zaki.png');
      const mesh = gltf.scene.children[0] as THREE.Mesh;

      if (mesh.material) {
        mesh.material = new THREE.MeshPhongMaterial({ map: texture, shininess: 10 });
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
