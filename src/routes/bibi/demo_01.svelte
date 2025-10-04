<html lang="fr">
  <head>
    <meta charset="UTF-8" />
    <title>ThreeJS Demo</title>
    <script type="module">
      window.onload = () => { // Ajout d'un gestionnaire d'événements pour s'assurer que le DOM est chargé
        window.canvas = document.getElementById('canvas')
        window.canvas.width = innerWidth 
        window.canvas.height = innerHeight 
        window.iw = innerWidth
        window.ih = innerHeight
      };
    </script>
    <script src="/src/routes/bibi/demo_01.ts" type="module"></script>
  </head>
  <body><canvas id="canvas"></canvas></body>
  <style>* { margin: 0;padding: 0; overflow: hidden;}</style>
</html>
