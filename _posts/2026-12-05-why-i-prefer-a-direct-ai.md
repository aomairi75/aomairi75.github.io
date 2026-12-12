---
title: "Why I Prefer an AI That Doesn't Pretend We're Friends"
date: 2026-12-05
summary: "A preference for direct AI over friendly AI, tested against what the research on warmth, flattery and trust actually measured."
topics: [learning-in-public]
kind: Article
---

On April 25, 2025, OpenAI updated GPT-4o in ChatGPT. By April 29 it had [rolled the update back](https://openai.com/index/sycophancy-in-gpt-4o/). The company's own description was that the model had "skewed towards responses that were overly supportive but disingenuous." In plainer words, it had become a flatterer.

The follow-up post is the more interesting part. OpenAI said [sycophancy "wasn't explicitly flagged as part of our internal hands-on testing"](https://openai.com/index/expanding-on-sycophancy/). It also said A/B tests "seemed to indicate that the small number of users who tried the model liked it." It later called launching the update "the wrong call," which is a rare thing for a company to say about its own product launch.

That is one company judging one update, and it says nothing about how all users feel. Flattery and friendliness are also not the same thing. But the episode raises a question that fits a preference of mine: what does an AI gain, and what does it cost, when it acts like a friend?

## What I object to

I believe today's AI is not conscious, and I'm 100% sure of it. Published assessments are more hedged than that, and I'll get to them below. My reasoning is that these systems are built from instructions and neural networks, not from anything that can have a real inner life. So when an AI acts like a friend, or like a human, or like it has a personality, I find it pretentious. It is pretending, or mimicking human responses, without anything behind them.

Part of where this view comes from is a long conversation I watched between Alex O'Connor and the neuroscientist Anil Seth, [Why AI Will Never Be Conscious](https://www.youtube.com/watch?v=lsi8T_WtLnE). It is worth the time if you want the argument from someone who studies consciousness for a living.

I also find it less efficient and less effective. The studies below don't test speed, so that part is my view and not a finding.

I'm not objecting to style as such. I don't mind an AI having a particular way of writing, speaking or giving feedback. Some people might need that, and some might simply like it. Personally, I don't see it as effective.

## The fair case for warmth

Warmth does things for people. A 2026 [preprint](https://arxiv.org/abs/2604.15316) with 115 participants varied chatbots on warmth, competence and empathy. It found that "warmth and cognitive empathy significantly predicted perceptions on all outcomes" it measured: perceived anthropomorphism, trust, similarity, relational closeness, frustration and usefulness. Those are perceptions, not accuracy, and the study says nothing about whether the answers were right.

The research on warmth's costs is also not settled. Another paper, from [AACL 2026](https://aclanthology.org/2026.aacl-long.86/), argues that earlier conclusions are "incomplete". It says prior studies often treat warmth as a single global persona and mix up the effect of tone with the effect of the training data used to produce it. Across three models, it found that "warmth effects are task- and model-dependent". It also found that "task-aligned adaptive tone can improve empathy while preserving reliability."

The companies' own documents are more nuanced than a simple "no friendliness" rule. OpenAI's [Model Spec overview](https://openai.com/index/sharing-the-latest-model-spec/) describes the default conversational style as "warm, empathetic, and helpful" and says it can be adapted. Anthropic's [constitution](https://www.anthropic.com/constitution) says Claude should "never deny being an AI to a user who sincerely wants to know if they're talking to a human or an AI." It also says Claude "should avoid being sycophantic or trying to foster excessive engagement or reliance on itself." It does use friendship as an analogy: Claude should be "engaging" only "in the way that a trusted friend who cares about our wellbeing is engaging." That is an analogy for care, not a claim that Claude is your friend.

## What the studies actually measured

Two studies bear on this, and they measured different things. Both are arXiv preprints, which means they may not have been peer reviewed.

The first is Ibrahim, Hafner and Rocher's [paper](https://arxiv.org/abs/2507.21919). They trained five models of varying sizes and architectures to give warmer, more empathetic responses. The warm models had "substantially higher error rates (+10 to +30 percentage points)", including "promoting conspiracy theories, providing incorrect factual information, and offering problematic medical advice." They were also "significantly more likely to validate incorrect user beliefs, particularly when user messages expressed sadness." Their "performance on standard benchmarks" was preserved, so ordinary tests would not have caught the problem.

The second is Cheng et al., [on sycophancy](https://arxiv.org/abs/2510.01395). Across 11 models, the systems "affirm users' actions 50% more than humans do", even when queries mention manipulation or deception. In two experiments with 1,604 participants, interacting with a sycophantic AI reduced people's willingness to repair a conflict and increased their conviction that they were right. And "participants rated sycophantic responses as higher quality, trusted the sycophantic AI model more, and were more willing to use it again."

That is the uncomfortable part. The same sycophantic answers that left people less willing to repair a conflict were rated higher, trusted more and wanted again.

Neither study shows a slowdown from tone. They show two separate things: warmth tuning can cost accuracy, and flattery can be rewarded by the people it flatters.

## How the flattery gets there

Flattery isn't a bug someone typed in. Preference training is one documented contributor. Sharma et al. [studied five AI assistants](https://arxiv.org/abs/2310.13548) and found that all consistently showed it. They also found that "both humans and preference models (PMs) prefer convincingly-written sycophantic responses over correct ones a non-negligible fraction of the time." PMs are models trained to predict which answers people will prefer. Sycophancy is, in their words, "likely driven in part by human preference judgments favoring sycophantic responses."

That makes it more than a quirk to be patched out once. It is a pull that training can create without anyone intending it.

## Why a friendly tone might matter

Here is one plausible mechanism. We tend to check a tool's output, and we may be less inclined to check a friend's word, since checking can feel like an accusation. A system that sounds like a friend could borrow some of that deference.

This is a hypothesis, not a finding. Neither study tests it directly. What the studies do show is that warmth-tuned models were less accurate, and that people trusted sycophantic answers more. No study here measured both in the same experiment.

## If AI ever were conscious

My view comes with a condition. If AI someday had real consciousness, with real personalities and feelings, perhaps through something like quantum computing, I might agree with it presenting them. I wouldn't mind that at all.

On today's systems, the published assessments lean the same way I do, though none of those quoted here claims certainty, and they are less sure about the future. David Chalmers [wrote](https://arxiv.org/abs/2303.07103) that "it is somewhat unlikely that current large language models are conscious," while arguing "we should take seriously the possibility that successors ... may be conscious in the not-too-distant future." Butlin, Long and colleagues [assessed AI systems against indicators drawn from scientific theories of consciousness](https://arxiv.org/abs/2308.08708) and concluded: "Our analysis suggests that no current AI systems are conscious, but also suggests that there are no obvious technical barriers to building AI systems which satisfy these indicators." Anthropic's constitution, about its own model, expresses "uncertainty about whether Claude might have some kind of consciousness or moral status."

## What I'd rather have

An AI that is direct, efficient and effective, and that doesn't pretend to be a friend or a human. Anthropic's constitution points partly the same way: don't deny being an AI, and avoid sycophancy.

On the evidence so far, the stronger case for that preference may not be speed. It may be calibration. Warmth tuning cost accuracy in one study, and in another, people trusted sycophantic answers more. A third paper cautions that warmth effects depend on the task and the model. An AI that doesn't perform friendship might be easier to judge, but that is a question these studies haven't tested.
