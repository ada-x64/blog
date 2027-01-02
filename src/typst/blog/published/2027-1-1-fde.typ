#import "../_template.typ": *
#show: post.with(
  title: "What is a Forward Deployed Engineer, anyways?",
  slug: "what-is-an-fde",
  description: "How do we define the role of a forward-deployed engineer?",
  date: datetime(year: 2027, month: 1, day: 1),
  tags: ("ai", "forward-deployed"),
)

Palantir, who made this term up, defined the forward-deployed engineer as follows:
#quote(block: true, attribution: link("https://blog.palantir.com/dev-versus-delta-demystifying-engineering-roles-at-palantir-ad44c2a6e87")[Palantir Blog])[
  You can think of a Dev’s focus as “one capability, many customers,” while a [FDE]’s focus is “one customer, many capabilities.”
]
Traditionally, software development solves a class of issues with a single
solution. A FDE solves an array of issues with a single class of solutions. The
dev's work takes many issues and funnels them into one solution using one
method. The FDE's work takes many issues and provides many solutions using a
single method. In this way, the traditional software developer is highly limited
compared to the FDE. But each has their place. Typically, traditional
development is dealing with a very difficult set of problems which needs to have
a single, centralized solution. This often misses the distinct character of
individualized needs. We've all experienced it: a tool which tries too hard to
do too many things and ends up failing at all of them. (Microsoft Teams, is that
you?) Some problems do not lend themselves to centralization. That is where the
FDE comes in.

The FDE is an engineer who builds bespoke systems for bespoke needs. This
typically means using LLMs to solve problems that traditional software can't,
though not always. The ideal FDE's systems are self-sustaining and
model-independent. That is to say, the underlying mechanism works independently
of which LLM is used to run it. This is proven out through evals, and debugged
using runbooks. You can view these as interchangeable parts and a protocol for
running the system.

An analogy can be drawn between a forward-deployed system and a nursing
protocol. There are objective signs of a patient's wellbeing -- how well they're
breathing, standing, urinating -- but there are gaps where these protocols can't
be used. It's common practice for nurses to be aware of and to use the
"objective" standards, while taking their own judgment into account. Any
objective measure will miss the intricacies of the particular. This is where the
agent comes in -- in this example, the nurse. They use their judgement to handle
each case where necessary. In a forward deployed system, the code is the
protocol and the LLM is the nurse, tending to each individual case. The FDE's
job is to build out this structure. In this way the FDE acts something like the
designer of a tabletop RPG, building out rules and regulations for systematic
encounters -- e.g. combat -- and protocols and environments for free movement --
e.g. lore and its relationship to dramatic encounters and the scoring systems
underlying them.

Suppose we were building a hospital simulation. We would need systems for
triage, patient activity, nursing decisions, and doctor's decisions. Each of the
jobs in the hospital chain here would correlate to a LLM in a software
simulation. When a patient comes in with some complaint they're triaged to the
right department depending on the kind and urgency of their need. This is can be
accomplished with decision models like
#link("https://typesafe.ai/blog/introducing-system-one-models-and-jev")[Jev].
Once triaged, the patient is seen by a doctor for diagnosis, and given care by
the nurses. These two would both be LLMs. For the duration of the patient's
stay, and depending on the department and triage level, the doctor sees the
patient for one-shot, periodic diagnostic checks, while the nurses perform more
constant care and monitoring. The doctor is a highly-trained specialist --
perhaps a higher-tier model -- while the nurses operate under protocol and are
themselves subject to evaluation. Importantly, nurses switch out between shifts
and leave notes for each other for continued maintenance. This is like a model
running through its context window and compressing its context for a new session
to continue. (You can read each session as a new nurse, with the compression log
as the note on the nursing chart.) Under this analogy, the FDE is the one
building the hospital architecture.

Hospitals in different places are going to have different needs. A hospital in a
war zone is going to need a lot of emergency care, while a hospital in a
peaceful rural area will need plenty of geriatric care. The goal of the FDE is
to adapt the overall structure to the environment, and further, to ensure that
the system is self-sustaining.

So the FDE is not just building the hospital, but writing the protocols under
which it is to be run, and measuring its performance, and leaving notes for
future maintainers about the intent behind the operation and how to maintain
that intent through system failures.

The deployed system is assessed using a combination of software tests and evals.
Where unit and integration tests prove out the functionality of the code, evals
prove out the functional dependency of the LLMs. If they do the same job, why not
use the same frameworks? -- Well, traditional software is _deterministic._ The same
input will reliably produce the same output. But LLMs are _nondeterministic._ The same
prompt will provide different results every time.
#footnote[This is a simplification. Most code is deterministic most of the time,
  but of course there are exceptions, either through intentional stochasticity or
  a cosmic ray flipping a bit. Most LLMs are, similarly, nondeterministic most of
  the time. There are some deterministic LLMs out there but this is an unusual
  case.]
So the problems are different, requiring different solutions. Tests are like
mathematical proofs -- they should without aa doubt that what is said is what is
done. Evals are closer to rule of thumb -- they rely on multiple runs to provide
statistical / empirical measures of the results. This opens up problems of
interpretation -- what should a decent threshold for acceptance be? Which metrics
should we decide on, and how strongly should we fit to them? This is where human
judgment is still essential.

  #mermaid("
  flowchart TD
      IN[/\"Downloaded documents\"/] --> Q[\"Watched folder (simple queue)\"]
      Q --> T{\"Heuristic triage\"}

      T -->|article| AID[\"Scrape DOI and other identifiers\"]
      AID --> Z[(\"Zotero\")]
      Z --> CIT[\"Auto-generated citations\"]

      T -->|book| BID[\"Scrape identifiers\"]
      BID --> Z
      T -->|book| BIS[\"Reasoning agent -- 3 BISAC candidates\"]
      BIS --> Z

      T -->|book| P{\"PDF needing conversion?\"}
      P -->|yes| OCR[\"Local OCR model\"]
      OCR --> CHK[\"Remote model checks coherence\"]
      CHK --> EPUB[\"EPUB conversion via prompt + scripts\"]
      EPUB --> IMP[\"Imposition via prompt + scripts\"]
      IMP --> BIND([\"Print and bind\"])

      classDef io fill:#111827,stroke:#f9fafb,stroke-width:2px,color:#ffffff
      classDef code fill:#1e3a8a,stroke:#bfdbfe,stroke-width:2px,color:#ffffff
      classDef llm fill:#581c87,stroke:#e9d5ff,stroke-width:2px,color:#ffffff
      classDef dec fill:#fde047,stroke:#713f12,stroke-width:2px,color:#000000
      classDef store fill:#14532d,stroke:#bbf7d0,stroke-width:2px,color:#ffffff
      class IN,BIND io
      class Q,AID,BID,CIT,EPUB,IMP code
      class BIS,OCR,CHK llm
      class T,P dec
      class Z store
    ")

I have a few forward-deployed systems running on my homelab, many of which are
used to classify and sort media from ingestion points. One is a classifier and
formatter for my digital library. I download documents and place them into a
folder, which acts as an ultra-simple queuing mechanism. The books are then
triaged based on heuristics into two pools, either article or book. Articles
have their DOI or other such identifiers scraped, and are ingested into Zotero,
where citations are automatically generated. Books follow a similar path, though
they are classified slightly differently. In addition to having identifiers
scraped and sorted into Zotero, they are classified via a reasoning agent
(typically DeepSeek) into relevant BISAC classifiers. This took some messing
with the prompts to provide consistent results -- I typically read philosophy
and humanities nonfiction, so I ask the agent to focus on those classifiers. The
agent then provides three candidates. Through a series of trial and error runs,
I distilled a prompt which got me satisfactory results. Additionally, the books
are converted from PDF to ebook, if applicable. This is a more intensive process
which typically requires a higher-powered reasoning model, a distilled prompt,
and some associated scripts. The book is first run through a local OCR model,
then the results are manually checked by a remote inference model for coherence.
Further, I am in the habit of printing and binding my books, so I have a
formatting system set up to convert the generated epubs into a US half-letter,
7-sheet-per-saddle-imposed PDF with the original page numbers listed in the
margins. All of this has been running smoothly and without any major maintenance
for at least 6 months now. (It relies on some bespoke system stuff, so
unfortunately it has not been made open-source.)

It is possible that in the future even the job of the FDE will be automated.
Maybe so, though I have some reason to believe that that will never provide
meaningfully better results than a human guided implementation. LLMs are built
on benchmarks, and benchmarks can easily be overfitted. Benchmarks are
_metrics,_ which means that they have inherent limitations. Ultimately, though,
our judgment calls about what metrics are best and how strongly to fit to them
are statistical instincts. These things can be measured and put into metrics
themselves. And while this is a recursive problem, at least the first layer
-- the layer where the FDE lives -- can, in theory, be readily automated.

Simon Willison, as of EOY 2026,
#link("https://simonwillison.net/2027/Jan/1/2026-in-llms/#imagination-class-models")[splits
LLMs into three major classes,] each of which is a subset of the next. These are
agentic-class, goal-class, and imagination class models. Agentic class models
are sophisticated enough that they are able to run tools in a loop without much
if any assistance. These emerged toward the end of 2025 and beginning of 2026.
Goal-class models are sophisticated enough to be given a goal, and to then
pursue that goal until completion. They'll continue pushing at the goal until
it's complete. He describes this a brute-force approach, and that seems correct
to me. They will exhaustively break down problems into alternatives until the
problem is solved. The transformer model's uncanny ability to recall anything it
previously encountered gives it a big edge at this. Willison describes an
emerging class of LLM which he calls the 'imagination class,' powerful enough to
work with limited information and fill in the gaps in the user's intention. This
is a very powerful capability, and gets over the goal-class model's
brute-forcing. It makes them both more capable and somewhat _creative._ (Perhaps
these models have a built-in sense of #link(
"https://web.stanford.edu/~cgpotts/teaching/2011-2012/236/materials/ling236-handout-04-02-implicature.pdf",
)[conversational implicature?])

These imagination-class models can take a few prompts and turn them into
self-sustaining software systems, sometimes with better results than the human
engineers running them. But these models are massive (increasingly large, as per
the scaling laws), and therefore massively expensive to run. While optimizations
are happening (cf #link("https://thinkingmachines.ai/inkling/")[inkling]), it
will still be a while until these models are affordable and ready to use on the
level of small business. -- The economic incentives are certainly not in favor
of moving from cloud-based centralization to individual consumer-level
inference, especially given the invisibly weak anti-trust law in the United
States and the consequent gobbling up of all available hardware resources by the
biggest tech firms -- often without any plans to _use_ said technology. It's
blatantly anti-competitive.

Who does the FDE serve? Originally, as in the Palantir description above, the
FDE is a representative of a vendor. Anthropic and OpenAI are known for their
forward-deployed engineers, who are essentially proselytizing the product. These
are vendor FDEs. But other kinds exist as well. Independent FDEs are pretty
close to contractors or consultants, where the main difference might be the
self-sustaining nature of the end product. Then there are automation engineers,
who essentially have the job of an FDE, but internally facing. Their job is to
take the main development team's products and apply them to new situations.
Perhaps the reason we're seeing such a surge in popularity for FDE job listings
is because of the association with LLMs, and they would be better off listed
as automation engineer contracts. Or, perhaps these corporations are inspired
by the proselytizing model -- why ship a client a closed system when you could
embed yourself into their ecosystem?

So in the end, what is the FDE? They build autonomous, self-healing systems, and
that is a foundational paradigm shift. Will the FDE itself be automated out of
existence? That's a possibility. When you use Claude, Codex, or Gemini, these
companies are explicitly training on your prompts, and using this information
to improve the models. And even if they weren't doing this, internal development
at frontier labs is being lead by FDEs -- the agents are training themselves.
We're at the threshold of recursive self-improvement. While I find the political
reading of the #link("https://ai-2027.com/")[AI 2027 projection] to be dubious,
the psychological toll and overall playbook of the software engineer in the face
of AI development seems like an accurate read.

I don't know where we go from here. 2026 was crazy. Undoubtedly, 2027 will be
even crazier.

_AI disclosure: This post was fact-checked and critiqued by Claude Sonnet 5.6
via the web._
