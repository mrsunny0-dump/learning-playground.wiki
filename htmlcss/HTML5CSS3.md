# HTML & CSS

Ton of resources: http://codingheroes.io/resources/

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Flex Box

### Container

flex-direction: row

flex-wrap: nowrap

justify-content: flex-start

align-items: stretch

align-content: stretch - more than 1 row

- space-between - puts spaces only between items, not on the first left margin and last right margin
- space-around - equal margin on the left and right of each item, so double when they are side by side for each item
- space-evenly - equal distance on the left and right side of each item

align-items: baseline = aligns the text of each item on the same baseline, transforming the item height width to achieve this

order - lowest order goes to the first position

flex-grow - an ability to grow, and the number specifie the number of times it grows based on the others, default is 1 (normal), but 2 means double the growth of the others

align-content - aligns the rows along the cross-section, the rows if the items are wrapped. Use flex-start, so you decrease the amount of space. Default is stretch

### Item

align-self: auto - specific alignment for the item

order: 0 - reording items for smaller screens

flex-grow: 0

flex-shrink: 1

flex-basis: base width

flex: grow, shrink, basis

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## ALWAYS CLEAR FLOATS, they being with 0 dimensions

## Forms

Remove focus border highlight on all elements

```css
*:focus {
    outline: none;
}
```

Social media design colors

https://www.designpieces.com/2012/12/social-media-colours-hex-and-rgb/

## CDN 

https://www.jsdelivr.com/

html5shiv = HTML5

selectivizr = CSS3


<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Flexbox

### Container

Main axis ->

Cross axis down

- flex-direction: row
- flex-wrap: nowrap
- justify-content: flex-start
- align-items: stretch
- align-content: stretch

```css
. {
/* default is stretch */
align-items: center, flex-start, flex-end;
}
```

- align-items on the cross axis, which is up and down
- justify-contents on the main axis, which is left and right

flex-stretch - cannot specify height on child elements, will override this. This is useful if you want all children elements to stretch to the largest height amounts

### Item
- align-self: auto
- order: 0
- flex-grow: 0
- flex-shrink: 1
- flex-basis: auto
- flex: flex-grow, flex-shrink, flex-basis, 0 1 auto

align-self if you want to override alignment givne by align-items in the container

If an element only has text as its child, still can use display: flex, and the text element will turn into a child element which can be manipulated and moved around with container flex commands

margin-right: auto in a flex item will take up the remaining space not already occupied, this helps push elements left or right

### Strategies
Display flex

Then each child should have flex: 0 1 size;

Or the remaining child can have flex: 1, which will take up the remaining size

flex: 1 means it can grow as much as it can given its neighboring bounds

Images should always be 100% and display: block

Very useful, spaced-between will allow the children items take up the entire parent container with spacings between them

```css
. {
    justify-content: space-between;
}
```

<!-- ---------------------------------------------
This is a comments
--------------------------------------------- -->


**Note**

Combinatino of flex and margin:auto is useful for flushing elements to certain edges of the parent element

For certain directions, make sure flex-direction is either row or column

Also know that align-items and justify-content directions switch going from row (default) to column

**Writing mode**

writing-mode: vertical-rl;


<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## CSS Grid

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Responsive Images

Resolution switching - decrease image size

Density switching - more blury

Art direction - a completely different image to fit the platform

**Density descriptor**

srcset, choose between 1x or 2x

```html                
<img srcset="img/logo-green-1x.png 1x, img/logo-green-2x.png 2x" alt="logo" class="footer__logo">
```

using srcset and size media query, need to specify the size (in width), and media queries to the browser to tell which to pick.

Note that in sizes, they are media queies (should be in em), a viewport width (in vw), and a default size at the end

```html
<img srcset="img/nat-1.jpg 300w, img/nat-1-large.jpg 1000w"
        sizes="(max-width: 56.25px) 20vw, (max-width: 37.5px) 30vw, 300px"
        alt="Photo1"
        class="composition__photo composition__photo--p1">
```

**Source switching**

picture, use media queries to switch out images entirely, and default to an image if the media query is not satisfied

```html
<picture class="footer__logo">
    <source srcset="img/logo-green-small-1x.png 1x, img/logo-green-small-1x.png 2x" 
            media="(max-width: 37.5em)">
    <img srcset="img/logo-green-1x.png 1x, img/logo-green-2x.png 2x" alt="logo">
</picture>
```

**CSS media queries**

Media query for min (anything higher) or max (anything lower)

Request for resolution in dpi, and width of the browser, then switch out the background image

- check for pixel density, 1x, 2x, 3x. Apple retina screen high resolution is 192dpi
- check of size, min or max
- Overall strategy is to ask which to exclude (min, anything above), and what to include (max, anything below)

```scss
// use and for two queries, or a comma for an or
// use em for media queries, which is px / 16 (default font-size in px)
@media (min-resolution: 192dpi) and (min-width: 37.5em), (min-width: 125em) {
    background-image: linear-gradient(to right bottom, 
    rgba($color-primary-light, 0.8),
    rgba($color-primary-dark, 0.8)), 
    url(../img/hero.jpg);
}
```

Note that safari and older browers may need webkit prefixes, with `-webkit-min-device-pixel-ratio: 2`

```scss
@media (min-resolution: 192dpi) and (min-width: 37.5em), 
    (-webkit-min-device-pixel-ratio: 2) and (min-width: 37.5em)
    (min-width: 125em) 
{
    background-image: linear-gradient(to right bottom, 
    rgba($color-primary-light, 0.8),
    rgba($color-primary-dark, 0.8)), 
    url(../img/hero.jpg);
}
```

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Support

backdrop-filter, makes whatever behind blury

Note that supports are for features that ARE supported, so the code outside of supports should be the default if it is NOT supported

```scss
@supports(-webkit-backdrop-filter: blur(10px)) or (backdrop-filter: blur(10px)) {
    -webkit-backdrop-filter: blur(10px);
    backdrop-filter: blur(10px);
    background-color: rgba($color-black , 0.3);
}
```

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## NPM Scripts

media queries for hover

```json
{
  "name": "project-01",
  "version": "1.0.0",
  "description": "",
  "main": "index.js",
  "scripts": {

    "watch:sass": "node-sass scss/main.scss css/style.css -w",
    "devserver" :"live-server",
    "start" : "npm-run-all --parallel devserver watch:sass",

    "compile:sass": "node-sass scss/main.scss css/style.comp.css",
    "concat:css": "concat -o css/style.concat.css css/style.comp.css",
    "prefix:css": "postcss --use autoprefixer -b 'last 10 versions' css/style.concat.css -o css/style.prefix.css",
    "convert:css": "node-sass css/style.prefix.css css/style.css --output-style compressed",
    "compress:css": "node-sass css/style.prefix.css css/style.min.css --output-style compressed",
    "build:css": "npm-run-all compile:sass concat:css prefix:css convert:css compress:css"
    
  },
  "author": "",
  "license": "ISC",
  "devDependencies": {
    "autoprefixer": "^9.8.0",
    "concat": "^1.0.3",
    "node-sass": "^4.13.1",
    "npm-run-all": "^4.1.5",
    "postcss-cli": "^7.1.1"
  }
}
```

Can test if user have a phone that cannot hover

```css
@media only screen and (max-width: 56.25em),
only screen and (hover: none) {
```