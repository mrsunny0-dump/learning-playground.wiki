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
iframes and seamless attribute: 

> seamless' Attribute for iframe's (Specifies that the iframe should look like it is a part of the containing document)

Use `vw` as a unit for responsive layouts and margins, this allows for static placement even during responsiveness. For css grids, makes the dimensions static and not wrap

## Optimizations

### Favicon

[Real favicon generator](https://realfavicongenerator.net/) 

### Performance

Image dimensions = 

### SEO

meta **name** and **content** -> this will show up on the search engine, but not the website. Very important!!!!

Check HTML validation -> https://validator.w3.org/

title, heading, and links

use backlinks back to the website

iframes: https://www.lifewire.com/when-to-use-iframes-3468667

## List of animations for css

https://animate.style/

Use media queries to hide elements and change the visual of the navigation pane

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

## Scroll navigation using JS

```javascript
window.addEventListener('scroll', function() {
    arrowTop.hidden = (pageYOffset < document.documentElement.clientHeight);
});
```


<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Flexbox

Use flex grow for default items, if it just needs to take up the remaining space

If you don't want to item to grow beyond what it contains, especially for hover and interactive effects, margin is good to create dead space which is not interactive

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

- gutter
- track (for rows and columns)
- gutter
- grid lines are numbered 1+nrow and 1+ncolumn
- grid cell
- grid area

### Container
- grid-template - define height and width (depending on axis)
- grid-gap
- justify, align
- grid-auto

grid-template-rows: repeat(2, 150px);
grid-template-columns: repeat(2, 150px) 300px;

grid-template-columns: repeat(3, 1fr);
grid-template-columns: 1fr 2fr 3fr;

grid-template-columns: 50% 3fr 2fr;

when using percentages, gaps are not included in the width calculation.

1fr, 1 fractional unit. Fraction of the available space. 1fr will take up 1, or all of the available space

### Item
- grid row
- grid column
- grid area
- justify-self
- align-self
- order

Moving grid cells around the grid area

grid-row-start: 2;
grid-row-end: 3;
grid-column-start: 2;
grid-column-end: 3;

or

grid-row: 2 / 3;
grid-column: 2 / 3;

or 

grid-row: 1 / 2;
grid-column: 3 / 4;
grid-area: 1 / 3 / 2 / 4;

If items span more than the original template grid defined, you create implicit grids

Use z-index if grids are overlapped, such as image galleries

grid-column: 2 / span 3; // span the amount, not hardcoding the actual gridline

grid-column: 2 / -1; // goes all the way until the end

NOTE: -1 is for only explicit grids, implicit grid cells are not seen by -1. Instead, use span # to go to that part of the implicit grid

**Naming gridlines**

Naming is very useful for media queries, when grid tracks need to change, but the alignment does not (therefore, the names should stay the same)

```css
grid-template-rows: [header-start] 1fr repeat(6, 1fr) [header-end] 1fr;
grid-template-columns: [box-start second-name] 1fr repeat(2, 3fr) 18%;
```

reference these names as is 

grid-column: box-start / -1;

Naming repeated gridlines

```css
grid-template-columns: [box-start] 1fr repeat(2, [col-start] 1fr [col-end]) 18%;
```

This creates a name set, and note that gridlines are n + 1, so there is a gridline before and after the grid cell (what repeat is making)

How they are named are with number sets, note that they are referenced with a number and spaced

```css
grid-column: col-start 1 / col-end 3
```

Naming gridlines by the entire area

You can name entire grid areas

```css
* {
grid-template-areas: "head head head head"
                     "box box box side"
                     "box box box side"
                     "main main main side"
                     "main main main side"
                     "main main main side"
                     "main main main side"
                     "foot foot foot foot"

}
```

Call them by specifying the area with the name

```css
item {
    grid-area: head;
}
```

This will take up the entire row

You can have empty cells by placing a cell with a `.`


**Explicit versus Implicit**

Implicit grids, grids not already specifided in the template, are created and can still be manipulated

grid-auto-rows: 80px;

Change flow, using

grid-auto-flow: column;

**Alignment**

flex-box like alignments work

default is set to stretch

align-items - vertically centered in a row

justify-item

justify-content

align-self: start;

justify-self: start;

**Alignent of entire cell areas**

align-content: center;

justify-content: space-evenly;

These directions are always consistent, even if the grid flow changes from row to column. Align is always vertically, and justify is always horizontally

```css
* {
    grid-auto-flow: row dense;
}
```

Use dense if there are holes in the grid, if some cells are pushing some out. Use dense in the grid-auto-flow property

**Content adjustment**
grid-template-columns: max-content -> as wide as the content it has to be, tries not to make any linebreaks

min-content takes the largest width that is needed before it overflows, allows line breaks

Use minmax() function, and the track will always be within those two values

```css
* {
    grid-template-rows: repeat(2, minmax(150px, min-content));
}
```

**Autofill**

Auto-fill, selects the number of cells to fit the specified width

grid-template-columns: repeat(auto-fill, 100px);

This will not work with 1fr, since it will stretch/grow to fit the container. 

auto-fit will fit the grid to the amount of elements, however, if there are any remaining implicit cells, the grid cells and gridlines will collapse. However, the numbers still do exists

Use min-max to fill the entire grid

grid-template-columns: repeat(auto-fit, minmax(100px, 1fr)); this will stretch and for the container.
new tracks will be created if it cannot fit, especially during mobile and responsive designs. If this is the case, make sure you take care of the implicit cells that are being created. Specifically

grid-auto-rows
grid-auto-columns

**Setting up column tracks**

```scss
* {
    grid-template-rows: 80vh min-content 40vw repeat(3, min-content);
    grid-template-columns: 8rem repeat(8, minmax(min-content, 14rem)); // 1140px / 8 -> max pixel width to number of column tracks
}
```

You can use repeat for multiple tracks in the argument

```scss
* {
    grid-template-columns: repeat(3 min-content max-content);
}
```

**Responsive grid cells: `grid-template-columns: repeat(auto-fit, minmax(25rem, 1fr));`**

### Hack

Creating a logo and two side lines as a demarker

```scss
* {
    &__seenon-text {
        display: grid;
        grid-template-columns: 1fr max-content 1fr;
        grid-column-gap: 1.5rem;
        align-items: center;

        font-size: 1.6rem;
        color: $color-grey-light-2;

        &::before,
        &::after {
            content: "";
            height: 1px;
            display: block;
            background-color: currentColor;
        }
    }
}
```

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

### JS

```javascript
// also waits for images to be loaded
$(window).on("load", function(){
    // Handler when all assets (including images) are loaded
});
```