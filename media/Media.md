
```bash
ffmpeg -i input.mp4 -vcodec libx264 -crf 20 output.mp4
```

Use newer
```bash
ffmpeg -i input.mp4 -vcodec libx265 -crf 30 output.mp4
```

Taken from: https://unix.stackexchange.com/questions/28803/how-can-i-reduce-a-videos-size-with-ffmpeg
> That answer was written in 2009. Nowadays (2020) a video format much better than H.264 is widely available, namely H.265 (better in that it compresses more for the same quality, or gives higher quality for the same size). To use it, replace the libx264 codec with libx265, and push the compression lever further by increasing the CRF value — add, say, 4 or 6, since a reasonable range for H.265 may be 24 to 30v

Install imagemagick

https://linuxconfig.org/how-to-install-imagemagick-7-on-ubuntu-18-04-linux

https://artgrid.io/ - free sock videos


## Typography
15-25 pixels

Font size of 60-90px, but decrease font weight

line spacing = 120 - 150% of the vertical distance of the font size

78 characters per line are good

Sans-Serif (avaiilable on Google Fonts)
- Open Sans
- Lao
- Raleway
- Monsterat
- PT Sans

Serif
- Cardo
- Merriweather
- PT Serif


## Colors
Flat UI Colors - choose a base color

Choose a color pallete - 5 colors

https://paletton.com/

Adobe CC - https://color.adobe.com/create

Never use black - rarely does it occur naturally in real life.

> - Red is a great color to use when power, passion, strength and excitement want to be transmitted. Brighter tones are more energetic and darker shades are more powerful and elegant.
> - Orange draws attention without being as overpowering as red. It means cheerfulness and creativity. Orange can be associated with friendliness, confidence, and courage.
> - Yellow is energetic and gives the feeling of happiness and liveliness. Also, it associates with curiosity, intelligence, brightness, etc.
> - Green is the color of harmony, nature, life and health. Also, it is often associated with money. In design, green can have a balancing and harmonizing effect.
> - Blue means patience, peace, trustworthiness, and stability. It is one of the most beloved colors, especially by men. It is associated with professionalism, trust and honor. That's actually why the biggest social networks use blue.
> - Purple is traditionally associated with power, nobility and wealth. In your design, purple can give a sense of wisdom, royalty, nobility, luxury, and mystery.
> - Pink expresses romance, passivity, care, peace, affection, etc.
> - Brown is the color of relaxation and confidence. Brown means earthiness, nature, durability, comfort, and reliability.

Floor fade - the bottom screen is darkened, this is where text is placed