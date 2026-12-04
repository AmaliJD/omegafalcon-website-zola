+++
date = 2025-10-18
title = "Inventing My Own Rubik's Cube Solution"

[extra]
subtitle = "If he can do it, so can I"
description = "I describe my journey to solve the Rubik's Cube on my own"

[taxonomies]
writing-tags = ["experimentation"]
+++

A few days ago, I saw this video titled {{ <link url="https://youtu.be/1I9mVT3qxhM" text="“I solved a Rubik’s Cube without any help”"/> }}. My mind was blown! I had long figured that solving the Rubik’s Cube without looking up the algorithms was impossible without applying some advanced mathematics, and yet this guy just hammered at it for 40 hours until he succeeded. At first, I allowed myself to accept that this man was simply a genius on a higher level of cognition. But an inner voice nagged at me in the back of my head, growing louder and louder, until it finally rang true in my heart.

> “If he can do it, ***I*** can do it too.”

Thus, I embarked on my journey to solve the Rubik’s cube myself once and for all!

### Setting the Stage
I must disclose up front, this technically isn’t my first time ever solving the Rubik’s Cube. I have had several cubes, ever since I was a child, which I learned and relearned how to solve a few times. Like for most people, I never needed the help of the official instructions to figure out the first layer. The second layer is also fairly intuitive, though quite a bit tougher to figure out. I had to age a few years before my brain was capable of clocking that one. But that 3rd and final layer — I could *never* figure out how to do it myself, and so always resorted to memorizing algorithms. Every time I was bought a new cube after years of not playing with one, I would give up on the 3rd layer and memorize the official algorithms. And I could never even remember a single one of those algorithms by the next time I got a cube, because they were way too abstract and unintuitive for me. That’s actually why I assumed doing it on your own without knowing really advanced math was literally impossible. It was the combination of a few factors that finally made me believe I could actually do this.

1. The aforementioned video proved that a human being could figure it out without using *any* math.
2. I knew from prior years solving the cube that it just takes using a set of algorithms on that final layer
3. I was informed that there are a *lot* of ways to solve the cube.

That last point told me that I did not need to derive the highly abstract algorithms that were in the instructions (and I really could never). I realized that I could perhaps discover more intuitive algorithms after all, even if they were less efficient.

### My Process
The 3rd layer is really what I needed to figure out, so from the start I got the first two layers banged out in seconds. From then on, I decided to play around with the cube, writing down any algorithms I discover that wouldn’t mess up the first two layers. And I already had one to write down, the only one I ever could figure out myself as a child.

{{ <img_full url="algo-1.jpg" description="Recreation of the actual notes I took. My drawings are from the perspective of looking at the cube from the side where the 3rd yellow layer is on top. I’ve also retroactively included standard Rubik’s Cube notation underneath."/>}}

This is the famous **Sune** algorithm (though I did not know that until after I finished this project). I had come up with it many years prior, and it was always where I got stuck trying to solve the cube. All I knew about it back then was that it did not mess up my first two layers and that after executing it enough times, it would return the cube to the exact state it started in. For this project, I went further with it. I wrote down extra observations on what this algorithm was actually doing; how it moved the edge pieces, how it moved and rotated the corner pieces, and how many iterations it took each piece to return to the configuration it started in.

{{ <img_full url="fcc.jpg" description="These diagrams are from the perspective of the top of the cube looking down. The front face I look at while executing the algorithm would be on the bottom edge."/>}}

What this graphic shows is that three of the edge pieces are moved around in a counter-clockwise (ccw) path, while the bottom edge ends up in the same spot. Each corner piece swaps position with the corner opposite from it, and three of these corner pieces are rotated locally clockwise (cw). Finally, I noted how many iterations of the algorithm it takes for a piece to end up back with the exact position and rotation it started in. The bottom middle piece remains in place after every iteration, while the other three edges need three to get back to the start, and the corners take 6.

{{ <img_width url="corner.jpg" width="250px" description="Each corner can be repositioned to end up in a rotated form of its previous state. The corners cannot actually rotate in place, but the end result of an algorithm can be visually identical to a local rotation. If it rotates 3 times in the same direction, it gets back to the original rotation."/>}}

I continued playing around, and after several hours split over two days, I ended up with eight total algorithms.

{{ <img_full url="algo-1-8.jpg" description="" />}}

After the 4th algorithm, the process got extremely frustrating. I noticed that my newer algorithms weren’t meaningfully different from previous ones, which I desperately needed cuz the previous ones weren’t enough for me to solve the cube. You can see there are a lot of repeated patterns of movement, circular cycles of 3, and iterations of 1, 3, and 6. I was beginning to think those were the only algorithms possible! The 8th algorithm was a breath of fresh air cuz it finally showed me something new, and yet it still didn’t help me solve the cube. Algorithm #7 I was pretty bitter about. I got that one after heading back to finish watching that YouTube video, noticing a pattern he used, and instantly remembering that it was an algorithm that was in the official instructions I learned years ago. So that one didn’t feel earned (though as a redemption, that algorithm doesn’t get used in my final solution anyway).

I now know after finishing this project and looking up to see if any of my algorithms were used in standardized sources that there are so many more algorithms that lead to some simple and lovely behaviors far different than what I was getting. But I was mentally limited to only performing moves I was capable of intuitively comprehending - which turns out to not be much lmao.

### So Close Yet So Far
By the time I came up with algorithm #8, I could use my previous algorithms to consistently get a yellow cross on the top face with each edge aligning with the correct color. With the edges locked into their correct positions, I was searching for an algorithm that only effected the corners without messing up the edges. I only had 2 algorithms that met this constraint, #3 and #7. I was using them interchangeably to move corners into their correct positions since they move them in the exact same way, but those corners would never be rotated correctly. Rotating the corners into their correct configuration would literally be the final step I needed. Because both algorithms rotate *and* move 3 corners at once, I couldn’t execute them from the state of every corner starting in its correct position, cuz then 3 of them would be moved out. And I also couldn’t get a configuration where moving those 3 *into* position also rotated them to their correct rotations.

I felt I needed a radical new algorithm, and #8 gave me hope with it finally producing results that looked different. Even though it moved the edges, it only moved 2 of them, and put them back after 1 more iteration. It also moved all 4 corners in a pattern I hadn’t seen before. But I quickly realized it was useless for what I needed to do on this last step. My brain was cooked, I was at my limit, and I didn’t feel capable of generating any more new useful algorithms. I was utterly stuck. It appeared I may be too stupid after all to achieve this.

After #8 failed me, I just focused intensely on #3 and #7, trying to find *any* way to manipulate them for my desired aim.

### The Final Innovation
{{ <img_full url="algo-3-7.jpg" description="" />}}

These two algorithms keep the bottom right corner the same, and move the other three corners around a cw path. Each individual corner also gets rotated locally, and it’s these rotations that make #3 different from #7.

I’m aware that after I execute an algorithm, if I do the same algorithm backwards, everything will return to its original configuration. Not useful… Hmm, wait!

If I execute the algorithm but mirror it horizontally, it should result in a similar algorithm that locks in the bottom *left* corner and moves the other 3 around a ccw path. Which means…

If I execute either of these algorithms, rotate the cube so the bottom right is now the bottom left, then execute the mirror algorithm, all corners will be moved back to their original positions - but what about their rotations? Doing this on #7 would just create the original state since the pieces are all rotated back cw during the mirror algorithm, but I realized that with my #3 algorithm, since each corner is rotated differently, doing the mirrored algorithm on a different face does not necessarily undo the rotation from the first algorithm. That means doing #3, rotating the cube, then doing mirror #3, results in a final state where every corner is unchanged in position, but some of the rotations are! Meaning if I get all the corners in the correct position (which I already can do using either #3 or #7), I can use this sequence I called **“3, 3 prime”** to only rotate corners into position!

I noted down how precisely **3,3’** affects the cube.

{{ <img_width url="algo-3-3.jpg" width="400px" description="" />}}

This sequence resulted in two corners being unchanged, and the other two rotated in opposite directions. The bottom right corner isn’t changed because it’s fixed during the #3, and also in the rotated mirrored #3 where it’s temporarily the bottom left corner. The top right isn’t changed because even though the #3 moves it and rotates it cw, the #3’ moves it back and rotates it ccw. The bottom left gets rotated ccw, and coming back isn’t rotated at all, keeping its ccw rotation. And the top left is first not rotated, then rotated cw coming back.

The great thing about this sequence is that I don’t need exactly 2 corners to rotate for it to work. If all 4 corners aren’t rotated right, doing this sequence will rotate at least one of them into position. Then again a second one. Then with 2 left, it usually gets those last two at the same time. From my experience, with 2 adjacent solved corners, the last two corners always need to be rotated in opposite directions to complete it.

With this, I could finally solve the cube! The feeling of knowing I’ve already won before wining, then seeing the finished cube materialize in front of me as predicted, was intensely rewarding.

### The Aftermath
As much as I’m super proud of myself for accomplishing this, after I got the entire solution down from start to finish, I realized completing the cube was now *boring*! Fucking lmao.

I went to research how similar my algorithms were to known algorithms, and I was pretty proud to see that at least #3 wasn’t well known. That’s probably because for people actually interested in solving the cube fast, this is a pretty poor algorithm. The 3,3’ sequence takes 20 whole steps, though it’s easy for me to remember as its creator as just being the same 10 step algorithm mirrored on another face. I used xAI to search the web for references to something similar to what I did, and I did find 1 source that mentioned that exact algorithm, though not the full mirrored sequence.

Some of my other algorithms were well known though. The first one I wrote down was that Sune algorithm I mentioned earlier. #4 was the famous *Sexy Move*, just from a different angle.

The next rewarding thing I did afterwards was improve my 3,3’ sequence. Since I knew it so intimately, it wasn’t too difficult to understand how to manipulate it to get even better results. I noticed for some scenarios, I had to perform the entire sequence twice, which is a lot (40 moves!), so I learned to perform the reverse of the sequence which resulted in the same configuration as doing the forward sequence twice. This reverse sequence was actually *more* intuitive to understand, so I now consider it the base form of the algorithm and use it instead as my primary algorithm when solving the cube.

{{ <img_full url="the-3-algo.jpg" description="My raw original notes on this sequence" />}}

That is where this journey ends.

I have to say, deriving a solution for the Rubik’s Cube was an absolute blast! I sort of wish I came into the cube completely blind. Maybe that would have taken me months to do instead of the 2 days it took me, but man would it be rewarding. If you an analytical person who enjoys problem solving, I encourage you to try solving the Rubik’s Cube for yourself. It *is* doable!