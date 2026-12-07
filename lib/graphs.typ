#import "@preview/cetz:0.5.3"

#let axes(x-min, x-max, y-min, y-max, tick: 0.1) = {
  import cetz.draw: *

  //x-axis
  line((x-min, 0), (x-max, 0), mark: (start: ">", end: ">", fill: white, scale: 1))
  //y-axis
  line((0, y-min), (0, y-max), mark: (start: ">", end: ">", fill: white, scale: 1))

  for x in range(x-min + 1, x-max) {
    if x != 0 { line((x, -tick), (x, tick)) }
  }
  for y in range(y-min + 1, y-max) {
    if y != 0 { line((-tick, y), (tick, y)) }
  }
}

#let plot-vector(x, y) = {
  import cetz.draw: *

  line((0, 0), (x, y), stroke: yellow, mark: (end: ">", fill: yellow, scale: 1.8))

  line((0, 0), (x, 0), stroke: green, mark: (fill: green, scale: 1.8))

  line((x, 0), (x, y), stroke: red, mark: (fill: red, scale: 1.8))
}

#let vector(x, y, color) = {
  import cetz.draw: *

  line((0, 0), (x, y), stroke: color, mark: (end: ">", fill: color, scale: 1.8))
}

