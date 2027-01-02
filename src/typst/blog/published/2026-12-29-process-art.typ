#import "../_template.typ": *
#show: post.with(
  title: "The process is (part of) the art",
  description: "Reflections on intentional process in the agentic era",
  date: datetime(year: 2026, month: 12, day: 29),
  tags: ("ai", "art", "monograph"),
  slug: "process-art",
)

I've recently begun writing a #link("https://patreon.com/cubething")[monograph.]
This is a large writing project, with lots of note-taking, discovery writing,
and editing. And in addition to all of this there's the notion of keeping things
halfway organized.

I've been a bit disorganized about it on purpose. I have been spending some time
focusing on understanding the craft. How does one write a whole book, anyways?

There's a lot that goes into it. But foremost on my mind is how the hell to keep
things organized on a computer.

I have physical notes too. That paradigm is pretty organic -- you have a big
notebook, a binder full of papers and notes on those papers. But then the writing --
that's done on the computer. And it's a PAIN to transcribe all the notes that I take,
so it's usually best to write them directly on the computer. But how to do this?

I've settled on something inspired by Zettelkasten. I'll bring you through the
note-writing process, but while I do that, let's talk about what it felt like to
come up with all of this.

First of all, let it be known that this was done more or less without AI
assistance, and that this post doesn't use AI at all. Just me, baby!! I've used
AI to write one script, and to transcribe audio to text. I've also ideated with
Gemini, Claude, and ChatGPT, but those discussions are more or less ancillary to
the end product.

But still, they're part of the process. And that's what this post is about --
the process. The end result is important, but something that often gets
neglected by novices (like myself), and by those who consume art, is the craft
itself.

#link("https://ivysly.com/blog/i-give-up-on-games")[Ivy Sly recently lamented]
about the vast changes in process occurring in all software development, but most
poignantly in indie games.

#quote(block: true)[
  agentic AI just takes the fun out of it all. now when i try to program
  anything without ai (and, despite the kinds of things people say, i can still
  do this just fine) it feels pointless. sure i can still build and debug
  software on my own. but do you know how discouraging it feels to toil over a
  bug knowing the whole time that you’re just doing it out of obstinance, out of
  some abstract love for “the craft”, because all you really have to do to fix
  it is to spend \$20 and have the damn computer do everything for you?
]

This sense of pointlessness is really profound. I've felt it myself. I still feel
it. But outside the hardheadedness (and the fear of retribution from the anti-AI
crowd), there's something really important in the process of creating the thing
itself.

#quote(block: true)[
  one thing I don’t think is discussed enough is that the act of programming a
  game is really hard to separate from the act of designing it. *game design is
  baked into the structure of the code itself.* code is not just some element that
  makes the game work; the code is, in one sense, the game itself! thus using
  these tools to generate code for me feels less like getting my brain out onto
  the screen faster and more like commissioning someone who’s very skilled but
  doesn’t understand exactly what I want.
]

The art isn't just the end-product. The end-product, for the producer, really
doesn't matter. The end-product is not what makes the art _art._ If it's slopped
out, then there can be nothing profound about it. It cannot be weird, suffused
with local meaning. It can't be an expression of anything. It can't point us to
something outside of ourselves, toward the ineffable.

I'm noticing this in my hand-crafting for Quell, now that I've switched from a
code-only workflow to an asset-based workflow. (Bevy -> Godot) It's completely
changed the way I approach the art form. I'm no longer so concerned about the
esoteric curvatures of the API (though that does effect me, and thus the design
of the game), so I can focus on an iterative process where I have direct
feedback with the thing I'm making. For example, I've built this weird and
bespoke shadow-casting method for a shaded 2d-in-3d look that no AI would have
come up with, and the only reason i managed to think of it was because i was
banging my head against the API.

And this is true for the writing process as well.

I'm not writing this in Obsidian or Word or any conventional GUI-based thing. I
wanted to mimic the way I've been taking notes IRL for a while now. So I use Zed
to edit plaintext files like they were pages in a journal.

```tree
❯ tree ./notes
./notes
├── 2026-12-17_2.typ
├── 2026-12-17.typ
├── 2026-12-19.typ
├── 2026-12-20.typ
├── 2026-12-21.typ
├── 2026-12-22.typ
├── 2026-12-23.typ
├── 2026-12-24.typ
├── 2026-12-29.typ
├── README.md
└── _template.typ

1 directory, 11 files
```

Over time, I've found that it's utterly hopeless to try to keep the files
organized by topic. I'll spend too much time focusing on organizing, and not
enough on writing. In the end I spend too much time on it, and end up with
nothing useful! So instead, I've built out this very simple structure.

Each file gets a list of tags. Then, I can query the tags. It looks like this:

```sh
> ./scripts/list-tags.py | glow

Tag                                │ Documents
───────────────────────────────────┼───────────────────────────────────────
_author:c thi nguyen               │ 2026-12-24.typ
_author:cj the x                   │ 2026-12-24.typ
_author:Coeckelbergh               │ 2026-12-22.typ
_author:Gunkel                     │ 2026-12-23.typ
_author:hbomberguy                 │ 2026-12-24.typ
_author:Landgrebe & Smith          │ 2026-12-23.typ
_author:simone de beauvoir         │ 2026-12-29.typ
_author:wang                       │ 2026-12-21.typ
_EXCERPT                           │ 2026-12-20.typ, 2026-12-21.typ
_meta:structure                    │ 2026-12-19.typ
_READINGS                          │ 2026-12-21.typ, 2026-12-23.typ
_theme:aesthetics                  │ 2026-12-17_2.typ
_theme:ai                          │ 2026-12-17_2.typ, 2026-12-20.typ,
                                   │ 2026-12-21.typ, 2026-12-23.typ
_theme:ethics                      │ 2026-12-17_2.typ, 2026-12-29.typ
_theme:math                        │ 2026-12-20.typ
_theme:moral agency                │ 2026-12-22.typ
_theme:quantification              │ 2026-12-17_2.typ
advertiser model                   │ 2026-12-24.typ
affect                             │ 2026-12-20.typ
ai definition                      │ 2026-12-21.typ
alignment                          │ 2026-12-23.typ, 2026-12-24.typ
axioms                             │ 2026-12-20.typ
care                               │ 2026-12-22.typ
children                           │ 2026-12-29.typ
collective agency                  │ 2026-12-22.typ
cover                              │ 2026-12-24.typ

<...>
```

I can easily ctrl+click on the note's name to open it in the editor. If this is
too long, I can just `grep` or `fzf` it.

It felt good to come up with this! It was intuitive, but only because I've been
writing notes in a similar style for so long. And the cool thing is that this is
entirely bespoke. It's _my_ process, and from it will come _my_ art. (If you
consider a philosophical monograph an art piece.)

But it was also tedious and slow. Really, I came up with this system so I had an
excuse to go back and read through my old notes and remind myself what it was
that I was even doing. I had made a system as an excuse for doing the thing I
was meant to be doing. And it did, genuinely, help! Tagging things makes
searching for relevant content easier. But most importantly, I _did not automate
this process._ This was an intentional decision. If I had avoided actually
writing the tags myself, then that would have completely defeated the purpose of
writing the tags in the first place.

An AI processes things in a way that is totally invisible to us. We only see the
end result -- the CoT, the response, the generated image, etc. But this tends to
produce a "better" result -- at least for something where the precise form is
irrelevant to the end product.

Software systems are exchangeable. If it takes the same input and produces the
same output, then it's the same software -- at least by business logic.
(Obviously this is an oversimplification. The implementation changes the
efficiency in terms of time and memory. But still, these are mechanical parts
which can be exchanged without affecting the end result.)

But that's not true for art. Art is highly specific, highly local. When we write
things down, we're showing what we value, what we think is correct, or
interesting, or fun to do. These marks we make are an indication that _we were
here._ They indicate that a human, with their complex values and ways of being,
was here, at this moment, thinking this thing.

To a certain extent, an AI can do this. But it won't be _your_ art.

People who prompt a highly capable agent to make a whole game autonomously are
acting with a consumer's mindset. They're not making anything interesting. I
heard the take recently that software will become a meme, that prompters will
become influencers. Ideas people, producing vertical slices that nobody will
play, and flooding the storefronts with slop.

This isn't to say that AI can't be a part of your process. I use it, quite
often. But if the process is to remain meaningful then you need to carefully
choose which parts you want to pursue yourself, and which parts you want to
outsource. You need to determine which parts can be done quickly, sloppily,
without your touch, and which parts can only be done by you.
