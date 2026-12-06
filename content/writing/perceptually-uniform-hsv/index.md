+++
date = 2025-01-21
title = "Perceptually Uniform HSV"

[extra]
subtitle = "And how black and white filters are lying to you"
description = "An experimental Python project where I modify the HSV color space"

[taxonomies]
writing-tags = ["color", "experimentation"]
+++

As a fun challenge, I wanted to transform the HSV color spectrum into a field where every color in a row had the same perceptual lightness.

{{<img_width url="hsv-linear.png" width="250px" description="HSV color spectrum"/>}}

What does that mean? Well, notice how in the spectrum above, it’s clear that the different hues have different lightnesses. The colors yellow, cyan, and magenta are the lightest and create three concentrated bright streaks, while a color like blue is a very dark area of the spectrum. This creates a distinctive shape in the spectrum with hills and valleys and concentrations of brightness separating the hues.

This is partly due to the fact that the pixels on your screen emit different amounts of light for each color. Blue only requires the one blue subpixel to be on, while yellow requires both the red and green subpixels. So a yellow image is literally emitting more light than a blue image. But it’s more true that we actually perceive different hues as having different brightnesses even when they’re at the same light intensity. Perceptual lightness isn’t a measure of how intense a source of light is but how bright we *perceive* a color.

There are color spaces besides HSV, such as OkLAB, that distinguish colors using perceptual metrics, but I wanted to take the colors defined by HSV and warp them into position where each color in a given row of the spectrum would have the same (uniform) perceptual lightness. Mostly to see if the resulting spectrum would still contain any of these “shapes” and artifacts in the image or if it will look somehow like a completely formless rainbow.

### The Process
HSV defines a color along three metrics; **hue**, **saturation**, and **value**. In the above image, I had each column be the same hue (column 0 = hue 0: **red**, column 128 = hue .5: **cyan**). A horizontal slice from the middle of the spectrum is just a spectrum of all the hues at max saturation and value.

{{<img_width url="hsv-strip-linear.png" width="250px" description="HSV strip - max saturation and value"/>}}

Then moving up from the equator would be each hue with lower and lower saturation until white, the brightest color. And going down the hue decreases in value until black, the darkest color. This is what I called the **Full HSV Spectrum**, though I did actually leave out a large amount of hsv combinations with low saturation and low value. This was the best I figured I could do in 2D, the full *full* hsv spectrum would really be represented as a 3D cone.

{{<img_width url="/writing/is-color-real/hsv-cone.jpg" width="450px" description=""/>}}

So the game plan is simply to take each column and stretch the shades around so that each color in a row has the same lightness as any other color in the same row. And the darkest colors would be at the bottom and the lightest at the top. There’s already a lightness formula used to convert images to black and white that calculates the perceived lightness value by using the red, green, and blue components of the color.

#### L = 0.2126 * R + 0.7152 * G + 0.0722 * B

So all I have to do it go through each color, calculate it’s lightness, and place it appropriately in its hue column so that lightness changes linearly from black to white. This seems easy enough, but then when I ran my code, I got this monstrosity.

{{<img_width url="hsv-uniform-gamma[1].png" width="250px" description="Transformed HSV - gamma 1"/>}}

Ain’t no way every row is perceptually uniform. I can see clearly near the bottom row a bright blue jutting into the black. If I take a strip of just that row, it becomes painfully obvious that something’s wrong. The reds and blues are very bright in a part of the spectrum where it gets close to black.

{{<img_width url="hsv-strip-uniform-gamma[1]-[start 180, height 10].png" width="450px" description="HSV strip - gamma 1"/>}}

Doing more research I found this thing I *definitely* did not understand called gamma. All I understood at the time was that gamma was a value applied to an image’s color and that it was something I should take account of. In my first attempt, the gamma was essentially 1 since it wasn’t being applied at all, this time around I applied the recommended gamma value of 2.4 and got the following spectrum.

{{<img_width url="hsv-uniform-gamma[2.4].png" width="250px" description="Transformed HSV - gamma 2.4"/>}}

*Wow*. That looks much better. Now I can still clearly see a sort of curve containing the max saturation/value colors, but I think this spectrum looks much more uniform than the original hsv spectrum. The colors blend together very nicely. And taking color strips of several rows reassured me that this was a pretty good attempt at making each row posses perceptually uniform brightness.

{{<img_width url="hsv-strip-uniform-gamma[2.4]-1.png" width="450px" description=""/>}}
{{<img_width url="hsv-strip-uniform-gamma[2.4]-2.png" width="450px" description=""/>}}
{{<img_width url="hsv-strip-uniform-gamma[2.4]-3.png" width="450px" description="HSV strips - gamma 2.4"/>}}

<!-- {{ <img_grid
    urls={["hsv-strip-uniform-gamma[2.4]-1.png", "hsv-strip-uniform-gamma[2.4]-2.png", "hsv-strip-uniform-gamma[2.4]-3.png"]}
    description="HSV strips - gamma 2.4"
    columns={1}
    rows={3}
    width="450px"/>
}} -->

### The Twist
I shared this with the folks on r/colors and somebody smartly suggested converting my images to black and white to confirm that my spectrum is indeed uniform. A correct spectrum should be converted into a plain gradient from white to black. I plopped my spectrum into a B&W converter… and was stunned.

This shit wasn’t correct at all!

{{<img_width url="hsv-uniform-gamma[2.4]-gray[1].png" width="250px" description=""/>}}

The black and white image is clearly showing areas of darkness and lightness that would not appear if every color in a row was uniform. I converted the original HSV spectrum and my gamma 1 attempt to black and white as well, and was absolutely *floored* when that jagged initial transformed spectrum I got was spit out into a perfect clean gradient.

{{ <img_grid
    urls={["hsv-linear.png", "hsv-uniform-gamma[2.4].png", "hsv-uniform-gamma[1].png",
            "hsv-linear-gray[1].png", "hsv-uniform-gamma[2.4]-gray[1].png", "hsv-uniform-gamma[1]-gray[1].png"]}
    description="Color spectrums and their corresponding black and white conversion."
    columns={3}
    rows={2}/>
}}

If you’ve understood anything I said in this article so far, you should be mind blown and as confused as I was right now. It just defies my senses that that first attempt was actually perceptually uniform. I was not satisfied, I needed concrete explanations on what was going on, so I reached out to a professional color science researcher, Mark Fairchild, for answers.

I asked him if this crooked-ass color spectrum was actually perceptually uniform, and this was his response.

> *“Those assumptions [made in the calculations that convert it to grayscale] are based on the lightness of the image only depending on the amount of light and not both the amount of light and the hue/saturation of the light. So it is the grayscale conversion that is really a poor representation of your perception of brightness of colored lights.”*

What he’s saying here is my gamma-adjusted attempt is much closer to correct and it’s the grayscale image that’s wrong! And this is the formula that pretty much ALL grayscale converters use, specifically cited as being based on perceived lightness of a color. I find this pretty surprising and interesting.

### Conclusion
Maybe one day I’ll create a black and white converter based on the Helmholtz-Kohlrausch effect that the professor described to me, but it seems much more complicated. I still needed a solid way to see how well I did, so I compared my final gamma 2.4 spectrum with an OkLAB spectrum (which is a color space that is already perceptually uniform) and they look very similar. The spacing of the hues is different mostly because that’s the spacing of them in HSV, but the curve of max chromaticity colors is at least the same basic shape between the two. So good job me :)

{{ <img_grid
    urls={["hsv-uniform-munsellShift-gamma[2.4].png", "oklch.png"]}
    description="My transformed HSV vs OKLAB spectrum"
    columns={2}
    rows={1}/>
}}