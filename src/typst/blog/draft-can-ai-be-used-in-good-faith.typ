#import "_template.typ": *
#show: post.with(
  title: "Can AI Be Used in Good Faith?",
  tags: (),
  draft: true,
  date: datetime(year: 2026, month: 11, day: 30), // TODO: UPDATE ME
)


#html.details()[
  #html.summary[outline]

  three passes, three checkboxes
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

  0. [x][ ][ ] Introduction
  1. [x][x][ ] using AI in bad faith
    - the rejected contribution
    - my plea and the response
    - why does this policy exist? - Big Walk and the IGF jurors
    - conclusion: I was acting in bad faith. how can i rectify this? are they correct to totally abstian from AI usage?
  2. [x][x][ ] well, how did i get here?
    - brief autobiography: how did i begin acting in bad faith? what incentives lead me there? I am not the only one.
    - definition of value capture. application to the analysis of my own life.
  3. [ ][ ][ ] Incentives, algorithms, metrics
    - LLM primer
    - Scores and metrics
    - LLMs are inhrently metric-bound and thus cannot take over human life in general. they lack the ineffible.
    - Explication of the horrors of the datacenter ideology.
      - allo-exploitation and burnout, cf BCH _Beyond Disciplinary Society;_ he
        characterizes contemporary society as achievement-society
    - Rationialism, how it relates to academia and the trickle-down effects of
      the analytic-continental divide
  4. [ ][ ][ ] Tyranny
    - On regressive ideologies - what would it mean to give up cars?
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
      - on seriousness and its discontents: the serious man is dangerous because he is inflexible. the left must not become inflexible. careerism and rationalism as serious worldviews.
  5. [ ][ ][ ] Moving forward
    - Defining dual power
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
  6. [ ][ ][ ] Conclusion (TODO)
    - I have written a personal AI policy which I believe will help me maintain
      good faith. I will continue to use AI to contribute to code, and will be
      switching to a different dialogue management tool.
    - The IGF jurors and the dialogue tool's owners are not at all in the wrong.
      They are doing what it takes for them to act in good faith. I will do the
      same.
]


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
  [ released a joint statement ]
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
  [Acerola on DLSS5 for a more considered analysis.]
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

#quote(block: true, attribution: cite(<nguyenScoreHowStop2026>, supplement: "p11"))[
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

== Incentives, algorithms, and metrics

I do believe that AI is being pushed on us in many awful ways. But I want to
argue that the evils levied on us by this technology is not an inherent quality
of the technology. We shouldn't hate the clanker, which after all is only
following instructions, nor should we hate everybody who uses them, though I
will happily admit that slopmongers should go to hell. What we should hate is
the structure which coerces us into using AI, and which incentivizes our
employers to weed us out in pursuit of profit. To show this, we'll need to take
a (quick, and shallow) look at how AI works and why its being used as it is. The
discussion will focus on LLMs -- a particular class of AI, which happens to be
the most powerful one, and the one with which most people are familiar -- but
we'll briefly talk about other kinds of model as well.

It should be clear by now that LLMs can be extremely efficacious tools.
Currently, they're best used for the quantitative sciences and content
aggregation. On the other end, we have the audio and visual generators -- the
quality of their output is dubious to any trained eye, but no doubt it's been
improving since Deep Dream. Given an excellent dataset, I'm sure we could get
decent results (no better than middling without human intervention). However,
I'm not convinced that they'll ever be able to solve any problems in the
humanities (supposing an 'unsolved problem' could even exist within the its
framework). I could be wrong -- I didn't think they'd solve the Reimann
hypothesis
#footnote[
  I think we're getting toward the end of the big AI maths boom. We've given it
  all the data and all the unsolved problems. What remains is to find _new_
  problems. AI as it is now is essentially incurious; as long as it cannot
  extend itself beyond its embeddings, and so it will never come up with
  anything fundamentally new.
]
-- but I have good reason for believing this.

_Transformer models,_ the underlying technology behind most if not all AI, are
good at pointing out hidden structures within datasets (semantic boundaries) and
extrapolating from them. They are trained on streams of information split into
tokens (in the case of LLMs, often words, or bits of words, or phrases). Given a
large dataset, the neural net is trained through large numbers of repetition to
take in a stream of tokens and predict the next one. From there, they can create
whole streams of predictions, which can take the form of text, audio, images --
anything which can be quantified and saved in digital storage.

Technologically, transformer models are incredibly impressive. But like any
digital technology, they are inherently limited by their form. They operate
exclusively on digitized information, and are trained to reach some formal goal.
That is, they operate entirely on _metrics._

Nguyen defines a metric as an extension of a _score,_ which he defines as
follows:

#quote(block: true, attribution: cite(
  <nguyenScoreHowStop2026>,
  supplement: "p55",
))[
  A scoring system is a social process that delivers a _quantified evaluation,_
  and so enters a _singular verdict_ into some _official record._
]

So a _score_ is a quantified (not necessarily numerical) measure of value. This
can take the form of digitized rules, it could be the score board at the
baseball field, it could be the key performance indicator at your job.

Technically speaking, quantification means translating a fuzzy concept into a
sharp one, that is, translating terms from phenomenology into information theory
-- translating from _what is experienced_ into _data,_ into information in its
technical sense. On the most fundamental level, digital information is a long
series of yes/no questions -- strings of bits, 0s and 1s. By translating from
phenomenology to information theory, we loose the fuzzy, imprecise character of
experience in favor of cold hard fact, in favor of what Sartre and de Beauvoir
would call facticity.

// husserl on logic would be so good here but it's not the right audience

In making scoring systems we trade local specificity for global legibility. For
example, no score will be able to capture the style points of a sick kickflip.
If we want to score a skateboard trick, we have to operate on something that can
be objectively measured -- the height a skater gets off a halfpipe, or the
number of spins, for example. This means that we miss out on ineffable things
like grace in our measurements. That, too, can be quantified, as exemplified by
the ice skating judge's score card; but importantly, the exact judgments by
which the judge scores remain private and subjective. The score card is an
explicit flattening of an ineffible quality into a quantitative score.

That sort of trade is massive, but in many cases it's worthwhile so that we can
have an objective standard. This objectification and quantification is essential
for the operations of socialized labor, for centralized planning, for governance
in general. And it's core to our notion of fairness. We often refer to a scoring
mechanism or the rules of a game when we want to arbitrate disputes. But scoring
systems have tradeoffs, and they have limits. Whenever we create a scoring
system, we inherently lose something, some aspect of the ineffible quality of
the value as experienced.

Scoring systems are typically taken on only temporarily: we grant them control
over our behavior for a limited time, and in a limited context. Metrics, though,
are different. "Metrics are an _unbounded_ scoring system. They reach across the
human universe, aiming to speak and coordinate more and more of it, to put it
under a single standard of value" #cite(<nguyenScoreHowStop2026>, supplement:
"p229"). Metrics are what happens when a score escapes containment. We engulf
the world in the magic circle and forget that we're playing a game. We become
serious.

Scores can be wonderful things. They are what makes a game a game, for instance.
But our attitude toward scores and the boundaries we place on them matter a
great deal. Nguyen talks a lot about striving play and achievement play in his
first book, _Games: Agency as Art._ _The Score_ extends this account to
understand why games and _gamification_ feel so different. His answer? Scores
are bounded. Metrics are not. And our attitude towards metrics -- often deadly
serious -- lend themselves to an inflexibility characteristic of value capture.
This serious attitude is _achievement play_ -- working toward an ever greater
number in your bank account, rather than seeing the metric as a temporary end,
to be taken up lightly and later discarded when it no longer meets your needs.
This latter attitude is _striving play._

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
  "https://www.reuters.com/business/retail-consumer/anthropic-unveils-dreaming-feature-help-its-ai-agents-self-improve-2026-05-06/",
  [Anthropic made a deal with SpaceX, formerly XAI,]
) to use their methane-burning datacenter(s) for compute.

When the AI companies were just becoming big, I had modestly high hopes for
Anthropic. I genuinely thought they were doing good things for the field -- and
I still believe they are the most humanistically inclined out of the major US
corporations. But this SpaceX deal was extremely disappointing for me. How could
a company whose entire premise was centered on alignment be swayed into doing
something so obviously evil? I admit I am naïve to have ever believed, or hoped,
that a large corporation would have our best interests at heart, I suppose I
didn't understand the scope of the harms the development of this technology
would cause.

But this brings me to what I take to be the crux of this whole post. Anthropic
found itself in a situation where, earnestly believing the fate of humanity lies
in its hands, it agreed to effectively kill or poison several hundred people,
disproportionately Black and impoverished. How could they justify this? Well,
according to the utilitarian logic driving all of these organizations, a few
hundred lives is a small price to pay for the vast improvement of human welfare
which AI will inevitably cause; and only they can shepard it in as the rightful
winners of the AI arms race. And I have to admit that I would prefer Anthropic
over OpenAI or SpaceX.
#footnote[
  If you weren't aware, SpaceX and XAI merged,
  placing SpaceX, X the Everything App, and Grok under one roof. X - the
  everything company.
]
But still, it doesn't have to be like this. We'll explore alternatives
later, but for now -- what on Earth is leading them down this path?

The lesswrong tech doomer has been intensely value-captured. Their reliance on
statistics is a reliance on metrics, a faith toward the quantitative above all.
I'm not trying to cast doubt on the efficacy of Bayesian statistics in any
scientific scenario, but I don't believe it's a suitable general-purpose tool,
especially for interacting with your fellow man. All of this seems quite obvious
to anybody who has taken a few courses in the humanities, arts, or social
sciences, but this attitude is surprisingly prevalent even in philosophy
circles.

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

#quote(block: true, attribution: cite(<beauvoirEthicsAmbiguity2018>, supplement: "p46"))[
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
  block:true,
  attribution: cite(<beauvoirEthicsAmbiguity2018>,
  supplement: "p41f, my emphasis"))[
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

#quote(block: true, attribution:  cite(<beauvoirEthicsAmbiguity2018>, supplement: "p49"))[
  [T]he serious man puts nothing into question. [...] Army, highway, revolution,
  productions becoming inhuman idols to which one will not hesitate to sacrifice
  man himself. Therefore, the serious man is dangerous. It is natural that he
  makes himself a tyrant.
]

////////////////////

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

#media(
  "/media/ai-purity-politics/hyperbaroque.webp",
  caption: "Hyperbaroque Christmas sale flyer",
  linked: true,
  crop: crop(16, 9, anchor.top),
)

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
