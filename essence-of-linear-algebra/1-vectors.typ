#import "@preview/cetz:0.5.3"

#import "/lib/template.typ": template
#import "/lib/graphs.typ": *

#show: template

= How to think of Vectors?
Well, Physics and Computer Science initially teaches them in two different ways but it doesn't seem to matter whether you think of vectors as a line in space or as a pair of numbers representing that line in space. Still, for the purpose of following along, the instructor recommends that you think of vector as a line in space, made using that pair of numbers, here's how.

= Vector Representation
$ vec(x, y) $
So, Our Vectors will always originate from the origin, i.e. their tail will always be at the origin. In physics, vectors are usually free vectors but not there.

What that representation then means is, imagine going x units in the positive x-axis (if x>0) and then going y units parallel to y-axis, in the positive y-direction if y>0 or negative y-direction if $y<0$.


For example, $vec(4, 5)$ will look like this

#align(center, cetz.canvas(length: 0.7cm, {
  import cetz.draw: *

  set-style(stroke: (paint: white, thickness: 1.5pt))

  axes(-2, 5, -2, 6)
  plot-vector(4, 5)

  content((4, -0.35), text(fill: green)[$4$])
  content((4 + 0.5, 4 + 0.9), text(fill: red)[$5$])
  content((4 - 1, 4 + 0.9), text(fill: yellow)[$vec(4, 5, delim: "[")$])
}))

The same idea can be extended to 3-D with triplet of numbers. Every vector is only associated with one pair of numbers and every pair is associated with only one vector.

= Vector Addition

Let's say we have two vectors $arrow(v)$ and $arrow(w)$

#align(center, cetz.canvas(length: 0.7cm, {
  import cetz.draw: *

  set-style(stroke: (paint: white, thickness: 1.5pt))

  axes(-2, 5, -4, 4)

  vector(2, 3, yellow)
  content((1.2, 3), text(fill: yellow)[$arrow(v)$])

  vector(4, -2, green)
}))


We can add them up like this

#align(center, cetz.canvas(length: 0.7cm, {
  import cetz.draw: *

  set-style(stroke: (paint: white, thickness: 1.5pt))

  axes(-2, 7, -2, 4)

  vector(2, 3, yellow)
  content((1.2, 3), text(fill: yellow)[$arrow(v)$])

  line((2, 3), (6, 1), stroke: green, mark: (end: ">", fill: green, scale: 1.8))
  content((5, 1), text(fill: green)[$arrow(w)$])
}))

if $arrow(v)$ = $vec(x_1, y_1)$ and  $arrow(w)$ = $vec(x_1, y_1)$ then
$ arrow(v) + arrow(w) = vec(x_1+x_2, y_1+y_2) $
$ arrow(r) = vec(x_1+x_2, y_1+y_2) $

#align(center, cetz.canvas(length: 0.7cm, {
  import cetz.draw: *

  set-style(stroke: (paint: white, thickness: 1.5pt))

  axes(-2, 7, -2, 4)

  vector(2, 3, yellow)
  content((1.2, 3), text(fill: yellow)[$arrow(v)$])

  line((2, 3), (6, 1), stroke: green, mark: (end: ">", fill: green, scale: 1.8))
  content((5, 2), text(fill: green)[$arrow(w)$])

  vector(6, 1, red)
  content((6, 0.5), text(fill: red)[$arrow(w)$])
}))

= Scalar Multiplication
When we multiply numbers with vectors, we stretch the vector according that number.
Multiplying vectors with numbers is what we call "scaling" and these numbers get called "Scalars"

#align(center, cetz.canvas(length: 0.7cm, {
  import cetz.draw: *

  set-style(stroke: (paint: white, thickness: 1.5pt))

  axes(-2, 7, -2, 4)

  plot-vector(3, 1)
  content((3, 2), text(fill: yellow)[$2*vec(3, 1)$])
  plot-vector(6, 2)
}))



