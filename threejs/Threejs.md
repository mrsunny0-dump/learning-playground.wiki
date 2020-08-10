# Three JS

## Download the library

https://threejs.org/

## Main body of loop

```html
<script>    
    let scene, camera, renderer;
    
    // set up the environment - 
    // initiallize scene, camera, objects and renderer
    let init = function() {
        // 1. create the scene
        // ....
        
        // 2. create an locate the camera
        // ....
        
        // 3. create and locate the objects on the scene
        // ...
        
        // 4. create the renderer   
        // ...
    };

    // main animation loop - calls every 50-60 ms.
    let mainLoop = function() {
        requestAnimationFrame(mainLoop);
    };
    
    ///////////////////////////////////////////////
    init();
    mainLoop();
</script>
```

**Setting up**

```javascript
let init = function() {
    // 1. create the scene
    scene = new THREE.Scene()
    scene.background = new THREE.Color(0xababab)
    
    // 2. create an locate the camera
    camera = new THREE.PerspectiveCamera(30, window.innerWidth / window.innerHeight, 1, 1000)
    camera.position.z = 5

    // 3. create and locate the objects on the scene
    renderer = new THREE.WebGLRenderer()
    renderer.setSize(window.innerWidth, window.innerHeight)
    
    // 4. create the renderer   
    document.body.appendChild(renderer.domElement)
};
```

**Render loop**
```javascript
let mainLoop = function() {
    renderer.render(scene, camera)
    requestAnimationFrame(mainLoop);
};
```

**NOTE**

The loop is updated everyday 50-60 ms, or 20 frames per second

## Object manipulation
```javascript
cube.position.x += 0.001
cube.position.y += 0.001
cube.position.z += 0.001
cube.rotation.x += 0.01
cube.rotation.y += 0.01
cube.rotation.z += 0.01
```

## Dimensions

Units are abstract, but relative to each other