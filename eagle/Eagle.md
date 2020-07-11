# Eagle

Learn: https://kitflix.com/

## Search Tools
M02 - two pin connector
0.1 in or 10 mil

CPOL - EU

rcl - basic passive components

\*frame\*

\*power_jack\*

\*resistoraxial\*

\*crystalpth\* (package through hole)

Adafruit USBMINIB - USB connector
FT232 - simple USB TTL to RS232 Protocol (Rx/Tx) communication

### Online libraries
Library > Library Manager
Must do this in the schematic layout for accessing online libraries

resistor axials are resistors that are through hole and have cylindrical bodies


### Resources
https://componentsearchengine.com/library/eagle

https://www.snapeda.com/

## Layout

wire = layer 20, draw a dimension

Layer 29/30 - Solder mask aka tStop, this area is where the laque cannot go, because solder needs to be plced here

Layer 31/32 - Cream, aka tCream. This area is used to create stensils and areas where to actually place solder for pick-and-place. Make sure this area is smaller than the soldermask  

\>NAME - layer 96 for schematic, or tname for footprint
\>VALUE layer 97 for schematic, or tvalue for footprint

To change route dimensions independent of one another, create net classes. Specifically useful for GND, VCC, or BUS routes

`Edit > Net classes`

PCB trace width calculator: https://www.4pcb.com/trace-width-calculator.html

Trace thickness is very important, if you need more current, you can cheat and double the thickness of the board when ordering

## Commands

Note: use `;` to execute commands

```
# ripup all routes
ripup;
```

```
# ripup all polygons (pours)
ripup @;
```

## Gerbers

CAM Processor 
Output type: Gerber RS-274X

- Drill data: Excellon
- Top/Bottom
  - Copper (routes)
  - Soldermask (29/30)
  - Solderpaste (31/32)
  - Silkscreen (place, name, value) - note, this may have to be edited to include all necessary layers in the silkscreen
- Profile

https://www.youtube.com/watch?v=Jf2y1rTRHDg&feature=youtu.be

You can also edit gerber templates and modify

**Specs**
Copper thickness - 35 micron
Board thickness - 1.6 mm 
For studier boards - 2 mm

## BOM
`File > Export > BOM`

Likewise, you can export a partlist `File > Export > Partslist`

Save money: https://www.autodesk.com/products/eagle/blog/10-tips-save-money-pcb-manufacturing/

