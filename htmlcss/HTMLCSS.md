
## CSS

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

`em` 
- for fonts, its the parent
- for length, its the current element
`rem` 
- uses the root font size
- same for fonts and length


### Inhereitance
text are inhereted

padding and margin not inhereted

inhereted computed value

```css
html {
    /* take the fontsize of the browser */
    font-size: 100%
}
```

### Best Practice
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

## Clearfix

When elements are float, their heights are truncated if they are not specified, so background colors and properties are not seen. Therfore, you need a `clearfix` solution which is to set an after psuedo element with display to table

```css
$color-primary: #f9ed69;
$color-secondary: #f0f;
$color-tertiary: #ff0;

* {
	margin: 0;
	padding: 0;
}

nav {
	margin: 30px;
	background-color: $color-primary;
	
	&:after {
		content: "";
		clear: both;
		display: table;	
	}
}

.navigation {
	list-style: none;
	float: left;
	li {
		display: inline-block;
		margin-left: 30px;
		&:first-child {
			margin: 0;
		}
		
		a:link {
			text-decoration: none;
			text-transform: uppercase;
			background-color: $color-secondary;
		}
		
	}
}

.button {
	float: right;
}
```

npm install
`live-server -g`
`node-sass --save-dev`