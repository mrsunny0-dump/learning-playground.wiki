# Eagle

Learn: https://kitflix.com/

Octoparts Common Parts Library - https://octopart.com/common-parts-library

Top ten list for part libraries - https://www.electronics-lab.com/top-10-websites-to-find-footprints-for-your-next-pcb-project/

**Octoparts** - https://octopart.com/common-parts-library

**Ultra Librarian** - https://www.ultralibrarian.com/

**SnapEDA** - https://www.snapeda.com/

## SnapEDA and managed libraries

1. Search through snapEDA at https://snapeda.com/ 
2. Download the footprint and part, comes in as a `.lbr`
3. Also download the `.step` file in the 3D model tab
4. Have Eagle access the directory where the downloaded `.lbr` is, 
   1. Go to Options > Libraries > Browse > add path
5. Open the Managed Library you can to add it to, make sure the green indicator is on next to the panel
6. Click the downloaded `.lbr` file and expand it, copy the part to the opened Managed Library
7. For the 3D model
   1. Click on the default 3D model created in the library manager
   2. Right click > View on Web > Edit > Import .step file
   3. Rearrange and adjust placement
   4. Save and update the model
8. Update the library as a new version with this change

Updating 3D packages and versioning

When copying component from one library to the other, in the case of using EDA
1. Save and `Create New Version` of the library to notify the server that this package has been added
2. This will create a blanket 3D model for the newly added package, right click and select `view on web`.
3. On the web, it will show a popup with a button option allowing you to edit
4. On the edit section, upload the step file for the package
5. Create new version of this 3D model package
6. You may have to wait awhile, or just quite the web application to notify the server that this 3D model package has been updated
7. On the local package in your library, you will now see a refresh icon next to the model, update the model
8. Create a new version of the library and push it to the server again (redundant, I know, but it works this way).

## Search Tools
M02 - two pin connector
0.1 in or 10 mil

CPOL - EU

rcl - basic passive components

\*frame\*

\*power_jack\*

\*resistoraxial\*

\*crystalpth\* (package through hole)

M0X - connector pins with number

AVR ISP header

1. SparkFun

2. AdaFruit

3. Dangerous Prototypes

4. Element14 EAGLE Cad Lib Search

5. CADSoft Lib Search

Eagle already has a reference library - "Ref-packages.lib"


### Online (Managed) libraries
Adafruit USBMINIB - USB connector
FT232 - simple USB TTL to RS232 Protocol (Rx/Tx) communication

### Online libraries
Library > Library Manager
Must do this in the schematic layout for accessing online libraries

resistor axials are resistors that are through hole and have cylindrical bodies

urn:adsk.eagle:library:16445887

Wurth Electronics have good libraries

Personal Library on AutoCad login

You can create folders - this will be a specific name space 

Within the folders you can create libraries - .lbr

for each library you can create footprints, packages, 3D prints, etc.



### Resources
https://componentsearchengine.com/library/eagle

https://www.snapeda.com/

## Layout

wire = layer 20, draw a dimension

### Fonts

Name: Size = 0.8128, Ratio = 18%
Value: Size = 0.4064, Ratio = 10%

Enable vector

> By default, vector font aren't enabled, and not using them can make a mess of your Gerber files when it's time to go to production, so go to your 'Options > User Interface...' menu item, and enable the checkbox below if it isn't already. Your board manufacturer will thank you for it:

Command to change fonts and values

```
Disp tNames bNames tOrigins bOrigins;

Group all;                  # Group everything.

Smash (C>0 0);              # Smash everything in the group.

Group all;                  # Group everything including the smashed

names.

Change font vector (C>0 0)  # change all fonts to vector.

Change ratio 15 (C>0 0)     # change all ratios to 15%.
```

Note, rather than using (C>0 0), which stands for right click and coordinate (using 0,0 is easiet to type, but could be any coordinate). You can directly right click on the group and select the command to use. Most likely change font, change size, and change ratio

- Font = vector, proportional, or fixed
- Size = font size
- Ratio = how much bolded are the text. Less than 20% look good

### Polygons

Ripping up polygons

```
ripup @ ;
```

Isolation - 10, or how large the track width tolerance should be

Tips and tricks : https://www.allaboutcircuits.com/technical-articles/eagle-cad-tips-and-tricks-part-2/

Here are some commands I formed that I'd like to share with you. I use these each time I review a design: 

Top Layers:
DISPLAY Top tPlace tOrigins tNames tDocu Dimension -Bottom -bPlace -bOrigins -bNames -bDocu;

Bottom Layers:
DISPLAY Bottom bPlace bOrigins bNames bDocu Dimension -Top -tPlace -tOrigins -tNames -tDocu;

Complete:
DISPLAY Bottom bPlace bOrigins bNames bDocu Dimension Top tPlace tOrigins tNames tDocu;

Complete without naming:
DISPLAY -tNames -bNames Bottom bPlace bOrigins bDocu Dimension Top tPlace tOrigins tDocu;


### Routing

Use ctrl to find minimum distance between pads

Use space or middle click to create via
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

