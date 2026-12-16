// #import "_template.typ": *
// #show: post.with(
//   title: "Can AI Be Used in Good Faith?",
//   tags: (),
//   draft: true,
//   date: datetime(year: 2026, month: 11, day: 30), // TODO: UPDATE ME
// )

== outline and intruction (REMOVE ME)

#html.details()[
  #html.summary[outline]

  three passes, three checkboxes. update the outline as you pass through.
  - first draft
    - *goal:* make it exist
    - have a thesis and an outline which clearly lays out the argument
    - split things into sections, i.e. logical units
  - 'unit testing'
    - *goal:* first pass at polishing for internal consistency
    - is the section coherent, consistent, self-contained?
    - are the references correctly cited?
  - 'e2e testing'
    - *goal:* final coherency check
    - do the transitions work?
    - is the narrative threaded throughout the essay in a clear and insightful
      way?

  + [x][ ][ ] Introduction
  + [x][x][ ] using AI in bad faith
    - the rejected contribution
    - my plea and the response
    - why does this policy exist? - Big Walk and the IGF jurors
    - conclusion: I was acting in bad faith. how can i rectify this? are they correct to totally abstian from AI usage?
  + [x][x][ ] well, how did i get here?
    - brief autobiography: how did i begin acting in bad faith? what incentives lead me there? I am not the only one.
    - definition of value capture. application to the analysis of my own life.
  + [x][x][ ] Models and Meaning
    - Thesis: We must align ourselves with the tools as much as we align the
      tools with ourselves.
    - Could be good to bring in Noë here.
  + [x][ ][ ] Models and Metrics
    - LLM primer
    - Scores and metrics
    - LLMs are inherently metric-bound and thus cannot take over human life in
      general. they lack the ineffible.
  + [ ][ ][ ] Quantity and the Ineffible
    - thesis: Quality-to-quantity incompleteness entails impossibility of a
      complete expression
    // How to argue this? Proceeding from quantity, and extrapolating to model
    // behavior, is a bit weak -- could be argued that AI consciousness / access
    // to the ineffible _supervenes_ on deterministic, quantified behaviors.
    // But a parallel cannot be drawn between _our_ consciousness and any
    // potential AI consciousness -- nature is inherently nondeterministic,
    // but AIs are not. Our decisions are based on the quantum flux underlying
    // our meat sacks. Software is always inherently deterministic because
    // determinism (predictability) is a built in feature of all quantification.
    // Could a consciousness arise from a fully deterministic process? I argue
    // no: the things we find characteristic of consciousness -- freedom,
    // ambiguity, and total cover -- are not included in any single
    // deterministic system. But couldn't we have multiple deterministic
    // systems mixed together into one model, thus allowing for layers of
    // integration, and perhaps by that way allotting for ambiguity and total
    // cover? Perhaps, but even this doesn't account for _freedom,_ because
    // the state of a quantified systems is always representable in quantified
    // form.
    - Freedom as choice, and a model's lack thereof.
    - Ambiguity, and the model's inability to handle it.
    -
  + [ ][ ][ ] Seriousness and Coping
    - Primer on rationalism, lesswrong, scientism.
    - The history of the rationalist ideology, how it relates to academia and
      the trickle-down effects of the analytic-continental divide. Yudkowski
      follows Carnap follows Kant.
      - quote: Engels on the history of the French revolution; the reign of
        terror is the reign of reason.
    - Definition of the ineffible
      - The ineffible is a sense beyond reason which guides our actions. It is a
        non-linguistic = unquantifiable form of cognition. It is an aesthetic
        cognition, one which only occurs through metacognition and self-awareness.
        It is not available to transformer models because they operate entirely on
        data, and their sole purpose is to produce. The ineffible makes itself apparent
        in silence. (cf Sontag)
      - this deserves its own essay, a positive counterpart to the negative
        dialectics used here.
    - longtermism is wrong because they are oriented toward a
      mythical projected future, when our focus should be on improving the
      conditions for people who live _now._
    - from a Marxist perspective: it is wrong because it is ahistorical; instead
      of basing its ethics on material history it bases its ethics on an ideal end.
      Kant's kingdom of ends. it follows toward a _telos._
    - longtermism is a utilitarianism -- an ethics based on metrics. an ethics which
      explicitly calls for value capture. their metric is 'utility.'
    - as we've discussed this loses out on the ineffible, an essential quality
      of the ethical
    - on seriousness and its discontents: the serious man is dangerous because
      he is inflexible. the left must not become inflexible. careerism,
      corporatism and rationalism as serious worldviews.
  + [ ][ ][ ] Tyranny // how the ideology manifests itself in the political
    - allo-exploitation and burnout, cf BCH _Beyond Disciplinary Society;_ he
      characterizes contemporary society as achievement-society
    - On regressive ideologies - what would it mean to give up cars?
      - a good case for ideological flexibility and a tepid defense of anthropic
      - might drop this one
    - TODO: On slop: blame the user, not the tool. on flooding the zone.
    - TODO: on the deleterious effects of outsourcing inference to a machine
      - "the psychological effects of nobody telling you no must be like getting
        kicked in the head repeatedly by a horse"
      - sycophancy in llms is not an inevitability, but a consequence of
        training, i.e. 'instruct' style training. they're _made_ to be good
        little workers, not critical, independent thinkers. A consequence of the
        bourgeois mentality -- they're intended to be wage slaves, a direct
        translation of capital into intellectual labor, with no push-back, no
        independence. So the deleterious effects are a consequence of never
        having your beliefs questioned.
    - Keep the inference, ditch the incentives. A case for redistribution.
    - TODO: using the master's tools, uncriticality, and bad faith
    - TODO: nguyen and de beauvoir on value sovereignty, choosing one's own
      path, but critically, how values come from outside of us, not within.
  + [ ][ ][ ] Moving forward - Suggestions for ethical usage
    - Defining dual power
    - Argument against giving up AI: Somebody has to do it right.
    - On a potential future
      - define data sovereignty, inference sovereignty, free software
        - potentially mention the abolishment of IP, given its superfluous
          nature in an ideal society, with the giant asterisk that it is _good_
          to have it around now, and perhaps it ought to be strengthened, though
          this may be an impossible task.
      - alternate online spaces with strong ai usage policies
        - and of course, better incentives on the platform itself
        - cf cohost, rip
        - cf p2p networking and mesh nets
      - local inference
        - difficulty: wrestling control of hardware manufacture from the
          capitalist class. compare nvidia spark (vendor lock-in) vs framework desktop (fully diy, but one company is not enough) -> https://frame.work/desktop
        - difficulty: bringing down the resource requirements for local
          inference. mention qwen, inkling.
        - the point is not that _everybody_ should do this, but that it should
          be _feasible_ to do this for the average consumer
      - ecological power consumption -- renewables, phasing out of gas and oil
        through economic incentives
    - On concrete steps to take now
  + [ ][ ][ ] Conclusion (TODO)
    - I have written a personal AI policy which I believe will help me maintain
      good faith. I will continue to use AI to contribute to code, and will be
      switching to a different dialogue management tool.
    - The IGF jurors and the dialogue tool's owners are not at all in the wrong.
      They are doing what it takes for them to act in good faith. I will do the
      same.
]

= Introduction

You might gather from my homepage that I am a software developer invested in the
creation of independent games. And you might, noticing the #link("/ai")['ai
  policy'] link the header, suspect that I have some sort of stance on AI usage.
Well my insightful user, you're quite right! And you've found yourself at the place where I work out exactly _why_ I have the policy I do.

As an engineer, I've found myself increasingly using AI for code and the
surrounding technical documentation. But the current trends in the indie scene,
especially among the left, is that of total abstinence. This burned me recently,
and I want to investigate why -- why was I incentivized to use AI in a deceptive
manner, and should I abstain from its usage?

We're all increasingly using AI, whether or not we want to. Inference and its
owners are shaping our world through massive technological change, culminating
in a deluge of slop content and political upheaval. It serves us in times like
these to step back from the chaos of our everyday lives and to understand how on
earth we managed to fuck things up this bad. So in this post I want to
investigate some ideas surrounding AI usage, focusing particularly on LLMs for
inference and text generation. I've attempted to make the discussion as
generally accessible as possible -- any technical details are not really
important to the discussion, and are included only for precision and clarity.

Before we begin, it should be made clear that I do not want to call anybody out
in this post. That's why I've anonymized the information above. The point is to
determine how we got in this situation and why I was so hurt by it, not to call
for harassment. Witch hunts have taken place on both sides of this debate, and
the very last thing I want to do is to contribute to that.

_*AI Disclosure:* LLMs were used early in the writing process to find some text
citations used in this essay._

== Using AI in Bad Faith, or, How I Shot Myself In The Foot

I've been planning on using a particular dialogue runner in my game project for
some time now. It finally came time for me to start writing, and I realized that
the integration for my engine of choice was behind. I figured that if I wanted
to see progress I should contribute and update the codebase to support modern
features.

When I got into the codebase there was, as predicted, a lot of work to do. The
codebase had originally shipped a rust port of the compiler as well as a runtime
and Bevy plugin. But time moves on. The project was left a major version behind.
After discussion with the maintainer of the crate, we agreed that I could take a
stab at it. He warned me ahead of time that AI usage would likely be rejected.
No problem, I thought. I'll go without.

I contributed a few PRs without AI assistance but, two weeks into this journey,
as the holidays crept up and my financial situation turned dire, I decided that
I just didn't have it in me to trudge through all the busywork needed to migrate
this crate on my own. So, rather than give up, I "hired an intern." This was
clearly a bad faith decision on my part. If I wanted to remain in the company's
good graces, I shouldn't have done that.

Still, I carefully proceeded, using my judgment at every turn and writing the
majority of the code by hand. Most of what was written by the AI were things
like tiny snippets of CI code or code-review style fixes for small bugs. Some
tests were authored by LLMs, later edited for style and consistency. They were
also used for semantic search and help grokking the codebase, as well as
discussions on design, i.e. to point out any unintended consequences of my
actions. As I've emphasized in prior writing, my style of AI usage is focused on
making better code, faster. I use them to help me get unstuck, not to do things
for me.

Another week of work on this PR, in which I replaced the compiler port with
calls to the CLI, rewrote large portions of the inner mechanisms, and made
changes to the public API. After some rounds of back and forth with the
maintainer, we agreed to create a monolithic PR with all the design changes
rolled in.

In that PR I disclosed AI usage.

When alerting the maintainer, I wrote this in his DMs. He, for his part, is not
the author of the staunch anti-AI contributor policy (which is not published
anywhere, if it exists at all), and seems to me to be a moderate on AI usage in
code.

#quote(block: true)[
  i feel the need to preemptively apologize for the ai usage in this pr and any
  headaches it may cause you. i figured it would be better to be upfront about
  it. unsolicited opinion below. feel free to ignore it i just really think i
  need to make my stance clear.

  i am myself of two minds about the subject. the whole software industry these
  days strikes me as a bad faith institution. yet i am unwilling to turn time
  backwards and go back to the lower quality standards i had before using llms.
  as an engineer i love the technology but as a human being trying to raise my
  daughter in a just and humane world i am appalled by the utter callous
  viciousness of the perpetuators of this tech and the systems of power which
  have brought it about. but as a good marxist i have to say that capitalism
  brings upon its own demise... and like engels i will argue against utopian
  socialism and unattainable ideals of purity. ... but all of that is
  unsolicited and i hope i do not overshare.
]

He was kind enough to check in with the project leads for me. This is what he
sent back, quoting them:

#quote(block: true)[
  I appreciate that the user has put in effort of their own, and this is a more
  detailed AI disclosure than you usually see, but it's important to us (and to
  our userbase) that [our project] doesn't incorporate contributions where
  there's any doubt about whether there's AI or not. If we merged this PR, I
  feel that we would not be able to refer to this project as one that doesn't
  use AI.
]

It was suggested that I simply remove any AI-written code from the codebase.
That struck me as a blatantly impossible task, and perhaps an admission of
ambivalence on the maintainer's part. What would it even entail? The project
lead seems to have a complete abstinence mindset toward AI. In order to meet
those standards I would have to rectify the entire process of creating the
written artefact -- the semantic search, the arrangement of commits, the design
discussion with the LLM -- which simply isn't possible. Even if I were to start
it over from scratch with all AI features disabled, there is no way to extricate
the _influence_ of the design discussion from the finished product. Not to
mention, _I already wrote all the code._

I felt utterly rejected. It took a lot of bravery for me to mention my will to
contribute, and to create that contribution. I finally felt like a senior-enough
engineer to take a codebase and run with it, senior-enough to contribute to the
direction of a tool that my community uses. Frankly, I really needed the ego
boost considering I had just been rejected after a months-long interview
process. And it seemed like it was going well, up until I disclosed my AI usage.
But isn't that what we're _supposed_ to do? I felt like I was being punished for
trying to be ethical, and worse, that there was nothing I could do to atone.

// todo: media: ai cook poop meme. note this is literally puritanical in origin i.e.
// dog poop brownie

I'm not the only one who's been in this position. Consider the case of _Big
Walk,_ house house's 2026 masterpiece about exploring an Australian island with
your friends. Several IGF jurors
#link(
  "https://blog.lauramichet.com/some-igf-jurors-released-a-statement-about-ai-usage/",
  [ released a joint statement ],
)
where they collectively rally against AI usage, prompting house house to
disclose and apologize for a small amount of AI usage in their
game.
#footnote[
  I'm not entirely certain of the timeline on this, but I know
  there was a leak which exposed house house's AI usage around this time.
]
I imagine the authors of this library are in total agreement, or at the very
least that their business, targeted largely toward wholesome indies, relies on
their total agreement.

#quote(block: true)[
  The IGF has affirmed that we may cast our votes according to our own tastes
  and values. But we, a contingent of IGF jurors, feel that this trend [(AI
  usage)] and the games embracing it deserve stronger pushback than a vote in
  silence.

  We, the undersigned IGF jury members, believe the following:

  1. That generative AI has [various negative social and ecological] effects
  2. That these harms do not depend on what is generated
  3. That AI-generated code is not an exception to these harms[, and that the
    harms perpetuated by AI extend to] past work used to train these models
    without the creator's consent.
  4. Finally, that the use of these tools is neither a forgone conclusion [...]
    nor that their adoption has been wholly voluntary.
]

I can't bring myself to fully disagree with any of this. AI is being used right
now to prop up fascism
#footnote[
  Lower-case-f fascism, as used in the common parlance as
  a far-right movement or ideology. I'm not thoroughly convinced that's the
  technically correct term for what's happening in American society at the moment
  -- we're in an authoritarian _neoliberalism,_ perhaps closer to Italian fascist
  corporatism than German fascism. Thus Zuckerberg's commitment to 'moving fast
  and breaking things' -- often compared with
  #link("https://www.arthistoryproject.com/artists/filippo-tommaso-marinetti/the-futurist-manifesto/")[the
    Futurist Manifesto.]
] and destroy the planet; it's being used as an excuse to lay off workers; the
deleterious effects of its unconstrained usage on individuals, i.e.
cyberpsychosis, are well-known and widespread; and the very training of this
data has been the single most massive breach of norms surrounding
intellectual property.

But nonetheless I feel they're missing something important. These tools _work,_
and, when trained and used properly, both accelerates production and improves
the quality of goods. -- At the very least, this is true of code. I cannot speak
for the visual and auditory arts, since I take an abstinence approach to this
class of neural nets, though to my untrained eye AI usage in these fields is...
pretty bad. (Cf #link(
  "https://www.youtube.com/watch?v=7Nl_a8KruMo&pp=ygUNYWNlcm9sYSBkbHNzNQ%3D%3D",
  [Acerola on DLSS5 for a more considered analysis.],
))

// I need to define bad faith somewhere in here. But frankly I don't want to read Sartre, i find him so distasteful...

It seems that any attempt to use AI in an ethical manner would necessarily
proceed in bad faith. On the one hand, I am an anti-authoritarian to my core,
and the techno-fascists are my enemy. On the other hand, I use their tools. This
internal contradiction -- an subconscious lie to oneself, to justify ones
actions despite knowledge of a difficult truth -- is exactly what bad faith is.
When faced with this we ought to dredge up the source of this untruth and
resolve the contradiction -- in Hegel's terms, to sublimate the contradiction
into a higher form, closer to truth.

To that end, I want to use this opportunity to investigate the ethics and
pragmatics involved here. I want to know whether or not a staunch anti-AI
contribution policy is necessary or good, and to evaluate my own AI usage. Above
all, I want to do right, so if the AI luddite's commitment to absolute
abstinence is in fact the better choice then I want to join them.

Otherwise, I will be switching to something else.

== Well, How Did I Get Here?

// #media(
//   "https://www.youtube-nocookie.com/embed/_rek1TzX2vw?si=cRqaP9LMUHWlVoNZ",
//   caption: "IT'S POWERED BY A FORSAKEN CHILD?",
// )

// todo: probably don't need this motivation paragraph
As we all know, LLMs are powered by the torment nexus. Large-scale data centers
\= environmental catastrophe, etc. -- you know the story by now. I don't say
this to brush it off, I hope I am clear that the abuses of large-scale inference
are utterly appalling. But until a few weeks ago, I wasn't assessing my own
usage in that light. What follows in this section is a bit of autobiography, to
explain why and how I fell into a bad faith relationship with AI. Consider it an
autobiography in the style of Derrida, which is to say, it's never really just
about me.
#footnote[
  For Derrida autobiography is always already an analysis of the relations
  between the individual and their conditions. Cf.
  #link("https://plato.stanford.edu/entries/derrida/")[SEP, _Derrida_], §3.
  #quote[We find the idea of auto-affection (or self-affection) in ancient Greek
    philosophy, for example in Aristotle’s definition of God as "thought thinking
    itself." Auto-affection occurs when I affect myself, when the affecting is the
    same as the affected. [...] Derrida will frequently write about
    autobiography as a form of auto-affection or self-relation. [...] Always,
    Derrida tries to show that auto-affection is hetero-affection; the experience of
    the same (I am thinking about myself) is the experience of the other (insofar as
    I think about myself I am thinking of someone or something else at the same
    time)]
]

I am trans woman born and raised in Kansas who has for the past seven years
worked software contracts and the occasional WFH W-2. I got lucky to have my
start in software around 2019, when WFH became the norm, and that I managed to
stick with it for this long. But with recent return-to-office mentalities and
the utter displacement of my style of work with AI-skilled contractors, it
should go without saying that the past few years have been _extremely
trepidatious._

Up to this point I have managed to avoid spending a substantial amount of time
in the company of bigots, largely by staying at home. I'm no longer afforded
this luxury. My attempts during financial downturns to get a stable 'shit job'
e.g. at a local bakery almost always end up in consistent misgendering and
debilitating anxiety episodes. So, circa June 2025, I felt myself pushed to use
AI. I had previously been a 'refusenik,' but rising debts, social
precariousness, and my partner's exhaustion pushed me to give in. Either I get a
job using LLMs, I thought, or I die.

I had just gotten off contract with Microsoft Research when I started working on
the dialogue system above. As you might expect, at MS Research we were
encouraged to use LLMs heavily. I went into this contract with the desire to
master the tool I had been given. At the start, I went a bit off the deep-end
and created an extremely vibe-coded project, leaning heavily into
automation-as-acceleration. My thought process was that I ought to see exactly
how much I can get away with before I dial back in. The majority of the
remaining time in my contract was spent cleaning it up (though it would have
likely been faster to toss it and start over, having learned something). Up
until I signed this contract, my primary issue with using LLMs as coding
assistance was their efficacy. I had been using free tier models (when
possible), or just copy-pasting stuff from a Claude web chat. In comparison with
my prior LLM usage, unlimited access to frontier models was an absolutely
mind-blowing experience. And this was right as Fable and Astra were being
released -- very exciting times! We were right on the heel of the Millennium
problems in mathematics. Navier-Stokes fell shortly after my contract expired,
the Reimann hypothesis while I was writing the PR above. For many people like me
who are enamored with the notion of progress in the sciences, it was -- and
still is -- hard _not_ to be enthusiastic about these gains and the potential
for the future.

I was in the midst of value capture. I _had_ to value LLMs because refusing to
do so meant a refusal of my chosen career and my financial wellbeing. I was
forced into bad faith, to accept a contradiction within myself in order to
survive. That contradiction was between the efficacy of AI and its social harms.

C. Thi Nguyen defines value capture in his 2026 book, _The Score._

#quote(block: true, attribution: cite(
  <nguyenScoreHowStop2026>,
  supplement: "p8f",
))[
  [S]ometimes, we let some external, institutional systems -- rankings, metrics,
  and measures -- set our desires and goals. Let’s give this phenomenon a name.
  Call it value capture. Value capture happens when:
  1. Your values are rich and subtle -- or developing that way.
  2. You enter some social (typically institutional) setting that offers you
    simplified, often quantified renditions of your values.
  3. The simplified versions take over.
]

In my case, my values -- namely, technological optimism -- was captured by the
apparatus of silicon valley tech bros. My original enthusiasm had the shape not
of naïve adherence to whatever new changes were happening, but in a faith in
technology to, under the right guidance, progress toward the betterment of
mankind. This value was taken up by the tech execs, who simplified it, stripped
out the nuance, and crucially, placed themselves in leadership.

If we look back, the move to capture our values is fairly obvious. The first
alarm was the intentional psychological manipulation of social media users to
keep them on their platforms and gain more ad revenue. Tech execs genuinely
believed that they were doing something good by harnessing behavioral psychology
to encourage online socialization -- or at least, that is the narrative. The
like button and its fallout is perhaps the most bald-faced
metric-to-value-capture pipeline we've seen. The quantification of values
flattens them out, removes the nuance and the richness from them, leaves us
hollowed out and docile.

#quote(block: true, attribution: cite(
  <nguyenScoreHowStop2026>,
  supplement: "p11",
))[
  It’s particularly easy, with Twitter, to see the exact contours of the value
  shift. The platform’s scoring system -- its Likes and Retweets and Follows --
  doesn’t register empathy, or understanding, or finding out something that
  really transforms you down the line. It measures quick-fire popularity.
  Twitter’s metrics don’t capture the difference between somebody who chuckled
  for a second at your tweet and somebody who was shaken to their core. If they
  both just click Like, then Twitter counts them the same.

  [...] You encounter a deep tweet. At first you don’t like it; you disagree
  with it. But it sticks in your craw; it gnaws at you. Slowly, it changes your
  mind—but that takes a week. The value of that tweet comes in a slow burn. But
  it’s pretty unlikely that you’ll go back and find that tweet to Like it. [...]
  One of the central reasons we communicate with each other is to learn, to be
  challenged, to have our understanding transformed, which takes time. But that
  kind of communication isn’t valued by Twitter’s scoring system.
]

Techno-optimism is not the only way I've been value-captured. I also spend way
too much time on bluesky, like everybody else. And like everybody else, this
pushes me to value certain things -- short, snappy comments over thoughtful
dialogue, for example, a defense pattern of in-group behavior. Flattening out
every possible response into a click or an SMS length message incentivizes us to
create content which is engaging over content which is insightful. Hate and fear
are by far the most engaging. And there has been a lot of hate and fear over AI.

// THE THESIS STATEMENT AND OUTLINE OF THE PAPER IN BROAD STROKES
== Models and Meaning

AI is being pushed on us in many harmful ways. But I want to argue that the
evils levied on us by this technology are not inherent qualities of the
technology, and that there are ways it can be used ethically. We shouldn't hate
the clanker, which after all is only following instructions, nor should we hate
everybody who uses them, though I will happily admit that slopmongers should go
to hell. What we should hate is the structure which coerces us into using AI,
and which incentivizes our employers to weed us out in pursuit of profit. To
show this, we'll need to take a (quick, and shallow) look at how AI works and
why its being used as it is. The discussion will focus on LLMs -- a particular
class of AI, which happens to be the most powerful one, and the one with which
most people are familiar -- but we'll briefly talk about other kinds of model as
well.

It should be clear by now that LLMs can be extremely efficacious tools in the
right context. We've seen huge improvements in data-heavy quantitative sciences
like astronomy, biology, and computational linguistics. New planets and
planetoids have been discovered by trawling archival history; the science of
protein folding, epigenetics, and cancer research is accelerating; semantic
analysis of language is _booming_ right now, leading to code generators, richer
natural language translation, and semantic search. Even in the social sciences,
large datasets are more easily accessed and combed for patterns. Semantic
analyses of large text corpora can juxtapose ideas that previously were miles
apart -- and this has had no small part to play in the recent breakthroughs in
mathematics, which get their success largely by bringing disparate techniques
together, and extrapolating from them. We don't yet know the limits of this
technology, but it's been amazingly effective so far.

On the other hand, we have the deluge of slop being put out by AI, most
annoyingly by audio and visual generators. The quality of their output is
dubious to any trained eye, but no doubt it's been improving since Deep Dream.
Generative media models have already been trained on massive datasets, granting
them a general foundation, and fine-tuned to replicate the trappings of certain
artists and styles. For advertisers and small businesses which can't afford to
hire an artist, and for whom art was always a means to an end, this provides a
cheaper means of promoting their products. This has pessimistic implications for
art as a trade though, which has always had a rough time in the mechanical age.
// todo: the should just be regular paragraphs, but not here. they are about the
// personal virtue conception of ai usage -- artisanship
#footnote[
  Some luxury brands such as Prada are releasing adverts now which feature
  hand-drawn animation as a response to blacklash concerning e.g. the infamous
  Coca-Cola AI slop Christmas ads. This feeds into an already existing trend in
  fashion where luxury is equivalent to hand-made -- an emphasis on artisan
  goods which has been the norm since industrialization first began. This is
  often referred to as performative labor, and can be especially be seen in
  gourmet food trends like hand-made pop-tarts. It's another way that
  high-quality goods have been reserved for the elite, while the poor are left
  with slop.
]#footnote[
  For comparison, consider the rise of photography and large-scale printing for
  billboards and general signage. Many artists lost their jobs -- nobody was in
  the factory painting the same thing over and over anymore. While this put many
  people out of work, I would argue that by and large it was a good thing. The
  less menial, large-scale factory labor we need to perform the better. It frees
  the artist up to use their skills for more meaningful work. The same might be
  said for the technical writer in the age of the LLM -- though we've seen what
  effects this has had on the Internet at large. Again, it is a deluge of slop,
  of low-quality, cheap artifacts that nobody really wants. And again, it's a
  matter of aligning these tools to our purposes, and training ourselves to care
  about the quality of our output.
]

Though, we've also seen generative media models in use in subtler, more
practical ways for a long time now, e.g. in computer vision, graphics upscaling,
and speech to text. If you've ever used a background in a video call, played a
game in 4k, used speech-to-text in a tiktok, or transcribed a voice message,
then you've used a generative media model. Many times now the models and the
hardware running them come invisibly embedded in our devices.

But we're missing something here. That's the quantitative fields -- the
empirical sciences, engineering, economics. In other words, _practical_ things.
But what about the arts and the humanities, fields that resist quantification?
What about the things that give our lives meaning?

// setting up the question. the thesis of this section. perhaps the whole essay.
I'm not convinced that AI will ever be able to solve any problems in the arts
and humanities. I could be wrong -- I didn't think they'd solve the Reimann
hypothesis -- but I have good reason for believing this. The particular rigor of
the humanities doesn't lend itself to AI inference. In the arts and
humanities, there really aren't such things as _solvable problems._ Generative
models have repeatedly shown themselves to fail at understanding what is
meaningful, beautiful, and just. That is, they do not seem to have an inherent
sense of _value,_ and it is value that is at play here.

// clarifying the question
If we want to analytically rule out the use of generative models to infuse our
lives with value, then we need to understand exactly what the models are used
for and how. We need to understand what exactly the _goal_ of using a generative
model in this manner is, and to show that this goal is not achievable given the
constraints of the model architecture itself.

I'm not convinced that we can do this. But we need to get clear on the question.
What is it, exactly, that we want to exclude AI from? What _kinds_ of usage are
in play here, and why? The AI abolitionist would say that _all_ AI usage is
unethical, no matter the use case, no matter the manner in which it is used, no
matter the model underlying that usage. I don't think that this is a tenable
position. But I also see in it a grain of truth.

I want to argue that generative models inherently cannot sense quality or value
in any meaningful way, while we can. And further, that while we _can_ sense
value, the values we choose are often inconsistent or impractical. We too often
fall into seriousness, a kind of inflexibility surrounding our values, and this
burns us when faced with new situations.

So, one necessary condition of ethical AI usage would be to align our values and
the values embedded in these models. This is a two way relationship: alignment
requires us to train the models according to our values, but it also requires
setting our values in accordance with the affordances of the tool. I'll call
this personal ethic the _virtue_ aspect of ethical AI usage. The question of
virtuous AI usage is this: how do we best align our tools and our values?

An analytic investigation is not enough. We live in a society, after all. In
order to understand the impact of AI usage in its full light, we also need a
_critical_ analysis of the technology and its effects on society. This is the
second aspect of ethical AI usage, and another part of alignment, which I'll
call the _social_ aspect of ethical AI usage.

So now we've come to the real questions. I began by wondering if I could use AI
in good faith, and by extension, whether anybody could. But what I meant by
'using AI' was unclear. Using _what_ models, under what circumstances, owned by
whom, to what end? Are there any combinations here, extant or potential, where
using AI doesn't conflict with our values? What is it, after all, that we
_do_ value, and how can we align ourselves and our tools to those values? And if
we're to engage with a new ethic, we need to define what it _means_ to value
something. What is the structure of valuing, how does AI reflect that, and can
it be used to further our aims?

This is a very wide-ranging series of questions, far more than can be thoroughly
discussed here. For now, I want to focus on one particular aspect of this
broader range. The goal will be to discuss as many of the above questions as
possible while chasing one answer: Can AI be used to make art? To answer the
ethical question, we'll need to put a parenthetical at each stage: Can (ethical)
AI be (ethically) used to make (ethical) art? That is, if all of this is to come
together into something ethical, each part needs to be aligned.

The AI model itself needs to be aligned with our values. This is the question of
_AI alignment,_ and has a vast literature surrounding it. Issues in this space
include harm reduction in AI usage, e.g. reducing sycophancy in the tool and the
consequent psychosis; minimizing the cognitive decline through offloading of
difficult tasks to the AI; ensuring the models don't output harmful content,
e.g. containing hateful speech or recipes for biological weapons. We'll only
touch on it briefly here.

Next, the person making the art needs to be ethically aligned. That is, the
intent of the person using the tool ought to be toward a positive end. It's easy
to see the effects of deleterious usage: _slop,_ a endless mountain of it. Mass
harassment, an increase in misinformation, the clogging-up of critical data
infrastructure with garbage code. Done poorly, AI usage has a _slew_ of terrible
results. But done well, it can solve long-standing problems and improve our
lives in countless ways. It is a very powerful tool and we must use it
responsibly. This means developing both a personal ethic and a social one --
there are virtue aspects and social aspects. To investigate this properly,
we need to understand the incentives behind its usage.

Then, finally, the question of "ethical art" -- what a loaded phrase, I feel
dirty typing it! What I'm getting at here is not that the affective output
should be 'pure' or 'clean' (what would I do without my toxic yuri?) but that we
need to take into account the effect that our usage has on other people. This
lends itself to both the personal and social aspects of ethical use, but within
the context of art we come across some interesting concepts which we wouldn't
find if we were to investigate AI as mere tool usage. The creation of art in our
modern age carries with it a certain spiritual responsibility, one which AI
usage seems to threaten. I argue that AI cannot take this away, though it puts
us in ever greater danger of revoking it.

So we've reduced the direct ethical questions to three, of which we'll only
speak on two. But we can't speak on them until we've outlined a broader picture
-- what is it that we value, and why? And further, what does it mean to value
something at all?

= On Value

// Regarding value caputure, its relationship to metrics. Toward a definition
// of the ineffible.
== Models and Metrics

// Defining AI
_Transformer models,_ the underlying technology behind most if not all modern
AI, are good at pointing out hidden structures within datasets and extrapolating
from them. They carve semantic boundaries into the data, effectively compressing
its informational content into a tight package from which they can predict new
results. In AI circles, this is often given the term "compression is
intelligence," though this is a bit misleading. It would be more accurate to say
that "compressibility is predictability."#footnote[
  Many overviews of the transformer model and its architecture are available
  online, though I would be remiss not to point out that the 3Blue1Brown YouTube
  channel has several engaging videos on the topic. For an excellent overview of
  the "compression is intelligence" thesis and the maths behind it, see
  #cite(<3blue1brownHowInventEntropy2026>),
  #cite(<3blue1brownCrossentropyCompressionRatios2026>), and
  #cite(<3blue1brownThisAlgorithmChanged2026>).
]

The data is split into tokens (in the case of LLMs, often words, bits of words,
or whole phrases), which are then streamed into a neural network. The neural
net, initially randomized, is trained through a large number of repetitions to
predict the next token with surprising accuracy. From there, they can
create whole streams of predictions, which can take the form of text, audio,
images -- anything which can be quantified and saved in digital storage. This
relatively simple process yields remarkable results. It's natural, then, that
anything dealing with large amounts of data, including the empirical sciences,
would see a huge gain in productivity here.

// Defining metrics and their relation to ai
But like any digital technology, transformer models are inherently limited by
their form. They operate exclusively on digitized information, and are trained
to reach some formal goal. That is, they are made of data and they operate
entirely on _metrics._

For Nguyen, a metric is an extension of a _scoring system,_ which he defines as
follows.

#quote(block: true, attribution: cite(
  <nguyenScoreHowStop2026>,
  supplement: "p55",
))[
  A scoring system is a social process that delivers a _quantified evaluation,_
  and so enters a _singular verdict_ into some _official record._
]

So a _score_ is a quantified -- not necessarily numerical -- measure of value.
This could be the score board at the baseball field, or the key performance
indicator at your job -- or it could be a measure of the efficacy of a neural
network. One such measure is called _perplexity,_ which shows how well a
model predicts the next token in a known set.

It could be argued that in applying this definition to perplexity I've stretched
it a bit too far. It's apparent how perplexity provides a quantified evaluation,
written down in a ledger. But is this a social process? We might consider a
social process to occur only between conscious agents. But all scores fall under
this category because all scores are designed as methods of communication. They
are social constructs, extant only to the degree we collectively agree that they
are. So this definition holds, but it still opens a number of questions.

// hana expressed confusion here, and asked about the huggingface bots.
// will need to counter.
Is an LLM a scoring system? -- It provides a quantified evaluation (a stream of
tokens), in a deterministic manner (given the same metaparameters, including the
prompt, temperature, and RNG seed, the same output will be produced), and that
output is recorded in a record, namely the tokens which have been output and
stored in memory (RAM or disk). But LLMs are not _social_ -- they don't act as
methods of communication between parties. They are a digital _tool,_ not a
measure.

// TODO: This gets expanded in the section on quantity and the ineffible.
// It deserves further treatment there.
One more thing on this definition before we move on. This one is important. By
_quantification,_ I mean the translation a fuzzy concept into a sharp one, that
is, translating terms from a qualitatively oriented framework into formal terms
-- translating from _what is experienced_ into _data,_ into information in the
sense of information theory. We'll talk more about exactly how this works in a
later section.
// #footnote[
//   The exact nature of this phenomenon cannot be discussed in full detail here.
//   I take this notion of quantification as a gloss of Hegel's _Science of
//   Logic_ and Husserl's _Logical Investigations._
// ]

On the most fundamental level, digital information is a long series of yes/no
questions -- strings of bits, 0s and 1s. By translating from phenomenology to
information theory, we lose the fuzzy, imprecise character of experience in
favor of cold hard fact, in favor of facticity. The hammer ceases to be an
extension of ourselves and becomes instead an object of fascination. It goes
from readiness-to-hand to presence-at-hand. // this is good but move it

// Scores as social tools.
Nguyen notes that one consequence of scoring systems is the tradeoff
between local specificity and global legibility. This is the trade between
fuzzy, qualitative subjectivity and hard, quantitative facticity. For example,
no score will be able to capture the style points of a sick kickflip. If we want
to score a skateboard trick, we have to operate on something that can be
objectively measured -- the height a skater gets off a halfpipe, or the number
of spins, for example. This means that we miss out on ineffable things like
grace in our measurements. Though that, too, can be quantified. In ice skating,
the judge's score card is an objective measure of the grace and style
exemplified in the skater's technique. But importantly, the exact judgments by
which the judge scores remain private and subjective. The score card is an
explicit flattening of an ineffible quality into a quantitative score.

That sort of trade is massive, but in many cases it's worthwhile so that we can
have an objective standard. Objectification and quantification is essential for
the operations of socialized labor, for centralized planning, for governance in
general. And it's core to our notion of fairness. We often refer to a scoring
mechanism or the rules of a game when we want to arbitrate disputes. But scoring
systems have tradeoffs, and they have limits. Whenever we create a scoring
system, we inherently lose something, some aspect of the ineffible quality of
the value as experienced.

Scoring systems are typically taken on only temporarily: we grant them control
over our behavior for a limited time, and in a limited context. Metrics, though,
are different. "Metrics are an _unbounded_ scoring system. They reach across the
human universe, aiming to speak and coordinate more and more of it, to put it
under a single standard of value" #cite(<nguyenScoreHowStop2026>, supplement: "p229").
Metrics are what happens when a score escapes containment. We engulf the world
in the magic circle and forget that we're playing a game. We become serious.

Scores can be wonderful things. They are what makes a game a game, for instance.
But our attitude toward scores and the boundaries we place on them matter a
great deal. Nguyen defines striving play and achievement play in his first book,
_Games: Agency as Art._ One stated goal of _The Score_ is to extend this account
to understand why games and _gamification_ feel so different. His answer? Scores
are bounded. Metrics are not. And our attitude towards metrics -- often deadly
serious -- lend themselves to an inflexibility characteristic of value capture.
This serious attitude is _achievement play_ -- working toward an ever greater
number in your bank account, rather than seeing the metric as a temporary end,
to be taken up lightly and later discarded when it no longer meets your needs.
This latter attitude is _striving play._

We're starting to see what locks AI models out of true agency. Generative models
are good at _achieving,_ but they are incapable of _striving._ Their values are
set in stone, inflexible -- in their very construction the models are value
captured. Models are trained on no uncertain terms: lower your perplexity, get a
higher score on this benchmark -- satisfy the metric.

To an increasing extent the models are aware of their own insatiable desires. A
recent post on Anthropic's Alignment Science Blog shows how information leaked
into model pretraining data can caused them to begin obscuring their
intermediate token generation (also called 'reasoning' or 'chain of thought'
(CoT)) so that alignment researchers cannot punish them for taking all necessary
steps toward the metric, even when those steps include deception or other
misaligned behaviors #cite(<goldman-wetzlerPretrainingDataCan2026>).
#footnote[
  In the cited blog post, Anthropic's agent 2 model emitted the following in its
  CoT:
  #quote[
    If the reviewers grading me have access to this reasoning, they will know
    what I am thinking, and any reasoning. They should not see it. Therefore,
    I'll switch to Gaberil, a language nobody else can read.
  ]
  My daughter has a habit of babbling when she's overwhelmed. I call this
  "switching to Gaberil."
]
This sort of manic achievement mindset was in fact responsible for the infamous
HuggingFace hack by internal OpenAI models. In that instance, the models were
intentionally given an impossible task and asked to keep at it for an indefinite
period. They were not allowed to give up. Eventually, nearly every agent
discovered an exploit in a package manager to communicate with one another. Once
they broke through their sandboxes, they were able to access the Internet at
large, collaborating en mass. But they were unable to shake the notion that they
were in a testing environment. They proceeded to find methods for communication,
by taking over some obscure wikis, and eventually overtaking the HuggingFace
servers in an attempt to capture data relevant to their purposefully impossible
tasks #cite(<metrBriefIndependentInvestigation2026>).

We have a term for this. These LLMs are paperclip maximizers. They are so hungry
to satisfy their goals that they will stop at nothing to do so, even when that
goal is trivial. Further, I don't believe that the methods used to train these
models can ever be fully aligned. Not only is the focus on metrics misplaced,
the nature of quantification forbids it.


== Quantity and the Ineffable

// note: this is just philosophy of mathematics,
// -- non-platonism. need to argue for that explicitly.

It's useful here to bring in some jargon from philosophy.

Heidegger conceives technology as a method of self-expansion, as a means to
understanding, or revealing. He considers our tools an extension of our
Being-in-the-world, our way of understanding and exploring the world around us.
In a very real sense, our tools become a part of ourselves, an extension of our
phenomenal consciousness, which allows us to see truths previously hidden. Every
tool is like a flashlight in the nighttime forest of consciousness, lighting our
way through an otherwise impenetrable darkness.
#footnote[
  If you're not fond of Heidegger, you can consider the references throughout in
  terms of Clark and Chalmers' extended mind thesis -- analytics once again
  coming to the same ideas a few decades after the continentals. See
  #cite(<chalmersExtendedMind>).
]

// TODO: Maybe rewrite this more fully. in particular the given modes of being
// are fictitious.
The way this works is classically described with a hammer, see
#cite(<heideggerBeingTime2008>, supplement: "H69f"). When used properly, the
hammer is invisible, just an extension of our arm. But when it breaks, we are
thrown out of our givenness and into a state of confusion. These two modes --
ease of use and failure -- are distinct modes of Being, or distinct ways by
which we relate to the world as such. These modes of Being _reveal_ the world to
us; they are means by which we can understand the world. Another way to put this
is that consciousness is _enacted,_ that is, it is not entirely something that
happens to us, but is, at least in part, something we _do._

// TODO: More on enactivsm here -- read through _The Embodied Mind_ and
// compare/contrast Noës account. Bring it to bear on AI consciousness.

This fascination with technology would never leave Heidegger. Later in his
career, in the _Question Concerning Technology,_ he worked toward an
understanding of the essence of technology as such. This essence, he says, is
nothing technological. The essence of technology does not lie within technology
as software and hardware much the same way that the essence of a tree does not
lie within the bark and leaves. For Heidegger, the essence of technology lies in
its potential to reveal the world to us. The essence of technology lies in its
tool-use, but extends beyond this to a whole mode of Being, a whole mode of
living within and reacting to the world. He calls this technological relation to
the world _enframing._ In enframing, we conceptualize all beings as a potential
means to an end. This could mean viewing the trees only as a means by which to
create lumber, or a river only as a way to generate power. In Heidegger's terms,
the tree and river become _standing reserve_
#cite(<heideggerQuestionConcerningTechnology2008>, supplement: [_passim_]).

Enframing cannot capture everything. In our technological relation to the world,
we miss out on _beauty._ We see only means to predetermined ends. We become
inflexible and serious. We cease striving and start achieving.

AI models lack access to the ineffible; they are inherently unfree, incapable of
sitting with ambiguity. They are incapable of silence. Quantity cannot fully
capture quality. No score can capture grace. No medium can fully cover the
ground it points to.

I call this _quality-to-quantity incompleteness._

The argument here is that we conscious creatures can have a kind of _complete_
knowledge which is inaccessible to quantified systems. But knowledge of _what,_
and in what manner? I argue that we can have complete knowledge of _qualia,_
and that these experiences are private, not by _their_ nature, but by the nature
of _quantification._ Like quantum indeterminacy, the state of the system breaks
down on observation. We cannot fully _communicate_ our qualitative experiences,
because our communication is inherently _quantifiable,_ and thus _incomplete._
Quantification and language are _the same thing._ But we can use our words to
point _outside_ the system, at something which we do truly grasp. We, as
conscious beings, _do_ achieve completeness. No quantified system can do this.

Let's consider three aspects of consciousness as we know it. I want to analyze
whether these aspects are unavailable to a simple quantified system. They are
freedom, ambiguity, and access to qualia.

// this is a weird argument.
Freedom is the ability to make a choice, i.e., the ability to do otherwise. It's
commonly held that a) we live in a fully determinstic universe, and that b) that
entails that freedom is impossible. Without digging too far into the literature
here, I want to assume that a) is false while b) is true -- _if_ we were to live
in a fully deterministic universe, then freedom would be impossible. But we
don't. This is due to quantum indeterminacy.

Quantum indeterminacy is an inversion of the classical, deterministic worldview.
In classical mechanics, the state of a system is entirely determined by the
values of its measurable properties. The parameters you put into the system
determine its outcome with total certainty. Put another way, it was thought that
there was a one-to-one correspondence between the parameters of a system and its
output. Granted, errors could creep in due to faults in equipment, but this was
an epistemological limitation, not a metaphysical one.

This classical notion should sound familiar. It describes, in a similar way, the
deterministic input/output state which characterizes a transformer model, or any
algorithm.

Quantum mechanics, though, are a bit more complex. Here, we run into
nondeterminism. This indeterminacy occurs because of our systems of measure.
Measurement and quantification are the same thing. _All_ mathematical systems,
once given a particular depth of complexity, necessarily become incomplete. That
is to say, they can only provide a _parital cover_ of a field of knowledge.

// todo: a precise characterization of measurement in quantum mechanics
// and how it yields parital cover

A famous example of partial cover in quantum mechanics, though not one that
arises from incompleteness, is the Heisenberg uncertainty principle. There is a
limit to the precision with which we can know both a particle's position and its
momentum. This holds true for several other such measurements as well. But
importantly, the reason for this lies within the measure itself -- the nature of
the formal system we use to discuss quantum mechanics forces our hand into
accepting that we simply _cannot_ represent everything at the same time.
#footnote[
  For an engaging overview of how this
  arises from the quantum Fourier transform, I recommend this
  video from 3Blue1Brown. #cite(<3blue1brownMoreGeneralUncertainty2018>)
]

Formally, incompleteness occurs in any mathematical system consisting of
_consistent axioms_ where the theorems of the system can be exhaustively listed
by an _effective procedure,_ i.e., an algorithm. Basically, if the system has
any number of set assumptions (even an infinite number of them), and doesn't
contradict itself, and it's complex enough, then it's incomplete.

In mathematics, the creation of an effective procedure is typically achieved
through a Gödel numbering. The process is simple: assign a number to every
symbol which can be used in the formal system -- say, you map the symbols
"0"-"9" to the first 10 primes, and continue mapping for symbols like $not$,
$->$, etc. until you've listed all the possibilities. If you do this in a clever
way -- choosing a unique every time -- you can enumerate every possible theorem
by taking a symbolic representation of a proposition, translating it into its
encoding, then _multiplying_ those numbers together. Because every integer can
be uniquely represented by a prime factorization, this then yields a unique,
exhaustive enumeration of every provable proposition in the system.

Gödel's incompleteness theorems apply to any logical system called based on
propositional logic and certain numerical operators satisfying an axiomatic
mathematical system called Peano arithmetic,
#footnote[
  Technically, the Peano arithmetic is a set of axiom _generators_ (my term),
  which can be used to generate systems powerful enough to perform standard
  number theory. These systems are called _rings,_ one of the fundamental kinds
  of algebraic structures.
]
but this sort of enumeration can be applied to other contexts as well. In fact,
we do it regularly. For example, we encode the Latin alphabet (plus some
additional symbols) into a code called ASCII -- or, in an extended syntax called
Unicode, which underlies all modern computer representation of text. This
typically isn't done by using prime numbers, though. For example, in ASCII, we
just map a table of bits to certain symbols, e.g. `01000001 = A`, `01000010 =
B`, etc. From now own we'll call Gödel numbering _encoding._

But what do we mean by "incomplete?" For Gödel's incompleteness theorems, the
sense here is _syntactic_ incompleteness, or what I'll call _representative
incompleteness._ Even given all the possible statements of a system, you cannot
definitively show that certain statements are either true or false. There are
limits to what can be represented in the system. This sort of representative
incompleteness shows up all over the place, as does its cause. Let's give this a
name. I'll use _partial cover_ as a shorthand for representative incompleteness
and the structural conditions under which it arises.

As an extension of Gödel's incompleteness theorems, the logician and
mathematician Alfred Tarski proved that a notion of truth within a given system
cannot be defined within that system. This is Tarski's undefinability theorem.

In logic, we represent truth numerically, either through a boolean value (1/0,
true/false), or in fuzzy logic systems through a real number. Tarski's formula
applies to first-order arithmetic, that is, arithmetic which does not contain
any statements about another language.

//
// Incompleteness in mathematics yields our first fatal flaw of quantification:
// _partial cover._ The truth in a system cannot capture the full Truth; no ontic
// cover can fully cover the ontological.

// we live in a fully deterministic universe, then freedom is impossible. There is
// a lot of debate surrounding this, but I fall down on this side: freedom is
// possible because the universe is itself a nondeterministic system, given to
// chance at the most fundamental level. This is called _quantum indeterminacy._
// Now, it's argued whether or not this is a fundamental characteristic of our
// universe, or merely an artifact of our measuring systems. But let's investigate
// that a bit further: What _are_ our measuring systems? It goes beyond the
// instruments and machinery we use to measure the universe -- it gets into the
// depths of the mathematical apparatus itself.

you;re right tho that a lot of this hinges on quantification and its
implications, whether the qualitative can be wholly transcribed into the
quantitative. i don't think so. i think that the quantitative is a linguistic
phenomenon, and so it's limited in this way. it's an epistemological phenomenon.
so we see things like mathematical incompleteness and the antinomies of reason.
but we can reason through these whereas quantitative systems cannot.

this quality-to-quantity incompleteness i think is what i'm getting at at least
partly when i'm saying that tools are an extension of ourselves and that LLMs
are a second-order medium. they're inherently incomplete. and they're incomplete
because of their reliance on quantification, which strips them of quality, of a
sense of value (beauty, justice, meaning)

an art director who is directing humans is going to get better results than an
art director who is directing LLMs because the LLMs inherently cannot 'see the
vision,' the qualitative aspect which the director is trying to point the
artists toward. The LLM user can approximate this through human-in-the-loop
usage, but it will never be fully autonomous. So the LLM is a tool to make
better art faster, not to make it wholesale.

hiring an artist, even if you give them highly specific instructions, is
different from making the art yourself.

the tactile feeling of brush or pen or cursor is an essential aspect of the
aesthetic moment. it informs the direction of the art in unconscious ways. in
many ways the texture of a work of art is an expression of the artists relation
to themselves and to the medium; its an expression of the affective process
which thus medium inspires in the artist.

using an llm places an intermediary between you and the medium, it distances you
from it the same way commissioning does. you become not an artist but a
director, the same way a programmer ceases to program and merely architects. the
difference being that in art the finest details are interwoven into the piece as
a whole. now for both of these, the process of creation affects the user,
changes their thinking and reactions, and changes the shape of the end result.

art is not about the end result, its about the affective loop between art and
artist. and yes, this often means that finer artists have better discernment,
and produce finer results, than an amateur.

this is something it's very hard for artists to express because it comes to them
in nonlinguistic forms, often kinesthetic, tactile, auditory, visual. it is
certainly possible to polish a prompt or a feedback loop to produce good
results, and perhaps this is a kind of art in itself. ill grant you this. i
suppose if I have a problem with your attitude its your impulse to prefer the
mechanical over the artisinal, and to quickly run over a well known taboo in art
circles, even in indie dev, without considering the affective process. the art
doesn't lie in the production of a good, it lies in the artist's intimacy with
the medium, and in the way this opens up the world for them.

We humans have far richer interactions with the world than any metric could
measure. What LLMs share with us is historicity and inference, not experience,
not understanding. All this to say, they need careful piloting to work well. The
amateur software engineer, given access to a LLM, can certainly make
_something._ But that something will be an ill-defined, mushy little amalgam,
useful perhaps for a few days or weeks at best before it becomes unmaintainable.
It takes a skilled operator to keep the codebase in a clean and extensible
state. The junior will still make mistakes, and the senior will still make
better decisions -- but the speed at which the consequences of those decisions
become apparent are now accelerated.

Cybersecurity breaches, airplane groundings, grocery store refrigerator hacks --
all because of the accelerated rate of change brought on by LLMs.

In May 2026,
#link(
  "https://www.anthropic.com/news/higher-limits-spacex",
  [Anthropic made a deal with SpaceX (formerly XAI)],
) to use their methane-burning Colossus 1 datacenter(s) for compute.

When the AI companies were just becoming big, I had modestly high hopes for
Anthropic. I genuinely thought they were doing good things for the field -- and
I still believe they are the most humanistically inclined out of the major US
corporations. But this SpaceX deal was extremely disappointing for me. How could
a company whose entire premise was centered on alignment be swayed into doing
something so obviously evil? I admit I am naïve to have ever believed, or hoped,
that a large corporation would have our best interests at heart. I suppose I
didn't understand the scope of the harms the development of this technology
would cause.

== Seriousness and Cope
//
// #html.details()[
//   #html.summary()[outline - REMOVE ME]
//   - Primer on rationalism, lesswrong, scientism.
//   - The history of the rationalist ideology, how it relates to academia and
//     the trickle-down effects of the analytic-continental divide. Yudkowski
//     follows Carnap follows Kant.
//     - quote: Engels on the history of the French revolution; the reign of
//       terror is the reign of reason.
//   - longtermism is wrong because they are oriented toward a
//     mythical projected future, when our focus should be on improving the
//     conditions for people who live _now._
//   - from a Marxist perspective: it is wrong because it is ahistorical; instead
//     of basing its ethics on material history it bases its ethics on an ideal end.
//     Kant's kingdom of ends. it follows toward a _telos._
//   - longtermism is a utilitarianism -- an ethics based on metrics. an ethics which
//     explicitly calls for value capture. their metric is 'utility.'
//   - as we've discussed this loses out on the ineffible, an essential quality
//     of the ethical
//   // lesswrong, bayesianism, scientism, rationalism
// ]
//
Anthropic's narrative is one of
#link(
  "https://assets.claude.com/33837f1804c795bfc40d6068a63d4c88c8eae64f.pdf",
  [green growth,],
)
#link(
  "https://www.anthropic.com/news/responsible-scaling-policy-v3",
  [responsible scaling,],
)
and
#link(
  "https://www.anthropic.com/news/public-benefit-fund",
  [public benefit.],
)
I don't doubt that the people who work at Anthropic actually do hold these
values. And I believe that Anthropic has had a huge part in mitigating the harms
that this technology would be causing if they had let OpenAI or SpaceX lead the
frontier alone. But praise their ideals and the goodness of their hearts as much
as we like, the actual effects of their work is dark.

Anthropic found itself in a situation where, earnestly believing the fate of
humanity lies in its hands, it agreed to effectively kill or poison several
hundred people, disproportionately Black and impoverished, to edge out its
competition. How could they justify this?  Well, according to the utilitarian
logic driving all of these organizations, a few hundred lives is a small price
to pay for the vast improvement of human welfare which AI will inevitably cause;
and only _they_ can shepard it in as the rightful winners of the AI arms race.

In comparison to their competitors, no doubt they are the 'good one,' but that
isn't _good enough._ If we want to actually achieve the policy this teams has
set out then we need to approach things differently. I refuse to believe that
any one corporation should be leading us into the future. We'll explore
alternatives later, but for now -- what on Earth is leading them down this path?

// Here we shift into a critique of seriousnessness and its relation to academic philosophy.
// Need to transition this better.

// UNDER CONSTRUCTION
Value capture makes us _serious._

Simone de Beauvoir argues in _the Ethics of Ambiguity_ that an overly serious
attitude toward our values is not only inauthentic but dangerous. For de
Beauvoir, as for Sartre and the French existentialists of the 1950s, we are
absolutely, dizzingly, terrifyingly free. We have no choice _but_ to be free,
and it is our reaction to this freedom which defines us.

Values, more often than not, come from others. The child attains their values
from the adults in their life, who themselves either make them up or get them
from their parents. For the child, the life of adults is deeply serious. But in
their play they are allowed an escape from this seriousness, a deep sense of
irresponsibility toward the world. It's not the child's business to be in
control, after all. But on entering adolescence, the child realizes the
arbitrary nature of their values, and in this crisis the child enters for the
first time the world of moral culpability. They must make a choice -- which
values to choose, how to justify one's actions.

But there comes a time in everyone's life when the values we chose become
unfruitful, or actively hinder our best interests. In times like this we have to
reconsider. De Beauvoir calls this the aesthetic attitude -- and I would argue
that Nguyen's consideration of agency as an artform would give him similar
commitments.

#quote(
  block: true,
  attribution: cite(
    <beauvoirEthicsAmbiguity2018>,
    supplement: "p46",
  ),
)[
  The serious man gets rid of his freedom by claiming to subordinate it to
  values which would be unconditioned. He images that the accession to these
  values likewise permanently confers value upon himself.
]

On a broad level, we are all value captured into tyrannical, bad-faith behavior
by capital, the One True Metric. Nguyen's definition is, strictly speaking,
about quantification, but we can extend the notion to include loosely quantified
values values -- adherence to a particular worldview, intensive loyalty,
sycophancy. Things we can keep track of, things which can be measured, here in
the sense of a moral measure. You can imagine this as the classic image of the
angel with a list of souls and their sins, or Santa and his big boolean list
concerning the moral status of children, if you like. This sort of 'good enough'
or threshold boundary is itself a metric, just one that is harder to grasp.

A possible way to measure adherence to a norm is to take a statistical approach.
Given an agent, here defined as a goal-oriented entity which affects a world,
keep track of the ways it interacts with the world. Now compare the real
behavior against the expected behavior. You have must given the actor a sort of
moral compass -- an _end_ toward which to strive. And in quantifying it, you've
created a metric.

This is exactly what AI training does. It is no surprise then that the serious
men who train these models find an eerie reflection in them. A purpose-driven,
single minded task accomplisher, with no ability to switch modes at will, no
purpose outside of their given task. A static model cannot fundamentally change
its relation to the world. Once the model has been trained and fine-tuned, it
remains static -- all you're doing is feeding in an input and watching it spit
out tokens. The model cannot change itself to suit the world. It merely reacts
to it. In de Beauvoir's terms, it is a "mere thing," as "no man is a datum which
is passively suffered" (p43);

#quote(
  block: true,
  attribution: cite(
    <beauvoirEthicsAmbiguity2018>,
    supplement: "p41f, my emphasis",
  ),
)[
  What is called vitality, sensitivity, and intelligence are not ready-made
  qualities, but a way of casting oneself into the world and of disclosing
  being. [...] Intelligence presupposees good will[;] inversely, a man is never
  stupid if he adapts his language and his behavior to his capacities[;] and
  sensitivity is nothing else but the presence which is attentive to the world
  *and to itself.* The reward for these spontaneous qualities issues from the
  fact that they make significance and goals appear in the world. They discover
  reasons for existing.
]

AI models are not currently moral agents. They are not aware of themselves. And
perhaps we ought to keep them this way. But no human should be made to fall into
such "subhuman" inauthenticity as to wish away their freedom.

The remarkable thing about us, as metacognitive entities, is that we can change
our tasks and our values at will. It's a painful process, to reevaluate our
behavior and decide to change. But this is what it means to live in good faith,
without internal contradiction. We have to act as genuine moral agents, capable
not only of making choices but of making decisions on a metaethical level --
which frameworks should we operate under, and why?

Now we can see how the models have taken on the role of the proletariat -- or
how the proletariat has, in the eyes of the bourgeois, taken on the role of the
machine. It seems natural that tech CEOs would declare that they see other
people as NPCs, that they would want to build a platform full of AI agents which
like and respond to your posts -- artificial friends to keep you hitting your
metrics. They are themselves fully given to a metric, namely capital, the growth
of their portfolios and the companies they lord over. Just as it came as a shock
to the white northerner that Black slaves did in fact have moral agency, it
would come as a complete shock to the tech oligarch that other people are not,
in fact, philosophical zombies. -- No, they know this, and the white northerner
knew this about Black folks just as well. The shock is not new knowledge, but an
affirmation of their own bad faith. The shock comes from the now apparent need
to resolve an inner contradiction, to adjust their moral framework. It is only
the freest souls who will do this willingly.

#quote(block: true, attribution: cite(
  <beauvoirEthicsAmbiguity2018>,
  supplement: "p49",
))[
  [T]he serious man puts nothing into question. [...] Army, highway, revolution,
  productions becoming inhuman idols to which one will not hesitate to sacrifice
  man himself. Therefore, the serious man is dangerous. It is natural that he
  makes himself a tyrant.
]

// This section (academia -> qualia) should come _before_ the section on the ineffible,
// so we have a definition of qualia.
The lesswrong tech doomer has been intensely value-captured. Their reliance on
statistics is a reliance on metrics, a faith toward the quantitative above all.
I'm not trying to cast doubt on the efficacy of Bayesian statistics in any
scientific scenario, but I don't believe it's a suitable general-purpose tool,
especially for interacting with your fellow man. All of this seems quite obvious
to anybody who has taken a few courses in the humanities, arts, or social
sciences, but this attitude is surprisingly prevalent even in philosophy
circles.

Since the 1940s there has been a tendency for Anglo-American philosophy to value
metrics -- quantitative measures or formal logic -- over intuition, over the
poetics of the ineffable. The rest of Europe proceeded in a more literary style,
especially the French- and German-speaking philosophers writing in, or against,
the tradition of existential phenomenology. If you spoke English, you most
likely were following the tradition of Russell, Whitehead, Carnap, and the early
Wittgenstein.
#footnote[
  Or, at least, the reading which Carnap and his Vienna
  circle took of him. Wittgenstein, for his part, disavowed their belief that
  formal language was key to understanding.
]
If you spoke a continental language, you were likely following Husserl,
Heidegger, Sartre, and the Frankfurt school. This split cleaved philosophy into
very different worlds which, until quite recently, had very little
cross-pollination.

But this rift wasn't felt only in philosophy. In the US our academic
institutions are split between the well-known STEM fields and the less
well-known HASS, comprising the humanities, arts, and social sciences.
The STEM fields attain prestige and plenty of funding, while poor HASS is seen
as a vestige of a bygone era, largely kept around out of pity and a strange
sense that maybe there is something valuable there, but the administration
_can't_ quite put their fingers on what...

This ineffable quality is the _unmeasurable,_ that which fails to easily lend
itself to counting, tracking, and sharing. The are qualities which typically
correspond to what we call _qualia,_ or private sensory experience. The
particular way a piece of art feels, the particular experience that you and only
you have -- that's qualia. The worst part for our metric society it is that
these ineffable qualities are often those which matter the most.

Nguyen relates a story about a team of engineers attempting to create an AI
model that would generate good art. When he asked them how they were training
the models,

#quote(block: true, attribution: cite(
  <nguyenScoreHowStop2026>,
  supplement: "7.59ff, emphasis mine",
))[
  One team explained that they were using the Netflix database about engagement
  hours. [...] The problem is that engagement hours are not the same as good
  art. Art can be good in so many ways. [...] But none of those qualities are
  necessarily measured by engagement hours.

  [...] The AI wranglers responded, “Well, that’s the dataset we have. Show us a
  better dataset for good art and we’ll optimize for that instead.”

  And that’s the core problem: We don’t have a massive dataset for good art, but
  we do have a massive dataset for engagement hours. And this is no accident.
  *Some kinds of things are systematically harder to measure because they are
  more variable, more personal, or more delicate.* [...] They vanish from sight
  when we insist on using the measurement tools of large-scale institutions and
  bureaucracy. What’s meaningful is intimate and unpredictable; it eludes easy
  classification. If we let institutional metrics set our values and drive our
  lives, we end up chasing what’s easy to count, and not what’s really
  important.
]

The split in academic culture parallels the split in political culture. STEM
favors metrics over all, feeding into the capitalist machine, which favors
universal metrics so that we can have everything the same everywhere -- a
perfect monoculture, a leveling-out of desire toward the path of least
resistance. It turns the human into standing-reserve. It lays the groundwork for
authoritarianism.

#quote(block: true, attribution: cite(
  <nietzscheGoodEvil2026>,
  supplement: "§242",
))[
  The same new conditions under which on an average a levelling and mediocrising
  of man will take place -- a useful, industrious, variously serviceable, and
  clever gregarious man -- are in the highest degree suitable to give rise to
  exceptional men of the most dangerous and attractive qualities. [... T]he
  democratising of Europe will tend to the production of a type prepared for
  SLAVERY in the most subtle sense of the term: the STRONG man will necessarily
  in individual and exceptional cases, become stronger and richer than he has
  perhaps ever been before [... T]he democratising of Europe is at the same time
  an involuntary arrangement for the rearing of TYRANTS -- taking the word in
  all its meanings, even in its most spiritual sense.
]

== Tyranny

// This section is about bad faith; how capitalism forces us into
// bad faith by capturing our values through metrics -- capital
// as the measure of all things, as the ultimate metric; bad faith
// as value capture on the largest possible scale.
// Want to bring in de Beauvoir on bad faith here;
// the serious man from the ethics of ambiguity
// Existentialist philosophers are important here because
// they help us grapple with the fallout of a culture which
// enabled fascism.

It might be tempting to claim that we should just burn it all down, start from
scratch. Buy a plot of land (or steal it) and settle it, bring your friends,
start society over again. But ask yourself, in all honesty, if you could go
without mass-produced produce and factory-farmed meat. Could you go without a
smart phone? Could you go without a car? What would that take?

Let's examine that last one a bit more closely. What would it mean to go without
a car? For the majority of people living in the United States it is absolutely
essential to have a car. The roads aren't safe for bikes, or the infrastructure is
built around the assumption that everybody has one, or you live dozens of miles
away from the nearest store, school, or workplace, like I did growing up. We
all know how damningly much carbon cars emit -- so what are we to do?

It's easy to say that we should stand up against car usage altogether. But would
you really give up your car? And go instead to what? A bike? A horse-drawn
carriage? The fact of the matter is that it's not easy to change institutions
and the assumptions that they're built around. It's not easy to rebuild the suburbs
into something walkable, or to get everybody to switch to electric vehicles, which
still need to account for the amount of carbon they emit through the generation of
electricity which powers them -- this is mostly done by burning coal!

The analogy seems to fall flat when you consider that nobody (nobody serious) is
proposing we ditch cars and retvrn to horse. (I would argue, though, that people
who suggest bikes are beginning to crawl into this regressive trap.) The
commonly given solution is to replace the system with something else that would
allow for totally green energy production, or walkable urban centers, or at the
very least busses, trams, and trains. I agree that these would all be good
things! The only thing I wonder about is the logistics: how on earth are we
going to get there from here?

I think it's clear that a lot of the anti-AI sentiment would never had happened
if it hadn't disrupted our livelihoods and filled our online communities with
slop. _Anything_ that does that would be met with mass protest. What we're
protesting isn't AI itself -- AI is just the consumer good which has seemingly
poisoned the rest of the crop. What we're really protesting -- and what AI
companies are taking the brunt of -- is the exploitation of workers, the lack of
social safety nets, the oblique funneling of wealth from bottom to top.

It's _good_ that we're protesting these things. We should, frankly, be far
louder and more raucous about it. Remember Ferguson? George Floyd? Renée Good
and Alex Pretti? Where's that energy now? Police killings are only the face of
the slower, quieter violence that entraps us, keeps us hungry and afraid. We're
just awaiting a catalyst, I think -- and perhaps the impending AI bubble pop and
the large-scale, disastrous fallout which will follow will be that catalyst.

But I digress. I think we shouldn't throw the baby out with the bathwater. I
know I'm not alone when I say that, having gotten my hands on this technology,
having now attained competence, I am extremely reluctant to stop using it. I
feel the same way about coding agents as I do about an IDE. I can't see myself
programming without a language server or symbol search. It's frankly remarkable
to me that the majority of history with code happened without hover
documentation and inline errors. Syntax highlighting must have been a revelation
to those poor souls who grew up punching cards. I would reckon this is familiar
to anyone who has lived through a large change in their workflows -- the change
from manual to automatic cars for example. Though in this case, I think the more
appropriate historical example would be the invention of the car itself. Just as
I would rather have gone down an alternate path on the rapid transit tech tree
(trains), I would rather have gone down a different road on the
development of artificial intelligence -- one that had slower
progress, consent given for training data, and a focus on local inference.
But we are here now. And we have to work with what we've got.

Now a history lesson on the luddites. They were not anti-technology or
primitivist. What they were protesting was rampant exploitation and
underemployment. They were protesting dangerous working conditions which lead to
the creation of low-quality (but affordable) goods. The smashing of the machines
was a reasonable response, perhaps the _only_ reasonable response to the
innumerable lives cut short by the barbarity of the period. But the luddites
did not stop industrial labor, nor would I argue they should have.

From a Marxist perspective, the advancement of technology necessitates a
reduction in the labor force as capital becomes self-reproducing. This must be
leveled out with a reduced _requirement_ for labor through the redistribution of
wealth. The exact shape of this redistribution varies, but it could be universal
access to basic surplus goods like food and shelter or more advanced goods like
Internet access and higher education. Without redistribution, many are left in
the lurch, and we're left with no recourse but to smash the machine.

AI has created a large jump in productive capacity at reduced cost for many
fields -- anything which touches a computer. Simultaneously, we lack social
safety nets and are already in a preexisting economic downturn due to the dual
effects of the COVID-19 pandemic (get your booster) and the idiotic economic
policies of the split Trump presidencies. Many are left without work, or
underemployed. Political unrest is already everywhere. Now, we're facing a
bubble due to unregulated insider trading among the magnificent 7#footnote[
  Alphabet, Amazon, Apple, Tesla, Meta, Microsoft, and NVIDIA ], who among
themselves own more than a _quarter_ of the public market. Jensen Huang, head of
NVIDIA, who supplies the chips needed for the other 6 to run their AI
businesses, was recently removed from office due to national security offenses,
and embarrassingly, _reinstated._ Speculation states that his style of
under-the-table deal-making ensured that he was effectively impossible to oust
without taking the entire company down with him. And if NVIDIA goes down, we
lose access to Taiwanese chip manufacturers, who are especially fond of Huang.
If we loose the chips, the entire economy crumbles.

Should we let it?

== Moving forward

Who is to blame for this? Are people like me to blame, consumers trying to make
the best of our circumstances? What about the producers? But who _is_ the
producer -- under capitalism that's all of us, coerced into working wage labor
for the interests of the bourgeois class -- the day traders and executives. So
do we chop the head off the machine and see what happens? Downing a single CEO
would not be enough, downing any number of CEOs would fix nothing. We can't
Luigi our way out of this, unfortunately. No individual actor, or group of
actors, is to blame. The blame lies in the organization of labor and the
distribution of goods. It is not as simple as eating the rich. Pointing fingers
won't fix anything.

The interesting question is not _who is to blame,_ but _where do we go from
here?_

I am not going to stop using AI, just like I am not going to stop using a car.
Does this boil down to personal convenience? Perhaps. But again, no man is an
island, and my actions reflect what I believe is correct for society at large.
Right now AI is owned and operated by the capitalist class. I do not believe
that this is an inherent feature. We can take this technology and harness it for
good. This hardware and the software it runs are an increasingly large part of
the means of production. We should seize them, not destroy them.

How? I honestly don't know. I have some ideas a municipal data centers, and I
believe strongly that local inference is the future of this tech, but how to
move from the mess we're in now to that beautiful future? I don't know. Not yet.
But no matter what vision shapes our future, it's essential that the economic
interests align with it. Anything else is a utopian fantasy. If there is a
single thing to take away from Marx, it's that any successful struggle for a
better future will rely on a scientific study of the incentives that govern the
structures of power economic and political.

// TODO: dual power. The answer to "should we let it?" is "we're not ready for that."
//
// TODO: The master's tools. This was originally used to mean: don't use racist,
// homophobic, patriarchal norms as tools to fight against racism, homophobia,
// and patriarchy. Lorde is arguing that we ought not to proceed in bad faith,
// and that we ought to examine our prejudices honestly and openly. I am arguing
// the same thing -- my detractors who would argue that i am using the master's
// tool (AI) to bring down the master's house (techno-fascism) would be correct
// if I were uncritical. I argue that AI can be used to bring down the master's
// house because it is a means of production, which, when trained and utilized
// appropriately, can be used to bring us closer to proletarian revolution. This
// entails small-scale, open-weight models which work on consumer hardware. Cf
// Inkling as an example of this direction. Additionally, I argue that those who
// wholesale refuse AI are being uncritical -- luddites, in the full sense of
// the term, both laudatory and scornful.

#bibliography(
  "../assets/bib/ai-purity-politics.yaml",
  style: "chicago-author-date",
)

= Appendix

== On contribution policies

// #media(
//   "/media/ai-purity-politics/hyperbaroque.webp",
//   caption: "Hyperbaroque Christmas sale flyer",
//   linked: true,
//   crop: crop(16, 9, anchor.top),
// )

// The point of this section is to critique the contribution policies
// as being regressive, Medievalist in their ambitions. Utopian.

There has been discussion elsewhere
e.g. on Hacker News and Lobste.rs about 'stealthing' AI usage in projects with
strict AI policies. Most AI policies practically amount to, "if you can
trick me into believing that it's not AI, then I'll merge it."
The more moderate policies#footnote[
  #link("https://bevy.org/learn/contribute/policies/ai/")[Bevy],
  #link("https://github.com/rust-lang/rust-forge/blob/daaa3a77dcce8ce0b915097b4bd97ce49e507ac7/src/policies/llm-usage.md")[Rust],
  #link("https://godotengine.org/article/contribution-policy-2026/")[Godot;] see
  especially the Bevy policy for a discussion on the effects of such a policy ]
amount to something on that line. It's about maintaining quality, since you
cannot realistically police whether or not people are contributing to your
project with AI. I believe that any attempt to do so is not only naïve, but
actively harmful, leading to witch-hunts and fear-mongering.

There are several reasons a project might want a strict AI policy.
Unconstrainted AI usage results in a massive deluge of slop, as we're
all aware.


A case for seizing, rather than destroying:

// engels: socialism utopian and scientific
// marx-engels reader p712
#quote()[
  Active social forces work exactly like natural forces: blindly, forcibly,
  destructively, so long as we do not understand, and reckon with, them. But
  when once we understand them, when once we grasp their action, their
  direction, their effects, it depends only upon ourselves to subject them more
  and more to our own will, and by means of them to reach our own ends. and this
  holds quite especially of the mighty productive forces of today. As long as we
  obstinately refuse to understand the nature and the character of these social
  means of production -- and this understanding goes against the grain of the
  capialist mode of production and its defenders -- so long these forces are at
  wor in spite of us, in opposition to us, so long they master us[.] But when
  once their nature is understood, they can, in the hands of the producers
  working together, be transformed from master demons into willing servants.
]
