---
name: summarize-game-theory-for-exam
description: Turn the Markdown lessons in a Game Theory macro-topic folder into an English exam guide that teaches the theory, explains notation, and puts worked examples beside the relevant concepts. Include figures, separate handbook practice, and a quick reference for the written exam. For individual lecture notes, use summarize-game-theory.
---

# Game Theory exam guide

Build a guide the student can learn from before using it as a reference during
the written exam. The exam has three exercises in 75 minutes and allows printed
material. Use these details as context for the guide. The student's expectation
that proofs are unlikely sets the emphasis without determining exam coverage.

## Read and organize the sources

1. Locate the requested macro-topic and the enclosing Game Theory directory.
   Inspect lesson subfolders recursively. Read each relevant Markdown note in
   full, including equations, payoff matrices, examples, and figures. Identify
   lessons by folder, title, and content because note and lecture numbers can
   differ.
2. Before drafting, map the theory, methods, and examples to their sources.
   Merge duplicate explanations while keeping distinct material. Exclude prior
   exam guides, indexes, and unrelated files from the lesson inputs. Use an
   existing guide as the revision target when the user asks to revise it.
3. Treat lesson Markdown as the primary source. Consult slides or transcripts
   to resolve ambiguities or recover relevant material from a lesson without
   a note. Identify fallback material and report any meaningful coverage gaps.
4. Use the local *Game Theory. A Handbook of Problems and Excercises.pdf* for
   practice. Verify each exercise identifier and printed page. Give the page
   in the full PDF too when the numbers differ. Use past exams only if supplied.
   Give extra attention to duopolies, Bayesian games, and changes to problem
   assumptions when they belong to the requested topic.

## Guide structure

- **Theory with examples.** Start with a short topic index if useful. Group
  related material from different lectures. Lead each topic with its theory,
  then place the example immediately after the definition, formula, or method
  it illustrates. Continue with the next concept. Keep examples and their
  variants in the theory section, including examples the student could work
  through independently.
- **Handbook practice.** Put actual exercises and original practice prompts in
  a dedicated section. Give prompts or page references first, then solutions
  or checkpoints. Label original practice and adaptations clearly.
- **Exam reference.** Finish with a compact lookup table or sheet covering
  exercise cues, applicable methods, and the checks that matter. Include
  section numbers so the student can find the full explanations on paper.

## Explain theory before using it

Assume the reader is learning the topic from the beginning. Cover the
substantive theory in the lesson notes, including distinctions and theorem
conditions that affect a solution. Explain the players, available actions,
move order, observations, and payoff convention wherever they are relevant.
Say what a formula computes and why it applies. Keep short derivations and
incentive comparisons that make the method understandable. Omit extended
proofs by default.

Define each non-obvious symbol near its first consequential use. For example,
introduce $u_i$ as player $i$'s payoff, $s_i$ as their strategy, and $s_{-i}$ as
the other players' strategies before asking the reader to interpret
$u_i(s_i,s_{-i})$. A short notation table helps when several symbols appear
together. Define new notation again locally when a letter changes meaning in
a different model.

For each major exercise family, explain what clues in a prompt identify the
model, show the intermediate calculations, and state what must be checked
before claiming an equilibrium or a complete answer. Choose a representative
lecture example. Where relevant, use Battle of the Sexes, Prisoner's Dilemma,
Cournot, Bertrand, Stackelberg, entry, or signaling. Add a variant when a
changed assumption affects the reasoning. Recompute the decisive step, such
as a boundary solution, a tie, a changed move order, a different horizon,
or the response after an unreached signal.

Distinguish examples taken from lectures from original examples and
adaptations. Name the source and what changed when adapting a case.

Apply checks that fit the material. For duopolies, distinguish quantities from
prices and verify timing, feasibility, demand branches, and boundary cases.
For mixing, verify probabilities, indifference within the support, and
incentives for unused actions. For Bayesian games, distinguish types, signals,
actions, contingent strategies, priors, and posteriors. Check the incentives
of each relevant type and the beliefs and responses after unreached
observations for PBE. For repeated games, compare an immediate deviation gain
with the change in discounted continuation payoff and check the credibility
of the response.

## Write for reading and printing

Write in natural English with short paragraphs. Start with a sentence when
the reader needs context. If it introduces distinct definitions, conditions,
or cases, put those items in a short list. Follow the list with any shared
notation or interpretation. Use numbered lists for steps whose order matters.
Keep a continuous argument in prose.

For example, use the following shape for two definitions:

> A preference tells you how a decision maker ranks alternatives.
>
> - A **complete** preference compares every pair.
> - A **transitive** preference satisfies $a\succeq b$ and $b\succeq c\Rightarrow a\succeq c$.
>
> Here $a$, $b$, and $c$ are alternatives, and $\Rightarrow$ means "implies."

Use direct verbs and familiar wording. Keep technical terms consistent. Use
bold where it helps the reader find a definition or condition. In the final
prose pass, trim repeated signposting and generic recaps. Prefer a sentence
that tells the reader how to interpret or use a calculation.

Embed relevant figures from the lessons next to the theory they explain.
Prioritize decision trees, payoff diagrams, best-response plots, and other
images that make the reasoning easier to follow. Use relative image paths,
descriptive alt text, and a caption with the source and what the student
should look for. Choose readable figures and avoid redundant copies. Keep
the core reasoning understandable without opening the original lesson.

## Deliver and review

Save `Exam guide - <macro-topic>.md` in the supplied folder unless the user
specifies another destination or format. Keep the lesson sources intact.
Export a PDF when requested. If the user requests LaTeX, place the editable
source and the figure assets it needs in the requested folder. Follow the
course convention `Latex/<Macro-topic>/` unless the user gives another path.
If a style reference is supplied, inspect it and use its page proportions,
type, headings, and captions as a guide. Compile to check layout when
possible. Include a compiled preview when requested or when it helps the
user review a requested visual style.

Before delivery, compare the guide with the coverage map. Review notation,
payoff conventions, worked calculations, source attributions, and figure
paths. Check that each important example sits beside its theory and that
practice stays easy to find. Report the resulting files and any meaningful
source gaps.
