// Paper size and orientation of the layouts, and `auto` rows of panels.
#import "/lib/main.typ": *
#import "/lib/layouts/paper.typ": paper-args

#assert.eq(paper-args("a4", auto), (paper: "a4", flipped: false))
#assert.eq(paper-args("a4", auto, default: "landscape"), (paper: "a4", flipped: true))
#assert.eq(paper-args("a4", "portrait", default: "landscape"), (paper: "a4", flipped: false))
#assert.eq(paper-args("a5", "landscape"), (paper: "a5", flipped: true))
// Papers that are already landscape.
#assert.eq(paper-args("presentation-16-9", auto).flipped, false)
#assert.eq(paper-args("presentation-16-9", "landscape").flipped, false)
#assert.eq(paper-args("presentation-16-9", "portrait").flipped, true)
// Custom dimensions: as given, unless an orientation is asked for.
#assert.eq(paper-args((width: 20cm, height: 25cm), auto, default: "landscape"), (width: 20cm, height: 25cm))
#assert.eq(paper-args((width: 20cm, height: 25cm), "landscape"), (width: 25cm, height: 20cm))

#show: gm-screen.with(orientation: "portrait", paper: "a5", panels: 1, margin: 1cm)
#panel(columns: 1, rows: (auto, 1fr))[
  #cell[#layout(size => assert(size.width == 14.8cm - 2cm)) First <first>]
  #cell[Second <second>]
]
// The `auto` row only takes the height of its content.
#context assert(locate(<second>).position().y < 5cm)
