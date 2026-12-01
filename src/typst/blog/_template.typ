#import "../_template.typ": conf, footer
#import "_posts.typ": posts

#let definition(math, ..rest) = [
  #figure(
    math,
    kind: "definition",
    supplement: "Definition",
    ..rest,
  )
]

#let timestamp(date) = html.elem("time")[#date.display(
  "/[day] [month repr:short], [year]/",
)]

#let sorted_posts(posts: posts) = (
  posts
    .map(post => {
      if post.date == none {
        post.date = datetime(year: 0, month: 1, day: 1)
      }
      post
    })
    // Date-only and full datetime values cannot be compared directly.
    .sorted(key: post => (
      post.date.year() * 10000 + post.date.month() * 100 + post.date.day()
    ))
    .rev()
)

#let post_navigation(title) = {
  let ordered = sorted_posts()
  let current = ordered.position(post => post.title == title)

  if current != none {
    let previous = if current + 1 < ordered.len() {
      ordered.at(current + 1)
    }
    let next = if current > 0 {
      ordered.at(current - 1)
    }

    if previous != none or next != none {
      html.elem("nav", attrs: (class: "post-navigation"))[
        #html.elem("div", attrs: (class: "previous"))[
          #if previous != none {
            link(previous.path)[← Previous: #previous.title]
          }
        ]
        #html.elem("div")[#link("/blog")[≡ Index]]
        #html.elem("div", attrs: (class: "next"))[
          #if next != none {
            link(next.path)[Next: #next.title →]
          }
        ]
      ]
    }
  }
}

#let post(
  title: none,
  description: none,
  date: none,
  tags: (),
  aliases: none,
  draft: false,
  cover: none,
  content,
) = {
  set raw(theme: "../assets/madoromi-natsu-yoru.tmTheme")
  set document(
    title: title,
    author: "Phoenix Ada Rose Mandala",
    date: date,
    description: description,
    keywords: tags,
  )
  metadata((
    title: title,
    author: "Phoenix Ada Rose Mandala",
    description: description,
    date: date,
    tags: tags,
    aliases: aliases,
    draft: draft,
    cover: cover,
  ))
  conf(footer: footer(footer_nav: post_navigation(title)))[
    #html.elem("article")[
      = #title
      #if date != none {
        timestamp(date)
      }
      #counter(figure.where(kind: table)).update(0)
      #counter(figure.where(kind: image)).update(0)
      #counter(figure.where(kind: "video")).update(0)
      #counter(footnote).update(0)
      #counter(math.equation).update(0)
      #counter(heading).update(0)

      #content
      #html.elem("div", attrs: (class: "bsky-comments"))[]
    ]
  ]
}

#let bib = bibliography(
  "../assets/lib.bib",
  style: "chicago-author-date",
)

#let index_list(posts) = {
  let entries = sorted_posts(posts: posts)
    .map(post => {
      let prefix = if post.draft { "(*) " } else { "" }
      (
        html.elem("div")[#timestamp(post.date)],
        html.elem("div")[#link("/blog/" + post.path)[#prefix#post.title]],
        html.elem("div")[#post.description],
      )
    })
    .flatten()
    .join()
  html.elem("div", attrs: (class: "index"))[#entries]
}

/// A linkable point in a post, e.g. `/blog/post#id`. Typst only emits ids for
/// labels that are linked within the same document, so this sets one directly.
#let anchor(id) = html.elem("div", attrs: (id: id))

#let youtube(url, title: "YouTube video player") = {
  html.elem("iframe", attrs: (
    class: "youtube",
    src: url,
    title: title,
    frameborder: "0",
    allow: "accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share",
    referrerpolicy: "strict-origin-when-cross-origin",
    allowfullscreen: "true",
  ))
}

#let media(url, caption: none, linked: false, alt: "", title: "") = {
  let img
  if url.starts-with(regex("^.*youtube|^.*youtu.be")) {
    img = youtube(url, title: title)
  }
  else if url.ends-with(regex("mp4|webm")) {
     img = html.elem("video", attrs: (
       controls: "true",
       src: url,
       alt: alt,
       title: title,
     ))
   }
  else {// if url.ends-with(regex("png|jpg|jpeg|gif|webp")) {
    img = html.elem("img", attrs: (src: url, alt: alt, title: title))
    // todo: warn on missing suffix
    // see https://github.com/typst/typst/issues/1322
  }
  if type(linked) == bool and linked {
    img = link(url)[#img]
  } else if type(linked) == str {
    img = link(linked)[#img]
  }
  figure(img, caption: caption)
}

#let video(url, caption: none) = {
  figure(
    kind: "video",
    supplement: "Video",
    html.elem("video", attrs: (controls: "true"))[
      #html.elem("source", attrs: (src: url))
    ],
    caption: caption,
  )
}

#let carousel(caption: none, ..items) = {
  figure(
    html.elem("div", attrs: (class: "carousel-wrap"))[
      #html.elem("button", attrs: (class: "prev", aria-label: "Previous"))[‹]
      #html.elem("ul", attrs: (class: "carousel"))[
        #for item in items.pos() {
          html.elem("li")[#item]
        }
      ]
      #html.elem("button", attrs: (class: "next", aria-label: "Next"))[›]
    ],
    caption: caption,
  )
}

#let callout(kind: "note", title: none, content) = {
  html.elem("aside", attrs: (class: "callout " + kind))[
    #if title != none {
      html.elem("summary")[#title]
    }
    #content
  ]
}

#import "@preview/merman:0.3.0": mermaid
