# Eagle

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