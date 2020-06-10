## Freelance

https://99designs.com/ - online competitions

freelancer.com

odesk - upwork.com

elance - also now upwork.com

https://www.informal.cc/


## User generator

Random user generator: https://randomuser.me/

## Icons

iconmoon.io

free icons: https://icomoon.io/app/#/select

### Image compression
[Optimizilla](https://imagecompressor.com/)

[Imagemagick](https://linuxconfig.org/how-to-install-imagemagick-7-on-ubuntu-18-04-linux)


Taken from: https://unix.stackexchange.com/questions/28803/how-can-i-reduce-a-videos-size-with-ffmpeg
> That answer was written in 2009. Nowadays (2020) a video format much better than H.264 is widely available, namely H.265 (better in that it compresses more for the same quality, or gives higher quality for the same size). To use it, replace the libx264 codec with libx265, and push the compression lever further by increasing the CRF value — add, say, 4 or 6, since a reasonable range for H.265 may be 24 to 30v

Install imagemagick


> Reduce image size: Aim to keep images under 500 KB each (this should be doable while still maintaining the optimum width of about 1500-2000px for full-width images). ...
> Reduce embedded content: Embedded content (like videos!) can increase page load times.


```bash
ffmpeg -i input.mp4 -vcodec libx264 -crf 20 output.mp4
```

Use newer
```bash
ffmpeg -i input.mp4 -vcodec libx265 -crf 30 output.mp4
```

Load times for websites: https://www.machmetrics.com/speed-blog/average-page-load-times-websites-2018/

> According to HTTPArcive and their page weight report, the average size of a website is 1.966 Mb for desktop and 1.778 Mb for mobile at the time of writing. Google’s best practice is to be below 0.5 Mb.

Webpage test: https://www.webpagetest.org/

Serving static sites with caching: https://web.dev/uses-long-cache-ttl/

cache busting: https://ultimatecourses.com/blog/cache-busting-jekyll-github-pages#cache-busting-assets

page speed tests: https://chrishallahan.com/blog/pass-google-pagespeed-performance-test


## JS Plugins

[onepagescroll](http://peachananr.github.io/onepage-scroll/Demo/demo.html) - very useful for presentations

[maplace](http://ch-ny.com/content/themes/bridge-child/js/libs/maplace.js/)

[tooltipster](https://iamceege.github.io/tooltipster/)

[magnific popup](https://dimsemenov.com/plugins/magnific-popup/) - image portoflio

[google hosted libraries](https://developers.google.com/speed/libraries)

[waypoints](http://imakewebthings.com/waypoints/) - triggers a function when scrolled (old and maybe deprecated)



## Resources
https://artgrid.io/ - free sock videos

### App icons

appicon.co

canva.com


### Colors

FloatUI colors - https://flatuicolors.com/

Lighten and darken colors - https://www.0to255.com/

### Assets for iOS

https://www.appbrewery.co/p/ios-course-resources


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

## Design communities

https://dribbble.com/


```
Beautiful Typography

1. Use a font-size between 15 and 25 pixels for body text

2. Use (really) big font sizes for headlines

3. Use a line spacing between 120 and 150% of the font size

4. 45 to 90 characters per line

5. Use good fonts

6. Chose a font which reflects the look and feel you want for your website

7. Use only one font



Using Colors Like a Pro

1. Use only one base color

2. Use a tool if you want to use more colors

3. Use color to draw attention

4. Never use black in your design

5. Choose colors wisely



Working with Images

1. Put text directly on the image

2. Overlay the image

3. Put your text in a box

4. Blur the image

5. The floor fade



Working with icons

1. Use icons to list features/steps

2. Use icons for actions and links

3. Icons should be recognizable

4. Label your icons

5. Icons should not take a center stage

6. Use icon fonts whenever possible



Spacing and layout

1. Put whitespace between your elements

2. Put whitespace between your groups of elements

3. Put whitespace between you website's sections

4. Define where you want your audience to look first

5. Establish a flow that corresponds to your content's message

6. Use whitespace to build that flow
```

## 7 Steps 

> 1. Define your project
> 
> Start off by defining the goal of your project. This can be showing your portfolio to the world, selling an e-book, building a > blog, etc.
> Also define your audience. Ask yourself: which is the typical user that will visit my website?
> This is important, because you should always design with your goal and audience in mind.
> 
> 2. Plan out everything
> 
> Once your project is defined, plan your content carefully. This includes text, images, videos, icons, etc.
> Remember what I told you about visual hierarchy. It plays an important role when you start thinking about what you want on your > website and what you don't. Defining the content before actually starting the design is called the content-first approach. It > means that you should design for the content, instead of designing a webpage and then filling it with some stuff.
> Define the navigation.
> Define the site structure. You can draw a sitemap in this step if we're talking about a bigger project.
> 
> 3. Sketch your ideas before you design
> 
> Now it's time to get inspired and think about your design.
> Then, get the ideas out of your head. And with that I mean that you should sketch your ideas before you start designing. It > will help you explore ideas and create a concept of what you want to build. Using pencil and paper is a great way of quickly > retaining your valuable ideas.
> Make as many sketches as you want, but don't spend too much time perfecting anything. Once you have an initial idea, you can > concentrate on the details when designing in HTML and CSS.
> I advise you to never, ever start designing without having an idea of what you want to build. Getting inspiration is very > important in this phase, and I already told you how to do that!
> 
> 4. Design and develop your website
> 
> After sketching, start to design your website using all the guidelines and tips you've learned in the web design section.
> You'll do that using HTML and CSS, which is called designing in the browser. Designing in the browser is basically designing > and developing at the same time.
> There are more and more designers leaving traditional design programs such as Photoshop and start designing in the browser. The > biggest reason for this is that you can't design responsive websites in photoshop. It also saves you tons of time.
> In this phase, you'll use your sketches, content and planning decisions you've made in steps 1, 2 and 3.
> 
> 5. It's not done yet: optimization
> 
> Before you can actually launch your beautiful masterpiece for the world to see it, we have to optimize its performance in terms > of site speed.
> You also need to do some basic search engine optimization (SEO) for search engines such as google.
> 
> 6. Launch the masterpiece
> 
> Your optimized website is now finally ready to launch.
> All you need for launching is a webserver that will host your website and deliver it to the world.
> 
> 7. Site maintenance
> 
> The launch of your website is not the end of the story.
> Now it's time to monitor your users' behavior and make some changes to your website if necessary.
> You should also update your content regularly in order to show your users that your website is alive! For instance, a blog can > be a great way of doing that.

## HTML CSS

https://caniuse.com/ - shows which `supports` queries in css can work in browsers

https://necolas.github.io/normalize.css/ - normalizes css renders 

http://www.responsivegridsystem.com/

https://ionicons.com/ - like font awesome but free

https://css-tricks.com/snippets/html/glyphs/ - glyphs for HTML markup, such as special characters