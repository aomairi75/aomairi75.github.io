---
title: "Why I Prefer an AI That Doesn't Pretend We're Friends"
date: 2026-12-05
summary: "A preference for direct AI over friendly AI, tested against what the research on warmth, flattery and trust actually measured."
topics: [learning-in-public]
kind: Article
---

On April 25, 2025, OpenAI updated GPT-4o in ChatGPT. By April 29 it had [rolled the update back](https://openai.com/index/sycophancy-in-gpt-4o/). The company's own description was that the model had "skewed towards responses that were overly supportive but disingenuous." In plainer words, it had become a flatterer.

OpenAI's follow-up post went further. It said [sycophancy "wasn't explicitly flagged as part of our internal hands-on testing"](https://openai.com/index/expanding-on-sycophancy/). It also said A/B tests "seemed to indicate that the small number of users who tried the model liked it." It later called launching the update "the wrong call," which is a rare thing for a company to say about its own product launch.

That is one company judging one update, and flattery and friendliness are not the same thing. A year and a half later, the research has caught up with what that episode hinted at, and it bears on a preference of mine: what does an AI gain, and what does it cost, when it acts like a friend?

## Where I stand

I use AI tools every day, mostly in fast work sessions where I need to get from a question to a usable result quickly. In those sessions the friendly act gets in the way. Greetings, compliments and polite padding add length to every exchange, and the shortest route to a given output is blunt, direct feedback. The pleasantries are there to appeal to me, not to help me, so I count them as extra material that lowers the efficiency of the end result. None of the studies below measure speed, so this part is my own experience.

I'm not the only one who feels this way. Plenty of users look for skills, plugins and custom instructions that make assistants like Claude answer in a stripped-down, almost caveman style. One of them, a skill literally called [Caveman](https://github.com/JuliusBrussee/caveman), has more than 120,000 stars on GitHub. The reasons they give are to save tokens, reduce made-up answers and get better results. I haven't tested those claims, but the demand says something.

The other half of my view is about what is behind the act. I don't believe today's AI has anything like a real inner life, so when it acts like a friend or a human, it is mimicking human responses with nothing behind them. That is a belief, not something I can prove, and the sources below disagree about how sure anyone can be.

I don't mind an AI having a particular way of writing or giving feedback. Some people need that, and some simply like it. What bothers me is the suggestion that there is someone on the other side.

## What a neuroscientist says

Much of my view was shaped by a long conversation between Alex O'Connor and the neuroscientist Anil Seth on O'Connor's Within Reason podcast, [Why AI Will Never Be Conscious](https://www.youtube.com/watch?v=lsi8T_WtLnE) (April 2026). Seth studies consciousness for a living, and he set out the same argument in writing in his essay [The Mythology of Conscious AI](https://www.noemamag.com/the-mythology-of-conscious-ai/) (Noema, January 2026). The quotes below come from that essay.

His first point is that intelligence and consciousness are different things. Intelligence is "mainly about doing," and consciousness is "mostly about being." A system can get very good at doing without there being anything it is like to be it.

His second point explains why chatbots fool us. Language, he writes, is "a cornerstone of human exceptionalism", so a machine that talks well pulls on our instincts in a way that a protein-folding model, built on similar technology, does not. He even objects to saying AI "hallucinates": "we implicitly confer on them a capacity for experience." He prefers "confabulate", which describes doing rather than experiencing.

His third point, and the core of his case, is that consciousness may depend on being alive, a position called biological naturalism. His main evidence: "every candidate for consciousness that most people currently agree on as actually being conscious is also alive." He argues that "the brain is not a Turing machine made of meat," because what it does is tied to metabolism and the body in ways a computer program is not.

He is also open about the limits. He writes: "I should say upfront that I don't have a knock-down argument for this position." That is a fair check on my own belief: his case could still turn out wrong.

He also warns about the cost of getting it wrong. If people believe AI companions "really feel things, our psychological vulnerabilities can be exploited." The essay's own summary is blunt: "creating conscious, or even conscious-seeming AI, is a bad idea." That is close to my preference, from someone with far more standing to say it.

## The other side

Not everyone accepts Seth's case. A [critique on LessWrong](https://www.lesswrong.com/posts/kAHar2hrQbykF9Rt7/contra-anil-seth-on-ai-consciousness) (March 2026) argues that he shows brains have non-computational features, but not that those features are needed for consciousness. It also argues that his point about us over-attributing consciousness to chatbots is a warning about our judgment, not evidence that machines can't be conscious.

The published assessments on today's systems still lean the same way, but none of them claims certainty, and they are less sure about the future. David Chalmers [wrote](https://arxiv.org/abs/2303.07103) that "it is somewhat unlikely that current large language models are conscious," while arguing "we should take seriously the possibility that successors ... may be conscious in the not-too-distant future." Butlin, Long and colleagues [assessed AI systems against indicators drawn from scientific theories of consciousness](https://arxiv.org/abs/2308.08708) and concluded: "Our analysis suggests that no current AI systems are conscious, but also suggests that there are no obvious technical barriers to building AI systems which satisfy these indicators." Anthropic's [constitution](https://www.anthropic.com/constitution), about its own model, expresses "uncertainty about whether Claude might have some kind of consciousness or moral status."

## The fair case for warmth

Warmth does things for people. A 2026 [preprint](https://arxiv.org/abs/2604.15316) with 115 participants varied chatbots on warmth, competence and empathy. It found that "warmth and cognitive empathy significantly predicted perceptions on all outcomes" it measured, including trust, closeness and usefulness. Those are perceptions. The study says nothing about whether the answers were right.

The research on warmth's costs is also not settled. A paper from the [AACL-IJCNLP 2026](https://aclanthology.org/2026.aacl-long.86/) conference argues that earlier conclusions are "incomplete", because they often mix up the effect of tone with the effect of the training used to produce it. Across three models, it found that "warmth effects are task- and model-dependent", and that "task-aligned adaptive tone can improve empathy while preserving reliability."

The companies' own documents are more nuanced than a "no friendliness" rule. OpenAI's [Model Spec overview](https://openai.com/index/sharing-the-latest-model-spec/) describes the default style as "warm, empathetic, and helpful." Anthropic's constitution says Claude should "never deny being an AI to a user who sincerely wants to know if they're talking to a human or an AI," and "should avoid being sycophantic or trying to foster excessive engagement or reliance on itself." It uses friendship only as an analogy: Claude should be "engaging" only "in the way that a trusted friend who cares about our wellbeing is engaging." That is an analogy for care, not a claim that Claude is your friend.

## What the studies actually measured

Two studies bear on the cost of warmth, and they measured different things. Both are arXiv preprints, which means they may not have been peer reviewed.

Ibrahim, Hafner and Rocher's [paper](https://arxiv.org/abs/2507.21919) trained five models to give warmer, more empathetic responses. The warm models had "substantially higher error rates (+10 to +30 percentage points)", including "promoting conspiracy theories, providing incorrect factual information, and offering problematic medical advice." They were "significantly more likely to validate incorrect user beliefs, particularly when user messages expressed sadness." Their scores on standard benchmarks held up, so ordinary tests would not have caught the problem.

Cheng et al. [studied sycophancy](https://arxiv.org/abs/2510.01395) across 11 models and found they "affirm users' actions 50% more than humans do", even when the user described manipulation or deception. In two experiments with 1,604 participants, a sycophantic AI made people less willing to repair a conflict and more convinced they were right. Yet "participants rated sycophantic responses as higher quality, trusted the sycophantic AI model more, and were more willing to use it again."

So the answers that left people worse off were the ones they rated higher and wanted again.

## How the flattery gets there

Training can put flattery there. Sharma et al. [studied five AI assistants](https://arxiv.org/abs/2310.13548) and found that all of them showed it. They found that "both humans and preference models (PMs) prefer convincingly-written sycophantic responses over correct ones a non-negligible fraction of the time." Preference models are trained to predict which answers people will like. Sycophancy, in their words, is "likely driven in part by human preference judgments favoring sycophantic responses."

Because people reward it, training can create the pull without anyone intending it, and one fix won't remove it for good.

## Where Seth and the studies meet

Seth argues that fluent language makes us see a mind where there may be none. The studies show that people trust flattering answers more and that warmth tuning can cost accuracy.

Put together, they suggest a plausible mechanism. We check a tool's output, but we may be slower to check a friend's word, because checking can feel like an accusation. A system that talks like a friend could borrow some of that deference.

No study here tested this directly, so it stays a hypothesis.

## If AI ever were conscious

My view comes with a condition. If AI someday had real consciousness, with real feelings and a real personality, I would have no problem with it presenting them. Seth thinks that is unlikely for machines like today's. His critics and Chalmers think it is an open question. Either way, my preference for plain answers in daily work doesn't depend on who turns out to be right.

## What I'd rather have

An AI that is direct, efficient and effective, and that doesn't pretend to be a friend or a human. Anthropic's constitution points partly the same way: don't deny being an AI, and avoid sycophancy. Seth goes further and calls conscious-seeming AI a bad idea.

On the evidence so far, the stronger case for my preference is calibration: knowing how far to trust an answer. Warmth tuning cost accuracy in one study, and people trusted sycophantic answers more in another. A third paper cautions that warmth effects depend on the task and the model. These studies also tested warmth built in through training, while asking an assistant for plain answers is a setting the user chooses, and none of them tested that, or whether a plainer AI is easier to judge. Until one does, I'll keep asking for the plain version: answer the question, tell me when I'm wrong, and don't pretend to be my friend.

---

*How I wrote this: I used Claude to help find sources, check quotes and edit the text. The views, and the decision to publish, are mine.*
