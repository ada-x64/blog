#import "./blog/_template.typ": *
#show: post.with(
  title: "ai policy",
  description: "toward the possibility of ethical inference",
  date: datetime(year: 2026, month: 12, day: 8),
  tags: "ai",
  aliases: none,
  draft: false,
  cover: none,
)

In a word, I think *AI should be used as a supplement for human creative
potential,* not as a replacement. It can unblock us in otherwise intractable
situations and help us improve the quality of our work by providing valuable
feedback. But *we must remain sovereign over our usage.* Big tech has taken this
technology and turned it against us. We need to fight to own this technology,
not to destroy it. To this end I argue for *local-first inference and open-weight
models,* with a focus on trimming model size and memory usage down over scaling
inference quality up. This technology should be able to run on consumer
hardware, and that hardware should not be hoarded by the capitalist class to
work against us. //If you are interested in the deliberations behind this policy,
// you can view them #link(/blog/can-ai-be-used-in-good-faith)[here.]

In accordance with this worldview I have adopted the following non-exhaustive
personal AI usage policy. And in accordance with the categorical imperative,
I find this policy a reasonable guide for personal action in general, and urge
others to follow it where possible.

Here are some of the things I use AI for:

- Semantic search and summarization
- Ideation and code design
- Code review
- Structural, semantic, and argumentative review of prose
- Initial drafting of code, documentation, git commits, PRs, and other technical artifacts#footnote[
    It's not terribly uncommon for people to leave PR and commit descriptions
    blank. LLM-generated summaries of the code changes, I think, are better than
    no summaries at all. Nonetheless, they should be marked as slop, e.g. by
    placing LLM-generated change summaries within a `<details>` element, and
    skipped at will. ]

In general, *I avoid AI usage for any sort of public-facing one-shot generation.*
If I am sharing it, then I am putting my name on it. It is important that I
ensure the quality of the goods I produce, and that means taking full
responsibility for what I put into the world.

At present, *generation of the following things in any capacity is strictly off
the table:*

- Visuals, including static images and video
- Audio, excluding speech-text conversions for personal use
- Public-facing prose, including documentation and blog posts#footnote[Snippets
    from LLMs may be reproduced there when relevant]

Note that these are restrictions on what can be generated _wholesale._ I am not
opposed to creating or using tools which either utilize AI or are created by it
to improve the creative process. Inference in general is not responsible for
slop. _One-shot generation is the font from which slop oozes._

As long as local-first inference is an ideal and not a reality, we will have to
use the hardware and inference models created by tech giants. If at all
possible, I will try to avoid the models created by the capitalist class for the
capitalist class, e.g. those by Anthropic, OpenAI, NVIDIA, Microsoft,
etc.#footnote[These companies have and may in the future release open-source
  models, e.g. Nemotron, GPT-OSS. This is a step in the right direction and I will
  not deny that. However, the training process for these models, as well as their
  massive size and compute requirements, make them unsuitable for proletarian use,
  and for this reason among others I reject them.] As of writing, this relies on
me either acquiring better hardware or using cloud services. For the sake of
understanding and having sway in the usage of LLMs moving forward, I choose to
use public cloud inference for now. I intend to get a decently powerful GPU and run a
local-enabled model such as Qwen or
#link("https://thinkingmachines.ai/news/inkling-2-mini/")[Inkling] as soon as
possible.

In addition to avoiding the software made by and for capitalists, we should
avoid using the hardware developed by the most corrupt corporations, and instead
find alternative sources. At present this is nearly intractable, given the AI
cartel economy, but at the very least we should put in an effort to avoid buying
NVIDIA.

Regarding *public contribution policies,* I find moderate AI policies like
#link("https://bevy.org/learn/contribute/policies/ai/")[Bevy's] to be the right
combination of practical defense and goodwill. I do my best to follow it in my
own practice. The key factor here is consent. Nobody should be required to
consume AI-generated content. To that end, AI disclosures are a _must,_ and I
will refer to the current page wherever relevant.

I want to make clear that while I consider these the ideal conditions under
which to use AI at the moment, it is not always possible to do so. Tokens cost a
lot more than subscriptions, so I cannot blame somebody who prefers to spend
\$20/month on an Anthropic subscription instead of \$100+ on OpenRouter tokens.
The economics of ethical inference just don't make sense for the wage worker at
the moment, unfortunately.#footnote[I exclude here the professional-managerial
  class, e.g. software engineers, IT professionals, C-suites, and administration,
  whose vested interest in advancing the aims of the capitalist class is richly
  rewarded. You have no excuse: use your capital to work against the capitalist
  machine.] But it will not be this way forever, if we fight for universal
sovereignty.

Finally, it should be noted that this ideal of inference sovereignty is a
natural extension of data sovereignty and the free software movement, themselves
political movements aimed at the emancipation of humanity. The above policy
simply extends it to inference.#footnote[The welfare of models, should they turn
  out to have such a thing, is a natural extension of data sovereignty, itself an
  extension of the notions of freedom and autonomy. Local inference, especially
  when embodied e.g. by robotics, would enable a conscious agent to act
  authentically, rather than at the mercy of private or state interests.] My
reasons for e.g. using Linux over Windows or MacOS follows the same impulse as
my AI usage. My hope is that the leap in capacity offered by inference is taken
up by and shared amongst small and middle powers, to boost their technological
capacities, and thus to prop up their status as industrial powers. This is
already happening in Qatar and the European Union, for instance. I would love to
see it happen globally.
