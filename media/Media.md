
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

### App icons

appicon.co

canva.com


### Loading


FloatUI colors - https://flatuicolors.com/

### Assets for iOS

https://www.appbrewery.co/p/ios-course-resources