# HTML & CSS

Ton of resources: http://codingheroes.io/resources/

Glitch.com : http://glitch.com/


background size and cover images
```css
* {
    background-image: linear-gradient(rgba($color-secondary, .93), rgba($color-secondary, .93)), url(../img/hero.jpeg);
    background-size: cover;
    background-position: center;
}
```

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## CSS

<!-- ----------------- -->
<!-- Background Images -->
<!-- ----------------- -->
### Background Images

Resources
- [Image clip-path](https://bennettfeely.com/clippy/)
```css
.header {
    height: 95vh;
    background-image: linear-gradient(to right bottom, 
        rgba(126, 213, 111, 0.8),
        rgb(40, 180, 133, 0.8) ), 
        url(../img/image.jpg);
    background-size: cover;
    background-position: top;
    clip-path: polygon(
        0 0,
        100% 0,
        100% 80%,
        0 100%
    );
}
```

Because of the clip-path, it breaks all overflow: hidden, must round corners if they are being overflowed by clip-path

```scss
{
    clip-path: ...
    border-top-left-radius: 3px;
    border-top-right-radius: 3px;
}
```

Centering boxes
```css
.text-box {
    position: absolute;
    /* center the container */
    top: 50%; 
    left: 50%;

    /* reposition the element itself to its middle */
    transform: translate(-50%, -50%);
}
```

<!-- ----------------- -->
<!-- Background Images -->
<!-- ----------------- -->
### Typography

text-spacing
word-spacing
kerning
tracking

&__text {
    font-size: 1.4rem;
    margin-bottom: 4rem;

    -moz-column-count: 2;
    -moz-column-gap: 4rem;
    -moz-column-rule: 1px solid $color-grey-light-2;

    column-count: 2;
    column-gap: 4rem;
    column-rule: 1px solid $color-grey-light-2;

    -moz-hyphens: auto;
    -ms-hyphens: auto;
    -webkit-hyphens: auto;
    hyphens: auto;
} 

text-align: justify

**Columns**

```scss
&__text {
    font-size: 1.4rem;
    margin-bottom: 4rem;

    column-count: 2;
    column-gap: 4rem;
    column-rule: 1px solid $color-grey-light-2;
} 
```

**Hyphens**

Need language <html lang="en">

hyphens: auto;

**Escape Characters**

For symbols that are actually larger than normal text, force their line-height to be 1

line-height: 1;

&times;
&nbsp;
&rarr;

<!-- ----------------- -->
<!-- Background Images -->
<!-- ----------------- -->
### Colors


<!-- ----------------- -->
<!-- Background Images -->
<!-- ----------------- -->
### Animations

Animations

Animations only work for block and inline-block elements

Note that inline-blocks take up the width of the largest child, so this is useful for horizontal lines or boxes

- At most do two animations at once
- `opacity` and `transform`
- `transition` are done on the parent element that is being transitioned for pseudo-classes
- `animation-fill-mode: backwards;` animations are done as the initial condition, especially useful for transitions into the screen, where elements should not appear first

transition: type seconds timing;
transition: all 0.5s ease;

animation-name: moveInRight;
animation-duration: 4s;
animation-delay: 4s;

Create animation function
```css
@keyframes moveInLeft {
    0% {
        opacity: 0;
        transform: translate(-100%, 0);
    }

    100% {
        opacity: 1;
        transform: translate(0, 0);
    }
}
```

Add to CSS
```css
{
    ...
    animation-name: moveInLeft;
    animation-duration: 3s;
    animation-delay: 3s
    animation-iteration-count: 3;
}
```

Animations that have transforms, which shake a little bit, should have

backface-visibility: hidden;

**Transform origin**

transform-origin: right/left, etc.

Determines where the transformation point occurs


**Custom Animation**

https://easings.net/

https://cubic-bezier.com/#.17,.67,.83,.67

<!-- ----------------- -->
<!-- Background Images -->
<!-- ----------------- -->
### Dimensions

Standard dimension now for desktop is 1140px, or 114rem for 10px=1rem

height 

border-boxing: height and width is the 

Standard Box Model = height and width of the content
Border-box model = height and width of the entire container which includes border and padding

box-sizing: border-box

**Units**

`em` 
- for fonts, its the parent
- for length, its the current element
`rem` 
- uses the root font size
- same for fonts and length

**Fontsizes**

this is the root fontsize
make 10 for easier math 10px = 1 rem
font-size: 10px;

fontsize give by the browser
browser-default is 16px
if we want 10px, we need to convert that to a percent

```scss
html {
    // this is equal to 1 rem, so all inhereted values of 
    // of this document will have 1 rem = 10px,
    // for example, something with 24 px will be 2.4 rem given this definition
    font-size: 10px; 

    // OR
    // HTML windows are automatically 16px, but if users change this preference, changes
    // should be done proportionally
    // therefore, to get 10px from a default of 16px, choose 62.5%
    font-size: 62.5%;
}
```

height:auto, means the height will take whatever dimension of its children elements

<!-- ----------------- -->
<!-- Blocks -->
<!-- ----------------- -->
### Display Property

**Blocks**

Default, each element takes it's own block, which is a row on the canvas

Images should usually be as blocks

**Inline**

Each element will take its space on the same row, but the block model doesn't work on it. Typically used for text, so text-center can work on it

**Inline Block**
A mixture of both block and inline, where the space it takes up is based on its contents, but has the block model on it. Treated as text as well, so text-align also work

<!-- ----------------- -->
<!-- Positioning -->
<!-- ----------------- -->
### Position Property

Note that if you are unsure about the position types of the parents and child element, you can use width %, and set up the margin to be the remaining width percent divide by 2. This would mean that there is equal spacing on both sides of the margins

All elements have static position, meaning no position really. Anything other than static is considered positioned.

https://learnlayout.com/position.html

Help flow chart: https://css-tricks.com/centering-css-complete-guide/

Trick using relative and transform
http://zerosixthree.se/vertical-align-anything-with-just-3-lines-of-css/
```css
.element {
  position: relative;
  top: 50%;
  transform: translateY(-50%);
}
```

Defined width, margin-left, margin-right: auto is centered

Note: Setting the display property of an element only changes how the element is displayed, NOT what kind of element it is. So, an inline element with display: block; is not allowed to have other block elements inside it.

**Top left position commands**
position: relative;
An element with position: relative; is positioned relative to its normal position.

Setting the top, right, bottom, and left properties of a relatively-positioned element will cause it to be adjusted away from its normal position. Other content will not be adjusted to fit into any gap left by the element.

**Margin 0 auto**
Off the top of my head:

The element must be block-level, e.g. display: block or display: table
The element must not float
The element must not have a fixed or absolute position1
Off the top of other people's heads:

The element must have a width that is not auto2
Note that all of these conditions must be true of the element being centered for it to work.

1 There is one exception to this: if your fixed or absolutely positioned element has left: 0; right: 0, it will center with auto margins.

2 Technically, margin: 0 auto does work with an auto width, but the auto width takes precedence over the auto margins, and the auto margins are zeroed out as a result, making it seem as though they "don't work".

**Floats**
Must be relative positioned, can have absolute parent, but element that needs to float must specify relative

**Overlapping display**

height: 100vh;
width: 100%;
position: fixed;
top: 0;
right: 0;

**Margin/Padding/Positioning**
margin-top has to do with the element’s box model. it adds to its box model height.
top has to do with its position, the offset. the offset leaves the box model’s height at the same value.

**Overlays**
Opactiy 0 
Width 0,
moves everything to an edge and its unseen

**z-index**

Only works for elements with position defined

Differences between position, display, and float: https://medium.com/@mautayro/understanding-css-position-display-float-87f9727334b2

**Relative**

Places an element relative to the location declared in the HTMl

**Absolute**

Good if elements need to overlap, in a common parent element

Good if images need to be overlapped. Positioned according to the reference, or the first parent it encounters that has its dimension and position set. Typically, the parent element will be relative

Absolute positions fit to their width, so give width: 100%;

Taken out of the natural form of layout, the css does not use them to reference other objects with their widths and heights, even if you give them a width and height.

So E1 E2 E3, and E2 is absolute, it just looks like E1 and E3, with E2 positioned in absolute and showing up depending on z-order

This means the parent element has a hard time bounding their children, and if all elements are absolute, the parent dimensions collapse to 0

To fix this, give the parent element a height and width that matches the sum of their children dimensions

Absolutes can be embedded in other absolutes, position relative is not necessarily needed, it just needs to be specified

**Fixed Positioning**

Like absolute, taken out of sizing context

**Static**

**Sticky**

floats are positioned relative to their parent element. Absolute positions appear in a precise place, regardless of what other elements there might be.

**Display Table**

Have two divs of different contents match the same height like a table
```scss
.parent{
    // parent element must be table
    display: table;
} 

&__left {
    width: 33.3333333%;
    display: table-cell;
}

&__right {
    width: 66.66666667%;
    display: table-cell;
}
```

Vertically align tables with

```scss
{
    display: table-cell;
     vertical-align: middle;
}
```

<!-- ----------------- -->
<!-- Positioning -->
<!-- ----------------- -->
### Selectors

https://www.w3schools.com/cssref/css_selectors.asp

<!-- ----------------- -->
<!-- Positioning -->
<!-- ----------------- -->
### Floats and Flexbox

**Floats**

**Flexbox**

**CSS Grid**

<!-- ----------------- -->
<!-- Typography -->
<!-- ----------------- -->
### Typography

- letter-spacing: units
- text-shadow: unit unit unit rgba()
- font-size: 1.6rem;
- font-weight: 700;
- text-transform: uppercase;
- border-bottom: unit solid color:
- box-shadow: x-unit y-unit blur-unit color

Treating multi-line texts as seperate entities when they are in a new line, use

-webkit-box-decoration-break: clone;
box-decoration-break: clone;

This is especially important for left and right padding, which should be applied for each new line

**Icons**
Linea free icon set


Download and put in css icon and font folder
https://linea.io/

https://github.com/linea-io/Linea-Iconset

has a CDN

https://iconify.design/icon-sets/simple-line-icons/

use the <i class=><> for conventional for accessing elements 

Icons can be treated as text, so increase font size and stuff

<!-- ----------------- -->
<!-- Transformations -->
<!-- ----------------- -->
### Transformations

- skew[XY], units in deg
- rotate[XYZ](deg)
  - Need to handle perspective on the parent
  
- translate[XY]
- scale[XY]

**Rotate**
perspective: 150rem; <- really big number
-moz-perspective: 150rem;

transform: rotateY(180deg)


If rotating to show an object in the back, backface-visibility: hidden

Need to make sure the parent element has a transition statement, have a time delay for the effect

- all
- transform

```scss
{
    transition: all .2s;

    &:hover {
        transform: skewY(2deg);
    }
}
```

Can only have one transformation at a time

transform: ABC

then in a child 

{
    transofmr: XYZ
}

It will only have transform of XYZ


<!-- ----------------- -->
<!-- Background Images -->
<!-- ----------------- -->
### Inheritance

**Direct child** 

```css
element > * {

}
```



text are inhereted

padding and margin not inhereted

inhereted computed value

```css
html {
    /* take the fontsize of the browser */
    font-size: 100%
}
```

```css
/* do the same for peusdo-elements */
* 
*::after 
*::before {
    margin: 0;
    padding: 0;

    /* make all box-sizing inhereted */
    box-sizing: inherit;
}

/* changing root info */
html {
    /* this is the root fontsize */
    /* make 10 for easier math 10px = 1 rem */
    /* font-size: 10px; */

    /* fontsize give by the browser */
    /* browser-default is 16px */
    /* if we want 10px, we need to convert that to a percent */
    font-size: 62.5%;
}
```

**Adjacent sibling selector**

Immediate sibling

.element + .element {

}

General sibling selector

.element ~ .element {
    
}

<!-- ----------------- -->
<!-- Pseudoclasses -->
<!-- ----------------- -->
### Pseudo-classes

Measures state

[List of pseudo-classes](https://developer.mozilla.org/en-US/docs/Web/CSS/Pseudo-classes)

- `:not(:last-child)` = ignoring a list of elements in a container
- `:after` = good for stylistic effects
- `:hover`
- `:active`
- `:visited`
- `:first-child`
- `:nth-child`

&:target useful for popups if a button needs to click to an element that needs to appear

<!-- ----------------- -->
<!-- Psuedo-elements -->
<!-- ----------------- -->
### Pseudo-elements

- `::last-child`


For objects embedded in another object, like a circle in a circle, it is easier to use a psuedo element of after and create a new one from the first one

Or an offest shadow

Must have these two properties

content of none
and a display type, block, in-line block, etc

```scss
content: "";
display: block;
```

```scss
&::after {
    content: "";
    display: block;
    height: 2rem;
    width: 2rem;
}
```

**Removing original**

Removing the original, while keeping the properties of the ::before and ::after class, use background-color to transparent on the element itself. Changing the dimension of the property will also change the ::before and ::after. So color is okay

```scss
    &__checkbox:checked + &__button &__icon {
        background-color: transparent;
    }
```


<!-- ----------------- -->
<!-- Utility-classes -->
<!-- ----------------- -->
### Utility classes

A simple goal is to transform the child elements, like centering, such as 

text-align: center


<!-- ----------------- -->
<!-- Psuedo-elements -->
<!-- ----------------- -->
### Attribute selector

Selectors
- ^ = starts
- * = contains
- $ = ends

Can select 
- href
- src
- logo
- class

```scss
[src="logo"]

[class^="col-"] {
   
}
```

<!-- ----------------- -->
<!-- CSS Variables -->
<!-- ----------------- -->
### CSS Variables

Constant properties

Need to be defined in a block

Can also contain arguments for resuse

```css 
:root {
    --color-primary: #eb2f64;
    --shadow-dark: 0 2rem 6rem rgba(0, 0, 0, 0.3);
}

t {
    background-image: linear-gradient(to right bottom, var(--color-primary-light), var(--color-primary-dark), 0.2);
}
```

For svg icons, use fill

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## SCSS

<!-- ----------------- -->
<!-- Background Images -->
<!-- ----------------- -->
### Variables

```scss
$color-primary: #f9ed69;
$color-secondary: #f0f;
$color-tertiary: #ff0;
$width-button: 150px;
$color-text-light: #eee;
```

### Symbols

`&` means whatever current class or element you are mixing in

```scss
// originally
.header {

}

.hedaer--logo-box {
    
}
```

Alternatively, to box in all nested elements (and subnest)

```scss
.header {
    // can directly use text substitution
    &--logo-box {

    }

    &-- {
        &- 
    }
}
```

<!-- ----------------- -->
<!-- Background Images -->
<!-- ----------------- -->
### Mixins

Mixins literally add css code wherever it is called

```scss
@mixin clearfix {
  &::after {
		content: "";
		clear: both;
		display: table;	
	}
}

@mixin style-link-text($color) {
  text-decoration: none;
	text-transform: uppercase;
  color: $color;
}
```

<!-- ----------------- -->
<!-- Background Images -->
<!-- ----------------- -->
### Functions

If returning a value, don't forget to multiply 1px or whatever unit you want to convert the returning value

```scss
@function divide($args1, $args2) {
  @return $args1 / $args2;
}
```

<!-- ------- -->
<!-- Extends -->
<!-- ------- -->
### Extends

The difference is that the compiled css code, the selector is copied to the placeholder, effecting the final css. Whereas mixins copy-and-paste the code.

Also, the extends should be thematically similar to each element, and not shared, since the placeholders will be moved around in the compiled css and get muddled up.

Add more information in a placeholder

```scss
%btn-placeholder {
    // add in styles, or duplicate code
}
```

In the area that you want it

```scss
@extend %btn-placeholder
```

for example

```scss
&::-webkit-input-placeholder {
    font-weight: 100;
    color: var(--color-grey-light-4);
}
```

<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->
### Color Functions

The below code works as the HEX variable code is used by the rgba function

```scss
$color: #000;

rgba($color, 0.5);
```

<!-- --------------- -->
<!-- Calculations -->
<!-- --------------- -->
### Calculations

calc() <- you can mix units

You need to wrap variables in the #{} to get out a value

```scss
{
    width: calc((100% - #{$gutter-horizontal}) / 2);
}        
```

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Layout

<!-- ----------------- -->
<!-- Responsive Design -->
<!-- ----------------- -->
### Floats and Clearfix

Not the use of the clearfix hack to move an element away from floats if its larger than its content of the float (so it doesn't get smushed)

```html
<div class="container">
	<div class="blog-post">
		awoehfo aihefo iaheofih
	</div>
	<div class="dummy-text">
		awoehfo aihefo iaheofih
	</div>
	<div class="clearfix"></div>
	<div class="footer">
		awoehfo aihefo iaheofih
	</div>
</div>
```

```css
.container {
	max-width: 1140px;
	height: 100vh;
	margin-left: auto;
	margin-right: auto;
}

.blog-post {
	width: 75%;
	height: 50vh;
	background-color: red;
	float: left;
}

.dummy-text {
	float: left;
	width: 25%;
	height: 50vh;
	background-color: blue;
}

.footer {
	height: 50vh;
	background-color: green;
}

.clearfix:after {
	content: "";
	display: table;
	clear: both;
}
```

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Responsive Design

<!-- ----------------- -->
<!-- Responsive Design -->
<!-- ----------------- -->
### Layout Strategies

Best practices: https://www.impactbnd.com/blog/responsive-design-best-practices

Fluid grids and layouts
- Width especially, and all other units should be in %, rather than px

Flexible/Responsive Images
- Flexible and responsive images, make them in %. Optimize images for specific widths

Media Queries
- Change style of viewport widths (breakpoints)


**Float Layouts**
-> -> ->

Boxes side-by-side as floats

**Flexbox**

One dimensional row

**CSS Grid**

Two dimensional grid

<!-- ----------------- -->
<!-- Responsive Design -->
<!-- ----------------- -->
### Queries 

Media queries

Mobile first : min-width queries, ask if the viewport is smaller than a certain screen size
Desktop  first: max-width queries, ask if the viewport is larger than a certain screen size

Choosing Breakpoints

BAD = set breakpoints specific to device platforms, like the apple products
GOOD = look at the most used devices, and group them, and create breakpoints from those group partitions (this is the method commonly used)
PERFECT = look at content design breaks only, add wherever they look weird. Iterative (slow to do)


Override existing css with media queries

```scss
@media (max-width: 600px) {
    html {

    }
    body {

    }
}
```

write a mixin for the media query


```scss
// MEDIA QUERY MANAGER
/*
0 - 600px:  Phone
600 - 900px:        Tablet portrait
900 - 1200px:       Tablet landscape
[1200 - 1800px]:    Normal style
1800px + :           Tablet portrait
*/

@mixin response-phone {
    @media (max-width: 600px) { @content };
}
```

@if and @content directive

Look up directives

Mixin of media queries

Media queries are not effected by root font size setting

ems are the best option
1em = 16px

```scss
/*
$breakpoint argument choices:
- phone
- tab-port
- tab-land
- big-desktop
*/
@mixin respond($breakpoint) {
    @if $breakpoint == phone {
        @media (max-width: 600px) {@content};
    }
    @if $breakpoint == tab-port {
        @media (max-width: 900px) {@content};
    }
    @if $breakpoint == tab-land {
        @media (max-width: 1200px) {@content};
    }
    @if $breakpoint == big-desktop {
        @media (min-width: 1800px) {@content};
    }
}
```

```scss
@mixin respond($breakpoint) {
    @if $breakpoint == phone {
        @media (max-width: 37.5em) {@content}; // 600px
    }
    @if $breakpoint == tab-port {
        @media (max-width: 56.25em) {@content}; // 900px
    }
    @if $breakpoint == tab-land {
        @media (max-width: 75em) {@content}; // 1200px
    }
    @if $breakpoint == big-desktop {
        @media (min-width: 112.5em) {@content}; // 1800px
    }
}
```

Order matters, from high to low in terms of max-width

Need the meta tag
```html
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- actually, you need this -->
<meta name="viewport" content="width=device-width, initial-scale=1.0, minimum-scale=1">

```

Google chrome media query inspector works

Tab port seems to be the most used, then phone and tab-land are similar

It's a very iteractive process, goign back and forth between dev tools and weaking padding, size, fontisze, margin, widths, heights, etc.

You can rewrite entire css in the query selector if needed

<!-- ----------- -->
<!-- Grid Layout -->
<!-- ----------- -->
### Grid Layout

**Structuring**

```html
<section class='grid'>
    <div class="row">
        <div class="col-1-of-2">
            Col 1 of 2
        </div>
        <div class="col-1-of-2">
            Col 1 of 2
        </div>
    </div>
</section>
```

**Dimensions**
max-width is typically 1140px; or 114rem for 10px body


**Ignoring last child**

```scss
&:not(::last-child) {
    // this will ignore the last child, place any lagging dimensions
}
```      

**Floats**

Always float to the left. Note that you need to clearfix the child floats from the parent because the dimensiosn collapse to zero.

```scss
.parent-row {

    // clearfix 
    &::after {
        content: "";
        display: table;
        clear: both;
    }

    .child-grid-column {
        float: left;
    }
}
```

**Example Code**

```scss
$grid-width: 114rem;
$gutter-vertical: 8rem;
$gutter-horizontal: 6rem;

.row {
    max-width: $grid-width;
    background-color: #eee;
    margin: 0 auto;
    
    // everything except for the last child
    &:not(:last-child) {
        margin-bottom: $gutter-vertical;
    }

    // clearfix 
    &::after {
        content: "";
        display: table;
        clear: both;
    }

    // attribute selector
    [class^="col-"] {
        background-color: orangered;
        float: left;

        &:not(:last-child) {
            margin-right: $gutter-horizontal;
        }
    }

    .col-1-of-2 {
        width: calc((100% - 1*#{$gutter-horizontal}) / 2);
    }

    .col-1-of-3 {
        width: calc((100% - 2*#{$gutter-horizontal}) / 3);
    }

    .col-1-of-4 {
        width: calc((100% - 3*#{$gutter-horizontal}) / 4);
    }

    .col-2-of-3 {
        width: calc((100% - 2*#{$gutter-horizontal}) * 2/ 3 + #{$gutter-horizontal});
    }

    .col-2-of-4 {
        width: calc((100% - 3*#{$gutter-horizontal}) * 2 / 4 + #{$gutter-horizontal});
    }

    .col-3-of-4 {
        width: calc((100% - 3*#{$gutter-horizontal}) * 3 / 4 + 2*#{$gutter-horizontal});
    }
}
```

### Flex Box

### CSS Grid


<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Architecture

### 7-1 Structure

Partial sass files named with underscore

**Folders**
- base
  - `_base.scss` = contains * html and body tags, which govern the overall document settings
  - `_typogrpahy.scss` = things like heading-primaries (subjective), additions 
  - `_animations.scss` = includes @keyframes calls
  - `_utilities.scss` = like centering generic elements, or spacing, so they can be swapped when needed
- abstracts
  - `_variables.scss`
  - `_mixins_scss`
  -` _functions.scss`
- components
  - things like buttons and modular elements
- layout
  - things like headers (not a component, it makes up a fragment of the layout)
- pages
  - `_home.scss`
    - This will contain all section-headers `<section>` which governs that block of code css
    - Over placement and possibly background images of each section 
- themes
- vendors

**Utilities**

```scss
.u-center-text {
    text-align: center;
}

.u-margin-bottom-big {
    margin-bottom: 8rem;
}

.u-margin-bottom-medium {
    margin-bottom: 4rem;
}

.u-margin-bottom-small {
    margin-bottom: 1.5rem;
}
```


Utility classes should always be important, to override other despite their lack of specificity

**Importing**

Note that imports do not need _ or .scss prefix/suffix

```scss
@import "file/path"
```

<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->
### BEM

http://getbem.com/

Naming convention for Block Element Model, note that naming is heirarchical, that block name is repeated per -- and __

```html
<form class="form form--theme-xmas form--simple">
  <input class="form__input" type="text" />
  <input
    class="form__submit form__submit--disabled"
    type="submit" />
</form>
```

```css
.form { }
.form--theme-xmas { }
.form--simple { }
.form__input { }
.form__submit { }
.form__submit--disabled { }
```

**Blocks**

Can contain dashes

**Elements**

Take the name of the block and append two underscores __

No two __ should be nested in the same element

**Modifiers**

Take the name with the element (if included) and append two dashes --

There could be more than one -- in an element


<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->
### EMMET

.write
element.write

element.write>(.child)

<!-- -------------------------------------------------------- -->
<!-- ELEMENTS -->
<!-- -------------------------------------------------------- -->
## Elements

<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->
### Blocks

outline: 1.5rem solid $color-primary;
outline-offset: 2rem;

<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->
### Glyph symbols
https://css-tricks.com/snippets/html/glyphs/

- &rarr;

css needs iso numbers like `\201c`, rather than the glyph symbol is html which uses `&ldquo`

<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->
### Buttons
```scss
.btn-text {
    &:link,
    &:visited {
        font-size: $default-font-size;
        color: $color-primary;
        display: inline-block;
        text-decoration: none;
        border-bottom: 1px solid $color-primary;
        padding: 3px;
        transition: all .2s;
    }
    &:hover {
        background-color: $color-primary;
        color: white;
        box-shadow: 0 1rem 2rem rgba($color-black, 0.2);
        transform: translateY(-2px);
    }
    &:active {
        box-shadow: 0 1rem 2rem rgba($color-black, 0.2);
        transform: translateY(0);
    }
}
```

<!-- --------------- -->
<!-- Images -->
<!-- --------------- -->
### Images

Rarely is there a box shadow in the x direction

Image dimensiosn should be in percentage

Images are inline elements, so they can be effected with text-align, no need for absolute positioning or margin: 0 auto;

```scss
.element {
    width: 55%;
    box-shadow: 0 1.5rem 4rem rgba($color-black, .4);
    border-radius: 2px;
}
```

Cropping images within a parent, maybe because the parent has rounded images or is of a different dimension. Crop whatever overflows

overflow: hidden;

Background images

background-image: linear-gradient(to right bottom, rgba(), rgba()), url(img);

Note that this isn't true for background-color, counter-intuitive

But images in the css, not in the html

background-blend-mode - on the parent element, how the image blends in. These are basically like filters with an underlying image/color
    - image
    - color
    - color-burn
    - color-dodge

background-blend-mode


There are atually literal filters

filter

```scss
.image {
    height: 95vh;
    background-image: linear-gradient(
        to right bottom, 
        rgba($color-primary-light, 0.8),
        rgba($color-primary-dark, 0.8)), 
        url(../img/hero.jpg);
    background-size: cover;
    background-position: top;
    clip-path: polygon(
        0 0,
        100% 0,
        100% 80%,
        0 100%
    );
position: relative;
}
```

May need to also use webkit for comptability

```scss
{
    -webkit-clip-path: polygon(
        0 0,
        100% 0,
        100% 85%,
        0 100%
    );
    clip-path: polygon(
        0 0,
        100% 0,
        100% 85%,
        0 100%
    );
}
```

<!-- --------------- -->
<!-- Images -->
<!-- --------------- -->
### Lists

```scss
ul {
    list-style: none;
    width: 80%;
    li {

    }
}
```

### Links

Links have a pseudo class :link and :visited (default), and the other is &:hover and &:active. Transition between these two states 

Make sure to convert to inline-blocks if you want to change padding and other position properties and animations

Use _blank as "target" attribute to open to a new page

```scss
&__link {
    &:link,
    &:visited {
        font-size: 3rem;
        font-weight: 300;
        padding: 1rem 2rem;
        color: $color-white;
        text-decoration: none;
        text-transform: uppercase;

        background-image: linear-gradient(
            120deg,
            transparent 0%,
            transparent 50%,
            $color-white 50%
        );
        background-size: 100%;
    }

    &:hover,
    &:active {
        transform: translateX(-2px) scale(2);
    }
}
```

<!-- --------------- -->
<!-- Figures -->
<!-- --------------- -->

figure

image and caption

Use as float

Use shape-outside

shape-outside: circle();

shape-outside: circle(50% at 50% 50%);

shape-outside needs to be float and a dimension associated to it


<figure></figure>

<element>

element will float around the figure

When working with figures, do transform and not mess with margins or padding

<!-- --------------- -->
<!-- Buttons -->
<!-- --------------- -->
### Images

Should be as blocks

background-size: 100%; covers in the X direction, not the height

background-size: cover; covers in the Y direction

<!-- --------------- -->
<!-- Buttons -->
<!-- --------------- -->
### Videos
```html
<div class="bg-video">
    <video class="bg-video__content">
        <source src="img/video.mp4" type="video/mp4">
        <source src="img/video.webm" type="video/webm">
    </video>
</div>

<video class="bg-video__content" autoplay muted loop>
    <source src="img/video.mp4" type="video/mp4">
    <source src="img/video.webm" type="video/webm">
    Your browser is not supported
</video>
```

To cover use

object-fit: cover;

similar to background images: background-size: cover;

Fill the entire parent, but fit in the apsect ratio

To fit within margin, use over-flow hidden overflow: hidden;

<!-- --------------- -->
<!-- Buttons -->
<!-- --------------- -->
### Forms

You cannot style your own form radio button, need to make your own


Forms do not naturally inherit typography properties

there are :placeholder-shown 

always create form groups with input and label, label always coming second, with unique names, unless radio

What you can do is hide the input, stil show the label, and create your own input. Hiding the input has no effect and will be okay submitting the data as long as the label is pressed

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Hacks

Use `&nbsp;` to occupy a line even if there should be no content there 

<!-- --------------- -->
<!-- Checkbox hack -->
<!-- --------------- -->
### Checkbox hack

The emphasis is using the label as the button for interactivity, and replacing the actual input with something else that you customize

Create an input and label

```html
<input type="checkbox" class="navigation__checkbox" id="navi-toggle'">

<label for="navi-toggle" class="navigation__button">MENU</label>

<div class="navigation__background">&nbsp;</div>
```

```scss
&__checkbox:checked ~ &__background{

}
```

Use css and neighbor selector and :checked pseudoclass to animate


<!-- --------------- -->
<!-- Buttons -->
<!-- --------------- -->
### Visibility

Visibility:hidden- this property will hide the element but it will occupy the space.
Display:none- it will hide the element and this will allow other elements to sit in the space.
Opacity:0- this property is used to make the element transparent.

<!-- --------------- -->
<!-- Buttons -->
<!-- --------------- -->
### Buttons 

Buttons should be styled as <a href> because they are inline elements like text, which conform to text styling


<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->
### Fontsizes

```scss
*, 
*::after, 
*::before {
    margin: 0;
    padding: 0;

    /* make all box-sizing inhereted */
    box-sizing: inherit;
}
```

```scss
html {
    /* this is the root fontsize */
    /* make 10 for easier math 10px = 1 rem */
    /* font-size: 10px; */

    /* fontsize give by the browser */
    /* browser-default is 16px */
    /* if we want 10px, we need to convert that to a percent */
    font-size: 62.5%;
}
```

<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->
### Layouts

**Widths**

```scss
.row {
    // typically 1140px, but if html is 62.5% of 16px, that is 114rem
    max-width: 114rem;
}
```

**Centering block elements**

```scss
.center {
    // left and right margin are the same
    position: relative
    margin: 0 auto;
}
```
<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->
### Centering

**Inline & Inline-Blocks**
```scss
e.{
    text-align: center
}
```

**Absolute**

```scss
&__cta {
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, 50%);
    width: 90% // specify width so it doesn't just wrap around its children
}
```

If absolute has embedded elements, use the text-align

**Relative**

```scss
.e{
    margin: 0 auto;
}
```

**Floats**

```scss
.e{
    top: 50%;
    left: 50%;
    margin-top: -50%; 
    margin-left: -50%; 
}
```


<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->
### Floats / Clearfix

When elements are float, their heights are truncated if they are not specified, so background colors and properties are not seen. Therfore, you need a `clearfix` solution which is to set an after psuedo element with display to table

Steps
- create ::after pseudo element
- create an empty content
- clear both floats on left/right side
- display as table

```scss
// normal
.containing-class {
	&::after {
		content: "";
		clear: both;
		display: table;	
	}
}

// using mixins
@mixin clearfix {
  &::after {
		content: "";
		clear: both;
		display: table;	
	}
}
```

```scss
@include clearfix 
```

<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->
### Not last child

If making an array of elements with spacing, no spacing on the last trailing element, use :not() selector

```scss
{
    &:not(:last-child) [
        margin-bottom: 2rem;
    ]
}
```

<!-- --------------- -->
<!-- Color Functions -->
<!-- --------------- -->

Use current color: currentColor to inherit the color from the parent and put it as an attribute for something else

### Gradients

**solid gradient**

DIR
- bottom let right
- 105deg

    background-image: linear-gradient(
        105deg,
        rgba($color-white, 0.9) 0%,
        rgba($color-black, 0.9) 20%,
        orangered 50%), 
        url(../img/nat-10.jpg);

linear-gradient(
    direction,
    color %,
    color %,
    color %,...
)

This can also help cut shapes, like clip-path

background-image: linear-gradient(
    105deg,
    rgba($color-white, 0.9) 0%,
    rgba($color-white, 0.9) 50%,
    orangered 50%), 
    url(../img/nat-10.jpg);

    background-image: linear-gradient(
        105deg,
        rgba($color-white, 0.9) 0%,
        rgba($color-white, 0.9) 50%,
        transparent 50%),
        url(../img/nat-10.jpg);


```scss
{
    background-image: linear-gradient(DIR color, color)
    background-image: linear-gradient(DIR color, DIR color)
}
```

**Gradient Transitions**
```scss
&__link {
    &:link,
    &:visited {
        font-size: 3rem;
        font-weight: 300;
        padding: 1rem 2rem;
        color: $color-white;
        text-decoration: none;
        text-transform: uppercase;

        background-image: linear-gradient(120deg, orangered 0%, orangered 50%, $color-white 50%);

        background-size: 200%; // <- set this to move gradient out of the screen
        transition: all .4s;
    }

    &:hover,
    &:active {
        background-position: 100%; // <- change this to re position gradient
    }
}
```

**radial gradient**

**Clip gradients**
```scss
background-image: linear-gradient(
    120deg,
    transparent 0%,
    transparent 50%,
    $color-white 50%
);
background-size: 100%;
```

<!-- -------------- -->
<!-- Text Gradients -->
<!-- -------------- -->
### Forms

Input of forms do not inherit their font-family, they have default font in browser. Inherit the font family from html

font-family: inherit

Remove focus pseudo class :focus{}

:focus {
    outline: none
}

Display inputs as blocks

To modify the placeholder, need a webkit

    &::-webkit-input-placeholder {
        
    }

pseudoelement

inherit color: inherit

Typography needs to be inherited

When the input is shown

&__input::placeholder-shown {
    
}

Buttons also come with their default style. Cannot use a href for button navigation

remove border styling

<!-- -------------- -->
<!-- Text Gradients -->
<!-- -------------- -->
### Text Gradients

Need to use new feature, -webkit

```scss
element {
    display: inline-block; 
    background-image: linear-gradient(to right, $color-primary-light, $color-primary-dark);
    -webkit-background-clip: text;
    color: transparent;
}
```

<!-- -------------- -->
<!-- Text Gradients -->
<!-- -------------- -->
### Child Elements NOT 

Within CSS nested structure, access the :hover for the child element you want, then on the parent, use the :not pseudo-class to select all the other children elements not hovered

```scss
.parent {
    // on the element
    &__child {
        &:hover{
            // do something
        }
    }

    // on the children element
    &:hover &__child:not(:hover) {
        // do something do all elements not hovered
    }

}
```

<!-- -------------- -->
<!-- Text Gradients -->
<!-- -------------- -->
### Overlaps

If there are overlaps, and using z-index, background-color also takes up space and may push elements off. Do not use background-color and make transparent.

Overflow-hidden, great if your parent element has margins on the page

background-image: cover

object-fit: cover


<!-- -------------- -->
<!-- Text Gradients -->
<!-- -------------- -->
### Buggy Animations

backface-visibility: hidden;
    

<!-- ---- -->
<!-- SEO -->
<!-- ---- -->
### SEO 

Search engine optimization

Structure document 

- html
  - head
  - body
    - header
  - main
    - sections...
  - footer

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Useful packages

- node-sass
- live-server

npm install
`live-server -g`
`node-sass --save-dev`

`Emmet` html package

type out lorem = blind text

 start with .class, then div
 for other elements, type that element, then immediately follow with a period and tab to complete

 
 ## Useful Source Material

Free Stock cover images
- https://coverr.co/

Stat counter, screen resolution sizes
- https://gs.statcounter.com/screen-resolution-stats

Sizzy
- https://sizzy.co/

It will show you your page on different devices

## Image Compression with FFMPEG
sudo add-apt-repository ppa:jonathonf/ffmpeg-4
sudo apt update
sudo apt install ffmpeg -y