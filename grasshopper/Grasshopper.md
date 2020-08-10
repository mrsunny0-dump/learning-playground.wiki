# Grasshopper

Complete list of components

## Display

```
Display > Draw Icon (off)
Display > Draw Fancy Wires (on)
Display > Draw Full Names (off)
```

You can modify the representation of selected components by right clicking and clicking the right icon next to the name. `Application Settings`

## Components

Naming convention
- `construct`
- `deconstruct`
- `domain`
- `range`
- `divide`

**Number slider**

`#`

`#<#`

`#<#<#`

Mirroring a point, using the negative component if using a slider with point on the origin

Lines and endpoints

## Panel

Uncheck `multiline data` to create a list from a row of typed numbers

Line start direction and length (SDL)

## Numbers and list

`{x,y,z}`

Manage Number Collection

Mass addition

Series components - start, step, count

Domain and Range

Right-click containing component and manage collection to move collection around

Point list component

### Wires

![](https://storage.ning.com/topology/rest/1.0/file/get/2768597644?profile=RESIZE_480x480)


## Lines / Vectors

Lines have a domain and a length, which are not the same (unless it's a straight line).

Divide curves by distance or domain (parametric)

Amplitude Vector = increase from unit vector

Open curve, division gives you 2 if you specify one division (the two end points). For closed curve, it will give you one

- Polyline
- Interpolate
- Nurbs
- Kinky Curves = threshold between polyline and nurbs

## Planes

When you want to set a plane, it's an action, you create a plane

Red (default) line is in the x-direction

Green (default) line is in the y-direction

Perpindicular frame

Vector display
- Needs an anchor (plane)
- Tangent plane (3 coordinates)

### 3D 

Surfaces can have curved lines

Meshes cannot have curved lines

Go from polysurface -> Mesh for rendering

Do not go from mesh to polysurface, this is much harder

Surfaces and Polysurfaces are BREPSs, *boundary representations*

`ctrl + M` = preview mesh edges 

use container `geometry` to select all types of objects

Bounding box, and union box option if right-click. Great to see volume of shared objects

- loft and loft options components

## Hotkeys

`space`

`ctrl + space`

`shift + drag` = add to node

`ctrl + drag` = remove from node

`alt + drag` = overwrite other inputs

`ctrl + alt + e`

`ctrl + shift + e`

`alt + drag` = horizontal spacing
 
`alt alt + drag` = vertical spacing

> Or you can type the long form of Slider=3.141 to get it.
> Or you can type 1<2.5<15 to set the min value, the value and the max value.

Only draw preview for selected item = option on top right corner, green cylinder icon