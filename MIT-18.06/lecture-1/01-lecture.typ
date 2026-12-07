#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/cetz-plot:0.1.4": plot

#import "/lib/template.typ": template
#import "/lib/graphs.typ": *

#show: template

#let fg = rgb("#cdd6f4")      // text / axes
#let bg = rgb("#1e1e2e")      // your page background
#let c1 = rgb("#89b4fa")      // line 1
#let c2 = rgb("#f38ba8")      // line 2
#let pt = rgb("#a6e3a1")      // intersection

So in the first lecture, Professor Strang tackles the problem of finding n unknowns from n equations and shows us how we can imagine solving this problem with different perspectives, rather than just blindly (algebraically) solving equations.

He specifically wants us to see two different pictures - Column Picture and a Row picture. Here's what he showed using examples

$ 2x - y = 0 $
$ -x + 2y = 3 $

Question> Can we always find unknowns from two equations?

= The Row Picture

What is the first row? 2x - y = 0, we know that this is a linear equation in 2 variables so let's plot all the possible solutions for this equation on a graph

#text(fill: fg)[
  #canvas({
    draw.set-style(
      axes: (
        stroke: fg,
        tick: (stroke: fg),
        grid: (stroke: (paint: fg.transparentize(85%), thickness: 0.5pt)),
      ),
      legend: (fill: bg.lighten(8%), stroke: fg.transparentize(60%)),
    )

    plot.plot(
      size: (8, 6),
      x-min: -4,
      x-max: 4,
      y-min: -4,
      y-max: 4,
      x-label: $x$,
      y-label: $y$,
      x-grid: true,
      y-grid: true,
      legend: "inner-north-west",
      {
        plot.add(
          x => 2 * x,
          domain: (-4, 4),
          style: (stroke: (paint: c1, thickness: 1.5pt)),
          label: $2x - y = 0$,
        )
        plot.add(
          x => (x + 3) / 2,
          domain: (-4, 4),
          style: (stroke: (paint: c2, thickness: 1.5pt)),
          label: $-x + 2y = 3$,
        )
        plot.add(
          ((1, 2),),
          style: (stroke: none),
          mark: "o",
          mark-style: (fill: pt, stroke: (paint: bg, thickness: 1pt)),
          mark-size: 0.2,
        )
      },
    )
  })
]

So by looking at the row picture, we find our unknowns x = 1 & y = 2. This is the way a lot of people know how to solve 2 equations without just going the algebraic method but there's another way.

= The Column Picture

So first, we will convert those two linear equations to their Matrix form

$ mat(2, -1; -1, 2) mat(x; y) = mat(0; 3) $

Now, we can write the above as

$ x mat(2; -1) + y mat(-1; 2) = mat(0; 3) $

Now what do those matrices next to our unknowns represent? Those are vectors and x & y are their scalars, making up a linear combination which adds up to $mat(0; 3)$.

Now for what value of x and y will the linear combination give that value? We can clearly see x = 1 & y = 2 is a solution. This geometrically looks like this.

#align(center, cetz.canvas(length: 0.7cm, {
  import cetz.draw: *

  set-style(stroke: (paint: white, thickness: 1.5pt))

  axes(-2, 5, -2, 6)

  vector(2, -1, yellow)
  vector(-1, 2, green)
  vector(0, 3, red)
}))

