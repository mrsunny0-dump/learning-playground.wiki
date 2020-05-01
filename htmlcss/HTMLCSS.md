# HTML & CSS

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
### Animations
Animations
- At most do two animations at once
- `opacity` and `transform`
- `transition` are done on the parent element that is being transitioned for pseudo-classes
- `animation-fill-mode: backwards;` animations are done as the initial condition, especially useful for transitions into the screen, where elements should not appear first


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

<!-- ----------------- -->
<!-- Background Images -->
<!-- ----------------- -->
### Dimensions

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

<!-- ----------------- -->
<!-- Background Images -->
<!-- ----------------- -->
### Inheritance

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

<!-- ----------------- -->
<!-- Pseudoclasses -->
<!-- ----------------- -->
### Pseudo-classes

[List of pseudo-classes](https://developer.mozilla.org/en-US/docs/Web/CSS/Pseudo-classes)

- `:not(:last-child)` = ignoring a list of elements in a container
- `:after` = good for stylistic effects

<!-- ----------------- -->
<!-- Psuedo-elements -->
<!-- ----------------- -->
### Pseudo-classes

- `::last-child`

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
  - `_utilities.scss`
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
- themes
- vendors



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

Naming convention for Block Element Model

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

**Modifiers**

Take the name with the element (if included) and append two dashes --

<!-- -------------------------------------------------------- -->
<!-- LOADING DEVICES -->
<!-- -------------------------------------------------------- -->
## Hacks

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
    margin: 0 auto;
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

<!-- ---- -->
<!-- SEO -->
<!-- ---- -->
### SEO (Search Engine Optimization)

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

 start with .class, then div
 for other elements, type that element, then immediately follow with a period and tab to complete