#import "_template.typ": *
#show: post.with(
  title: "On the concept of purity in politics",
  tags: (),
  draft: true,
  date: datetime(year: 2026, month: 11, day: 30)
)

I recently had a very large and effortful PR rejected because I disclosed AI
usage. I anticipated this, though I felt it better to disclose the AI usage than
to unwittingly place somebody in a bad faith situation regarding their own code
base.

#media(
   "https://opengraph.githubassets.com/2032bc7628400490ce8065d26a3a8bc76ee1760cf9ecd482aed562b0f9f707fd/YarnSpinnerTool/YarnSpinner-Rust/pull/303",
   alt: "Github opengraph preview",
   caption: "The PR in question",
   linked: "https://github.com/YarnSpinnerTool/YarnSpinner-Rust/pull/303"
)

Needless to say I am miffed, but what's far more important to me is to know
whether or not I was _right._

== Background

For context, the PR is targeting the community-owned #link("https://bevy.org")[Bevy] port of #link("https://yarnspinner.dev/")[YarnSpinner.]
The crate has largely lagged behind official integrations e.g. for Godot, Unity,
and Unreal, but I've been planning on using YarnSpinner and Bevy for my game
project for some time now -- that was in fact the backbone of the project. I
figured that if I wanted to see progress I should contribute and update the
codebase to support modern YarnSpinner features.

When I got into the codebase there was, as predicted, a lot of work to do. The
codebase had originally shipped a rust port of the YarnSpinner compiler as well
as a runtime and Bevy plugin. But time moves on and maintenance fell behind,
leaving this project a major version behind. After discussion with Jan Hohenheim,
the maintainer of the crate, we agreed that I could take a stab at it.

I contributed a few PRs without AI assistance, but two weeks into this journey,
as the holidays crept up and my financial situation turned dire, I decided that
I just didn't have it in me to trudge through all the busywork needed to migrate
this crate on my own. So I "hired an intern." This was clearly a bad faith
decision on my part. I probably shouldn't have done this if I wanted to remain
in the company's good graces -- though, not to point fingers, I have seen a few
PRs merged to the YarnSpinner project which very clearly were vibe-coded and
cleaned up before merging. There has been discussion elsewhere about
'stealthing' with AI usage in projects with strict AI policies. In fact, some of
those policies explicitly amount to "if you can trick me into believing that
it's not AI, then I'll merge it." (TODO: Sources)

Still, I carefully proceeded, using my judgment at every turn and writing the
majority of the code by hand. Most of what was written by the AI were things
like tiny snippets of CI code or code-review style fixes for small bugs. Some
tests were authored by LLMs, later edited for style and consistency. They were
also used for semantic search and help grokking the codebase, as well as
discussions on design, i.e. to point out any unintended consequences of my
actions. As I've emphasized in prior writing, my style of AI usage is as an
accelerator. I use them to help me get unstuck, not to do things for me.

After another week of work on this PR, in which I removed the compiler, rewrote
large portions of the inner mechanisms, and rewrote substantial portions of the
public API, I posted this PR.

I sent this in the maintainer's DMs. He, for his part, is not the author of
YarnSpinner's YSPL or staunch anti-AI contributor policy (which is not published
anywhere, if it exists at all), but was the original author of this crate (3
years ago!) and current maintainer.

#quote(block: true)[ i feel the need to preemptively apologize for the ai usage
in this pr and any headaches it may cause you. i figured it would be better to
be upfront about it. unsolicited opinion below. feel free to ignore it i just
really think i need to make my stance clear.

i am myself of two minds about the
subject. the whole software industry these days strikes me as a bad faith
institution. yet i am unwilling to turn time backwards and go back to the lower
quality standards i had before using llms. as an engineer i love the technology
but as a human being trying to raise my daughter in a just and humane world i am
appalled by the utter callous viciousness of the perpetuators of this tech and
the systems of power which have brought it about. but as a good marxist i have
to say that capitalism brings upon its own demise... and like engels i will
argue against utopian socialism and unattainable ideals of purity. ... but all
of that is unsolicited and i hope i do not overshare.
]

Jan was kind enough to check in with the project leads for me. This is what he
sent back, quoting them:

#quote(block: true)[
  'Most of the new code ... is human authored' is a bit vague, and while it's
  true that the YSPL does not mention contributions, the YSPL is a user license,
  not a contributor agreement. Additionally, generated prose is something we
  also want to avoid.

 I appreciate that the user has put in effort of their own, and this is a more
 detailed AI disclosure than you usually see, but it's important to us (and to
 our userbase) that Yarn Spinner doesn't incorporate contributions where there's
 any doubt about whether there's AI or not. If we merged this PR, I feel that we
 would not be able to refer to this project as one that doesn't use AI.
]

So I think it's fairly clear that I fucked this up by using AI assistance. I
could brush this aside by saying that I did a read-through of the YSPL and found
no issue with my particular usage, but truth be told I was unsure and I should
have asked -- though truthfully, the writing was on the wall from the start. That is on me.

Nonetheless I want to use this opportunity to investigate the ethics and pragmatics
involved here, so that I can decide whether or not it is reasonable for such an
anti-AI policy to exist, and to evaluate my own AI usage. I want to do right, so
if the YarnSpinner folks' commitment to absolute abstinence is in fact the better
choice then I want to join them.

Otherwise, I will be either forking this project or switching to something else.


== Ethics, Pragmatics, and Value Capture

#media("https://www.youtube-nocookie.com/embed/_rek1TzX2vw?si=cRqaP9LMUHWlVoNZ", caption: "IT'S POWERED BY A FORSAKEN CHILD?")

As we all know, LLMs are powered by the torment nexus. Large-scale data centers
\= environmental catastrophe, etc. -- you know the story by now. And I don't say
this to brush it off, it's truly appalling stuff. But until a few weeks ago I
was intensely value-captured. What follows in this section is a bit of
autobiography. You'll have to forgive my sob story. Consider it an autobiography
in the style of Derrida, which is to say, it's never really just about
me.#footnote[For Derrida autobiography is always already an analysis of
the relations between the individual and their conditions. Cf.
#link("https://plato.stanford.edu/entries/derrida/")[SEP, _Derrida_], §3.
#quote[We find the idea of auto-affection (or self-affection) in ancient Greek
philosophy, for example in Aristotle’s definition of God as "thought thinking
itself." Auto-affection occurs when I affect myself, when the affecting is the
same as the affected. As we said above, Derrida will frequently write about
autobiography as a form of auto-affection or self-relation. \[...\] Always,
Derrida tries to show that auto-affection is hetero-affection; the experience of
the same (I am thinking about myself) is the experience of the other (insofar as
I think about myself I am thinking of someone or something else at the same
time)]]

I am trans woman born and raised in Kansas who has traditionally worked software
contracts and the occasional WFH W-2. I got lucky to have my start in software around
2019, when WFH became the norm, and that I managed to stick with it for this
long. But with recent return-to-office mentalities and the utter displacement of
my style of work with AI-skilled contractors, it should go without saying that
the past few years have been _extremely trepidatious._ Up to this point I have
managed to avoid spending a substantial amount of time in the company of
bigots, largely by staying at home. I'm no longer afforded this luxury. Attempts
during financial downturns to get a stable 'shit job' e.g. at a local bakery
almost always end up in consistent misgendering and debilitating anxiety
episodes. So, circa June 2025, I felt myself pushed to use AI. I had previously
been a 'refusenik,' but rising debts, social precariousness, and my partner's
exhaustion pushed me to give in. Either I get a job using LLMs, I thought, or I
die. And as much as I want to die, (BELIEVE ME), I can't do that to my daughter.

As I starting writing the code above, I had just gotten off contract with Microsoft
Research. Up until I signed this contract, my primary issue with using LLMs as
coding assistance was their efficacy. I still believed that Anthropic, at least,
was attempting to do things
right. As you might expect, at MS Research
we were encouraged to use LLMs heavily. In fact, at the start, I went a bit off
the deep-end and created an extremely vibe-coded project, my thought process
being that I ought to see exactly how much I can get away with before I dial
back in. The majority of the time thereafter was spent cleaning it up (though I
would have much rather tossed it and started over, having learned something). In
comparison with my prior LLM usage, unlimited access to frontier models was an absolutely mind-blowing
experience. And this was right as Fable and Astra were being released -- very
exciting times! We were right on the heel of the Millennium problems in
mathematics. Navier-Stokes fell shortly after my contract expired, and the
Reimann hypothesis while I was writing the PR above. For many people like me who
are enamored with the notion of epistemological progress, it was -- and still is
-- hard _not_ to be enthusiastic about these gains and the potential for the
future.



It should be clear by now that LLMs are extremely
good at what they do,#footnote[Namely, the quantitative sciences and content
aggregation. I find them lacking in most other scenarios. I haven't seen them
generate much if any original philosophical insight, for example, and god forbid
they write any prose. I'm largely convinced that large-scale transformer models
are very good at pointing out hidden structures within datasets, but that they
are inherently limited by their form, i.e. digitized information. We as humans
have a far richer interaction with the world. What LLMs share with us is
historicity and inference, not experience.] but that they need careful piloting
to work well.#footnote[The efficacy of an agent harness in the codebase is no
doubt because the tooling for it has been extensively polished by now. Copilot
was first introduced to VSCode in 2021 -- hard to believe it's been that long. I
don't doubt that LLM assistance in other contexts is on the way, and will be
just as revolutionary a tool, both to lower the barrier of entry and to increase
the ceiling for highly skilled individuals.]

In May 2026,
#link("https://www.reuters.com/business/retail-consumer/anthropic-unveils-dreaming-feature-help-its-ai-agents-self-improve-2026-05-06/")[Anthropic
made a deal with SpaceX] to use their methane-burning datacenter(s) for compute.
In the beginning I had high hopes for Anthropic. I genuinely thought they were
doing good things for the field -- and I still believe they are the most
humanistically inclined out of the major US corporations. But this was extremely
disappointing for me. How could a company whose entire premise was to be a
HASS-inspired AI company be swayed into doing something so obviously evil? I
admit am naïve to ever have had that opinion, but I suppose I didn't understand
the scope of the harms the development of this technology would cause.

But this brings me to what I take to be the crux of this whole post. Anthropic
found itself in a situation where, earnestly believing the fate of humanity lies
in its hands, it agreed to effectively kill or poison several hundred people,
disproportionately Black and impoverished. How could they justify this? Well,
according to the utilitarian logic driving all of these organizations, a few
hundred lives is a small price to pay for the vast improvement of human welfare.

Was slavery justified for the development of the economy of the United States,
and its consequential effects on the welfare of the people reading this blog?
Was the entrapment of generations of impoverished white people in the cogs of
industrial Britain and Chicago just, so we could have the commodity goods they
produced?

But ask yourself, in all honesty, if you could go without your fast fashion,
your mass-produced produce and factory-farmed meat. Could you go without a smart
phone? Could you go without a car?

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

The analogy falls flat when you consider that nobody is proposing we ditch cars
and retvrn to horse. (I would argue, though, that people who suggest bikes are
beginning to crawl into this regressive trap.) The commonly given solution is to
replace the system with something else that would allow for totally green energy
production, or walkable urban centers, or at the very least busses, trams, and
trains. I agree that these would all be good things! The only thing I wonder
about is the logistics: how on earth are we going to get there from here?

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

But let's not throw the baby out with the bathwater. I know I'm not alone when I
say that, having gotten my hands on this technology, having now attained
competence, I am extremely reluctant to stop using it. I feel the same way about
coding agents as I do about an IDE. I can't see myself programming without a
language server or symbol search. It's frankly remarkable to me that the
majority of history with code happened without hover documentation and inline
errors. Syntax highlighting must have been a revelation to those poor souls who
grew up punching cards. I would reckon this is familiar to anyone who has lived
through a large change in their workflows -- the change from manual to automatic
cars for example. Though in this case, I think the more appropriate historical
example would be the invention of the car itself. I would rather have gone an
alternate path down the invention of rapid transit (trains!! :yippee:).
I would rather have gone down a different road on the development of artificial
intelligence, perhaps one that focused on slower progress and the integration of
local inference. (Ah yes, llama.cpp, the Ford Fusion of inference engines.)

Now a history lesson on the luddites. They were not anti-technology or
primitivist. What they were protesting was rampant exploitation and
underemployment. They were protesting dangerous working conditions which lead to
the creation of low-quality (but affordable) goods. The smashing of the machines
was a reasonable response, perhaps the _only_ reasonable response to the
innumerable lives cut short by the barbarity of the period. But the luddites
did not stop industrial labor, nor would I argue they should have.

From a Marxist perspective: the advancement of technology necessitates a
reduction in the labor force as capital becomes self-reproducing. This must be
leveled out with a reduced _requirement_ for labor in the form of redistributive
equity. The exact shape varies, but it could be universal access to basic
surplus goods like food and shelter or more advanced goods like Internet access
and higher education. Otherwise, many are left in the lurch, and we're left
with luddites.

AI has created a large jump in productive capacity at reduced cost for many
fields -- anything which touches a computer. Simultaneously, we lack social
safety nets and are already in a preexisting economic downturn due to the dual
effects of the COVID-19 pandemic (get your booster) and the idiotic economic
policies of the split Trump presidencies. Many are left without work, or
underemployed. Political unrest is already everywhere. Now, we're facing a
bubble due to unregulated insider trading among the magnificent 7 (Alphabet,
Amazon, Apple, Tesla, Meta, Microsoft, and NVIDIA), who among themselves own
more than a _quarter_ of the public market. Jensen Huang, head of NVIDIA, who
supplies the chips needed for the other 6 to run their AI businesses, was
recently removed from office due to natural security offenses, and
embarrassingly, _reinstated._ Speculation surrounding this says that his style
of under-the-table deal-making ensures that he is effectively impossible to oust
without taking the entire company down with him. And if NVIDIA goes down, the
entire economy crumbles. Should we let it?




Who is to blame for this? Are people like me -- consumers -- to blame? What
about the producers? On some level I am a producer as well, considering I use
the LLMs. Where does the buck stop -- at the CEO level? Downing a single CEO
would not be enough. No individual actor, or group of actors, is to blame. The
blame lies in the organization of labor and the distribution of goods. It is not
as simple as eating the rich. But pointing fingers won't get us anywhere.


== Moving forward

The interesting question is not _who is to blame,_ but _where do we go from here?_
