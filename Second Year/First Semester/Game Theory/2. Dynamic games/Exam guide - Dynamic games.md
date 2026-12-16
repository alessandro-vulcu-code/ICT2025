# Dynamic games exam guide

## Part I · Theory with worked examples

| If the question gives you…                                 | Start here                                   |
| ---------------------------------------------------------- | -------------------------------------------- |
| A tree, hidden moves, or a request for complete strategies | §1 · Extensive form and information          |
| A threat, an ultimatum, or a request for an SPE            | §2 · Nash equilibrium and backward induction |
| A worst-case guarantee, saddle point, or leading move      | §3 · Minimax and Stackelberg                 |
| A current plan that future selves can revise               | §4 · Time consistency                        |
| Several stages with rewards tied to earlier outcomes       | §5 · Finite multistage and repeated games    |
| A discount threshold, trigger, or reputation               | §6 · Infinite repetition                     |
| Firms choosing quantities or an alternating offer          | §7 · Duopolies and bargaining                |

The written exam has three exercises in 75 minutes and allows printed material. Use Part II to practise from the handbook and Part III to look up solution steps.

### 1. Extensive form, information, and strategies

Draw the moves in time order. At each move, ask what the player can see. Join the nodes they can't tell apart. The same terminal payoffs can lead to different choices if a player sees an earlier move.

| Symbol | Meaning |
|---|---|
| $h$ | A history, the sequence of actions or chance outcomes so far. |
| $I$ | An information set, the nodes a player cannot distinguish. |
| $H_i$ | The collection of information sets belonging to player $i$. |
| $A_i(I)$ | The actions available to player $i$ at information set $I$. |
| $s_i$, $S_i$ | One complete pure strategy for $i$, and the set of all such strategies. |
| $s_{-i}$ | The strategies of everyone except $i$. |
| $u_i$ | Player $i$'s payoff. In a tree it is assigned at the leaves. In normal form it is the payoff induced by a strategy profile. |

The **root** is the start of the tree. Each decision node identifies who moves and has one outgoing branch per available action. A chance node gives a probability for each outcome. Each terminal node gives a payoff vector in a stated player order. A player can receive a payoff even if they never make a decision.

An **information set** groups nodes that the same player cannot distinguish. A dashed line joining those nodes indicates shared information, and only the outgoing action branches advance the game. The nodes must have the same menu of actions because otherwise the menu itself would reveal the node.

- **Complete information** means the rules and payoff functions are common knowledge.
- **Perfect information** means each player knows the realized history at their decision, so their information sets are singletons.
- **Perfect recall** means players remember their own actions and information. You can remember everything you learned without having seen what an opponent did.

Lesson 11's slide 17 uses a stricter convention that excludes Nature from perfect information. In standard extensive-form terminology, an observed chance outcome is compatible with perfect information. When solving a tree, record exactly which past outcomes the player sees.

#### Example · Battle of the Sexes with observed and hidden moves

In the lecture, Ann chooses romance $R$ or science fiction $S$, and Brian chooses $r$ or $s$. Both want to meet. Ann prefers romance and Brian prefers science fiction. Matching at romance gives $(2,1)$, matching at science fiction gives $(1,2)$, and a mismatch gives $(0,0)$, in Ann, Brian order.

![Ann moves first and Brian has a separate decision after each of her choices.](<Lesson 11 - Extensive form, information sets and behavioral strategies/Pics/gth2008-page-08.png>)

*Figure 1. Brian can respond to the observed choice of $R$ or $S$. Source: Gth2008.pdf, PDF p. 8.*

- If Brian observes Ann, he has two information sets. His pure plan has two entries, one after $R$ and one after $S$. Thus $S_B=\{rr,rs,sr,ss\}$, where $rs$ means follow Ann.
- If Brian cannot observe Ann, the two nodes form one information set. He specifies a single action, $r$ or $s$, and the game has the original simultaneous incentives.

![Dashed line joining Brian's two indistinguishable nodes.](<Lesson 11 - Extensive form, information sets and behavioral strategies/Pics/gth2008-page-14.png>)

*Figure 2. Brian can choose either film, but he cannot base that choice on Ann's unseen move. Source: Gth2008.pdf, PDF p. 14.*

#### Complete plans and conversion to normal form

A pure strategy gives one allowed action at **every** information set of the player. For each $I\in H_i$, choose one action from $A_i(I)$. Multiplying the menu sizes gives $|S_i|=\prod_{I\in H_i}|A_i(I)|$, where $|\cdot|$ means the number of elements. Keep every contingency, including those ruled out by the player's own plan.

In the lecture's two-night film game, both players pick a film simultaneously on each night and observe the first result before night two. Each player's plan has five entries. The first is tonight's action. The next four are tomorrow's responses to $(R,r),(R,s),(S,r),(S,s)$ in that order. With two actions at each information set, each player has $2^5=32$ pure plans.

Put complete plans in the rows and columns. For each pair of plans, trace the play through the tree and enter the payoffs. If there are chance branches, use the expected payoffs. A forced move, for example, can change the tree while leaving the payoff table intact. You cannot always recover the timing from the table.

#### Mixed and behavioral strategies

A **mixed strategy** $m_i$ draws one complete pure plan before play. A **behavioral strategy** specifies a local probability $\sigma_i(a\mid I)$ of taking action $a$ at information set $I$. In each case the probabilities are nonnegative and sum to one over the relevant choices.

**Lecture example.** Let $p_{rr},p_{rs},p_{sr},p_{ss}$ be Brian's mixed probabilities in the observed film game. His probability of romance after $R$ is $\alpha=p_{rr}+p_{rs}$, and after $S$ it is $\beta=p_{rr}+p_{sr}$. Conversely, one mixed strategy with these local probabilities is

$$
(p_{rr},p_{rs},p_{sr},p_{ss})
=\bigl(\alpha\beta,\alpha(1-\beta),(1-\alpha)\beta,(1-\alpha)(1-\beta)\bigr).
$$

The inverse is not unique. Mixing equally between $rr$ and $ss$, or equally between $rs$ and $sr$, gives the same local probabilities. Only one of Brian's nodes is reached on any play. In a tree where the same player moves repeatedly, use action probabilities conditional on that player's remembered history instead of taking unconditional marginals mechanically.

**Kuhn's theorem.** In finite games with perfect recall, a player can replace a mixed strategy by a realization-equivalent behavioral strategy, and conversely. This means the same distribution over terminal histories against every fixed opposing profile. It does not require the same distribution over complete plans.

#### Example · The absent-minded driver

The driver cannot distinguish the two junctions and forgets whether they already continued at the first one. Exiting first gives $0$, exiting second gives $4$, and continuing both times gives $1$.

![Both highway exits belong to one information set.](<Lesson 11 - Extensive form, information sets and behavioral strategies/Pics/gth2008-page-27.png>)

*Figure 3. The second junction is reached only if the driver continued at the first. Source: Gth2008.pdf, PDF p. 27.*

A pure plan is to always exit or always continue. Drawing once between these plans gives at most $1$. With a fresh independent probability $p$ of exiting at each junction, the probability of exiting second is $(1-p)p$. The expected payoff is

$$
4(1-p)p+(1-p)^2=-3p^2+2p+1.
$$

This reaches $4/3$ at $p=1/3$. The fresh draws are behavioral randomization. Perfect recall fails here, so the two kinds of randomization can produce different results.

### 2. Nash equilibrium, credibility, and subgames

A **Nash equilibrium** (NE) checks deviations from the start. Fix everyone's plans except player $i$'s and ask whether changing that player's complete plan improves $u_i$. An **equilibrium path** consists of the histories reached with positive probability. Changing an action that can never be reached while everyone else follows their plan may leave the player's payoff unchanged.

A **subgame** must satisfy three conditions.

1. Its root is a singleton information set. In particular, a player's decision node cannot begin one if the player cannot identify that node.
2. It contains every successor of its root.
3. It contains each information set in full whenever it contains any node in that set.

A **subgame-perfect equilibrium** (SPE) is an NE in the whole game and in every proper subgame, including those away from the equilibrium path. When no proper subgame exists, subgame perfection adds no test beyond NE.

![Example of a valid continuation that contains an entire nonsingleton information set.](<Lesson 12 - Backward induction, subgame-perfect equilibria and credibility/Pics/gth2009-p25-subgames-information-set.png>)

*Figure 4. The subtree at $x_2$ contains both $x_3$ and $x_4$, so it can be a subgame. Neither $x_3$ nor $x_4$ can start one. Source: Gth2009.pdf, PDF p. 25.*

#### Backward induction

Start at the leaves of a finite perfect-information tree. At a chance node, take the expected continuation payoffs. At a decision node, read the payoff for the person who moves there.

If you're asked for every solution, keep all actions that tie for best. Two payoff vectors can differ and still tie for the mover. If each decision has a strictly best action, backward induction gives one profile.

At a simultaneous continuation, find mutual best responses in the whole continuation game. Use expected payoffs for a mixed equilibrium. If there are several equilibria, your choice after each history can change what players want to do earlier. Before cutting out a subtree, make sure it contains every information set it touches.

#### Example · Three Nash equilibria, one SPE

Ann moves first, and Brian sees her choice. Each column gives Brian's two answers, first to $R$ and then to $S$.

| Ann / Brian | $rr$ | $rs$ | $sr$ | $ss$ |
|---|---:|---:|---:|---:|
| $R$ | $(2,1)$ | $(2,1)$ | $(0,0)$ | $(0,0)$ |
| $S$ | $(0,0)$ | $(1,2)$ | $(0,0)$ | $(1,2)$ |

The pure NE are $(R,rr)$, $(R,rs)$, and $(S,ss)$. Under $(S,ss)$, Ann stays with $S$ because deviating to $R$ would yield $0$ against Brian's plan. If $R$ really happened, Brian would switch to $r$ for payoff $1$ rather than $0$. The planned response is a noncredible threat. The plan $rr$ likewise fails after $S$.

![Highlighted normal-form best responses for sequential Battle of the Sexes.](<Lesson 12 - Backward induction, subgame-perfect equilibria and credibility/Pics/gth2009-p03-normal-form-best-responses.png>)

*Figure 5. Mutual best responses give the three pure Nash profiles. The tree is needed to test the unused responses for credibility. Source: Gth2009.pdf, PDF p. 3.*

Backward induction gives Brian the full plan $rs$. Ann compares $2$ from $R$ with $1$ from $S$. Report the **SPE** $(R,rs)$, the **path** $(R,r)$, and the **payoffs** $(2,1)$ separately.

#### Example · Trust and ultimatum

In the lecture trust tree, $A$ can stop for $(2,0)$ or give $B$ a move. $B$ can stop for $(1,1)$ or continue to $A$'s final choice between $(5,0)$ and $(3,2)$. At the final node $A$ takes $5$. Anticipating that, $B$ stops for $1$. Then $A$ stops at the root for $2$. The full SPE is $((L,L''),L')$ in the slide's notation. The unused action $L''$ explains why $B$ stops.

![Trust tree showing the decisions by A, then B, then A again.](<Lesson 12 - Backward induction, subgame-perfect equilibria and credibility/Pics/gth2009-p18-trust-tree-notation.png>)

*Figure 6. The final payoff order is $(A,B)$. The reached outcome $(2,0)$ is Pareto dominated by $(3,2)$, but $B$ cannot make $A$ choose the latter. Source: Gth2009.pdf, PDF p. 18.*

In the lecture's **restricted ultimatum**, the proposer chooses one of $(9,1),(5,5),(2,8)$, ordered by proposer and responder payoffs. Rejection gives zero. The responder accepts all three offers in an SPE, so the proposer selects $(9,1)$. A whole-game NE can support $(5,5)$ if the responder's fixed plan rejects $(9,1)$, but that rejection would give up a positive payoff once offered. A zero-share offer would introduce indifference, so a model with that option needs an explicit tie check.

### 3. Security strategies, minimax, and leading moves

Let $w_i$ be player $i$'s **maximin** and $z_i$ their **minimax**, both calculated using $i$'s payoff numbers.

$$
w_i=\max_{s_i}\min_{s_{-i}}u_i(s_i,s_{-i}),\qquad
z_i=\min_{s_{-i}}\max_{s_i}u_i(s_i,s_{-i}).
$$

- **Maximin.** For each of your choices, take the worst payoff it can give. Pick the best of these guarantees. A maximizing strategy is a security strategy.
- **Minimax.** For each opponent choice, take your best-response payoff. The smallest of these is what you can guarantee if you get to observe their pure choice before responding.

For the row player, read the row minima for maximin and the column maxima for minimax. For the column player, use their payoffs and swap rows and columns.

At a pure NE, $w_i\le z_i\le u_i(s^*)$ because $i$ is already earning a best-response payoff. Even if the bounds agree for one player, check what the other player wants before calling the outcome an equilibrium.

**Lecture example.** For rows $T,D$ and columns $L,C,R$, player A's payoffs are $(5,3,4)$ in row $T$ and $(2,6,1)$ in row $D$. They guarantee $3$ by choosing $T$. After observing the column, their best payoffs are $5,6,4$, so their minimax is $4$.

![A's row minima and column maxima in the lecture example.](<Lesson 13 - Minimax and Stackelberg equilibrium/Pics/gth2010-p05-pure-maximin-minimax.png>)

*Figure 7. A maximizes the row minima and minimizes the column maxima. The four operations all use A's payoff numbers. Source: Gth2010.pdf, PDF p. 5.*

#### Zero-sum games and the mixed calculation

In a two-player zero-sum game the column payoff is the negative of the row payoff. The column player minimizes the same numbers the row player maximizes. Equal pure bounds give a **saddle point** at a row minimum that is also a column maximum. If the bounds differ, solve for mixtures.

For a fixed mixture, check the opponent's pure actions first. Any opposing mixture averages those payoffs. In a finite matrix, the mixed maximin and minimax agree by the minimax theorem. In a zero-sum game this common number is the **value** $v$ for the row player, and the equilibrium payoff pair is $(v,-v)$. For a general-sum game you can apply minimax separately to each player's payoff matrix as a security calculation. An opponent in the actual game still maximizes their own payoff.

Let $A_{jk}$ be the row payoff in row $j$, column $k$. The row player chooses probabilities $p_j$ to maximize a common lower bound $v$. The column player chooses probabilities $q_k$ to minimize a common upper bound.

| Row player | Column player |
|---|---|
| $p_j\ge0$, $\sum_j p_j=1$ | $q_k\ge0$, $\sum_k q_k=1$ |
| $\sum_j p_jA_{jk}\ge v$ for every $k$ | $\sum_k A_{jk}q_k\le v$ for every $j$ |
| Maximize the lower bound $v$. | Minimize the upper bound $v$. |

With one free probability, draw the payoff lines or compute their intersections. Maximize the lower envelope for the row mixture and minimize the upper envelope for the column mixture. Include the endpoints. A strategy used with positive probability must bind the corresponding opponent constraint. A tie only makes a strategy eligible for the support, so verify all probabilities and all unused-strategy inequalities.

**Lecture example.** Art's payoffs against Bea's two actions are $2+4q$ and $4-4q$ when he plays $U$ with probability $q$. The lower of these two lines peaks at $q=1/4$, giving Art security payoff $3$.

![Art's payoff lines intersect at q equals one quarter.](<Lesson 13 - Minimax and Stackelberg equilibrium/Pics/gth2010-p21-art-mixed-security.png>)

*Figure 8. This intersection solves Art's security problem. In the actual general-sum game, Bea's indifference instead leads to Art playing $U$ with probability $5/8$. Source: Gth2010.pdf, PDF p. 21.*

**Observed move versus private draw.** In odds and evens, a follower who sees the leader's realized number can always win. If the follower sees only a committed distribution, a fair draw gives the follower no exploitable bias, and the zero-sum value is $0$. State which of those two commitments the prompt allows.

#### Stackelberg games and ties

The leader commits to an observable action $a_L$. For every possible $a_L$, the follower maximizes their own payoff and specifies a response $R_F(a_L)$. The leader then chooses whichever action maximizes their payoff after that response. The full profile includes $R_F$ off the path.

**Lecture example.** With Carl leading in Lesson 13's game, Joe's responses to $R,S,T$ are $F,F,G$. Carl's resulting payoffs are $2,1,4$, so he picks $T$ and the path is $(T,G)$ in Carl, Joe order. Both earn more than at the pure simultaneous NE $(R,F)$.

When Joe leads, Carl has two replies to $H$ that both give Carl $6$. A **generous follower** picks the one giving the leader more, so Carl picks $S$ and Joe earns $4$. Joe also earns $4$ by choosing $G$. A **generous leader** then selects $H$ because Carl earns $6$ there instead of $5$. The outcome under this tie rule is $(S,H)$ with payoffs $(6,4)$. If no tie rule is given, keep admissible tied responses in the backward-induction analysis.

### 4. Discounting and time consistency

With exponential discounting, a payoff $k$ periods ahead gets weight $\delta^k$, where $\delta$ is the discount factor. A plan is **time-consistent** if, keeping past choices fixed, the future decision maker still prefers its planned continuation. When the clock advances one period, the remaining exponential weights are all divided by the same positive number $\delta$. That preserves their ranking.

#### Example · Splitting a stock across three days

In Lesson 14, one person allocates a stock of size $1$ among quantities $x_1,x_2,x_3\ge0$. Utility on each day is $u(x)=\log(1+x)$. From day one, maximize $u(x_1)+\delta u(x_2)+\delta^2u(x_3)$. For an interior solution, moving a little stock between any two days cannot improve utility. The weighted marginal utilities must tie:

$$
\frac{1}{1+x_1}=\frac{\delta}{1+x_2}=\frac{\delta^2}{1+x_3}.
$$

With $x_1+x_2+x_3=1$, this gives $x_j=4\delta^{j-1}/(1+\delta+\delta^2)-1$ for day $j$. For $\delta=0.8$, the result is $(39,19,3)/61$. On day two, holding $x_1$ fixed, the remaining objective is $u(x_2)+\delta u(x_3)$. The day-one objective for the same remaining choices is $\delta$ times this expression, so the planned split survives.

Check nonnegativity before using the interior formula. Day three goes to zero at $\delta=(1+\sqrt{13})/6$. Below that threshold, equalize the first two weighted marginal utilities if $\delta>1/2$. For $\delta\le1/2$, day one's marginal utility even at $x_1=1$ is at least as large as the starting marginal utility for either later day, so the optimum is $(1,0,0)$.

**Lecture variant.** Give every future day the same weight $\delta$ from today's perspective. At $\delta=0.8$, day one plans $(7/13,3/13,3/13)$. On day two, the last two weights become $1,\delta$, so the remaining split changes to $(43/117,11/117)$. To find a plan that anticipates this revision, solve day two's constrained problem first and substitute its response into day one's objective. The corrected calculation in the notes still gives $x_1=7/13$ at this $\delta$, with the revised later split.

### 5. Finite multistage and repeated games

In a **multistage game**, the same players play $G_1,\ldots,G_T$, where $T$ is the number of stages. They choose simultaneously within a stage and see its outcome before the next stage begins. If the stage game is the same every time, this is a **repeated game**.

Let $u_i(t)$ be player $i$'s stage payoff in round $t$. From the start, the total is $U_i=\sum_{t=1}^T\delta^{t-1}u_i(t)$. The first payoff has weight $1$. When checking deviations later, it is convenient to reset the clock so the current payoff again has weight $1$.

#### Solve the final stage first

- In an SPE, play a stage NE at **every** final-stage history. In a whole-game NE with positive discounting, the final-stage condition is required at histories reached with positive probability.
- If the final equilibrium is unique, its payoff is the same after every history. Add that same discounted constant to each earlier cell. It leaves best responses unchanged.
- If every stage has a unique NE, backward induction gives a unique SPE that plays those equilibria after every history. More generally, choosing a fixed stage NE at each date, independently of history, always gives an SPE.
- If the final stage has several equilibria, you can select different ones after different outcomes. Add the chosen continuation payoff to each corresponding earlier cell, then solve the reduced game.

**Lecture example.** In two rounds of Lesson 15's Prisoner's Dilemma, the payoffs in row order $M,F$ are $(4,4),(0,5),(5,0),(1,1)$. Here $M$ is silence and $F$ is informing. Against either opposing choice, $F$ gains $1$ over $M$. The last round therefore pays $(1,1)$ after every history. Adding this constant to round one preserves the incentive to inform. With $\delta=1$, the SPE pays $(2,2)$ in total.

#### One-stage deviations and credible continuations

In the finite multistage games above, a candidate is an SPE exactly when no player can gain by changing only the current action after any history, then returning to the prescribed plan. Use the continuation tied to the **new** history created by the deviation. Check off-path histories as well.

Suppose $r_i$ is the current payoff from compliance and $d_i$ the current payoff from deviating. Let $V_i^{\mathrm{good}}$ and $V_i^{\mathrm{bad}}$ be the two continuation values, measured from the next round. The check is

$$
d_i-r_i\le \delta\bigl(V_i^{\mathrm{good}}-V_i^{\mathrm{bad}}\bigr).
$$

Repeat it for each relevant deviation and player. A severe punishment matters only if those asked to carry it out still find it optimal. A joint desire to renegotiate a punishment is a separate issue from unilateral profitability.

#### Example · Prisoner–Revenge

In Lesson 14, Al and Bob first choose silence $(M,m)$ or informing $(F,f)$, then simultaneously choose to stay alone $(L,\ell)$ or join a gang $(G,g)$ after seeing the first result.

![The Prisoner and Revenge payoff matrices, ordered by Al then Bob.](<Lesson 14 - Time consistency and multistage games/Pics/gth2011-p16-prisoner-revenge-matrices.png>)

*Figure 9. Round-two payoffs enter the total with weight $\delta$. Source: Gth2011.pdf, PDF p. 16.*

In Revenge, each player prefers to match. Mutual solitude gives $(0,0)$ and mutual gang membership gives $(-3,-3)$. Against a probability $p$ of the other joining, solitude gives $-4p$ and joining gives $-1-2p$. They tie at $p=1/2$, giving a third, mixed equilibrium paying $(-2,-2)$.

Use mutual solitude after $(M,m)$ and mutual gang membership otherwise. Both continuations are stage equilibria. At stage one, each player gets $4$ by complying and $5-3\delta$ by informing, so the plan is an SPE for $\delta\ge1/3$. In the order of histories $(M,m),(M,f),(F,m),(F,f)$, Al's full plan is $(M,L,G,G,G)$ and Bob's is $(m,\ell,g,g,g)$.

**Lecture variant.** Reward only $(F,m)$ with solitude instead. Al already gets $5$ by complying and would get $4-3\delta$ by switching. Bob gets $-1$ by staying silent and $1-3\delta$ by informing. Bob needs $\delta\ge2/3$. The logic is the same, but the constraint comes from the player giving up more now.

![Prisoner–Revenge extensive form with one stage-two continuation after each first-stage history.](<Lesson 14 - Time consistency and multistage games/Pics/gth2011-p17-prisoner-revenge-tree.png>)

*Figure 10. Each of the four observed first-stage outcomes leads to a simultaneous continuation. Connect only nodes that represent an unobserved action within the same stage. Source: Gth2011.pdf, PDF p. 17.*

Lesson 15 adds action $H$ to the prisoner's dilemma. Mutual $H$ pays $3$ each, and a mismatch involving $H$ pays $0$ each. In round two, play $(H,H)$ after $(M,M)$ and $(F,F)$ after any other outcome. Both round-two choices are stage equilibria.

Cooperating in round one gives $4+3\delta$. The best deviation gives $5+\delta$. So early cooperation works for $\delta\ge1/2$, even though the last round still has to be a stage NE.

The same lecture shows how to punish only the deviator: at $(P,P)$ the payoffs are $(4,1/2)$ and at $(Q,Q)$ they are $(1/2,4)$, with other newly introduced mismatches paying zero. These are stage equilibria. Use $P$ after Bob alone deviates and $Q$ after Al alone deviates. At $\delta=1$, deviating then pays at most $5+1/2$ against compliance worth $4+3$. The compliant player earns $4$ in the punishment, so that player would lose from jointly switching to $(H,H)$ at that point.

#### Example · Early withdrawal with a changing outside option

*Lesson 17, Exercise 1, adapted as a worked example from the exercise sheet.* At dates $t=1,2,3$, two investors simultaneously choose keep ($K$) or withdraw ($W$). Early withdrawal ends the game. A sole withdrawer receives $6000+500t$ and the other gets zero. Two withdrawers split that amount. Mutual keeping through year 3 pays each investor $x$ at maturity. Use undiscounted payoffs.

- With $x=7200$, year 3's sole-withdrawal payoff is $7500>7200$. Withdrawal also beats keeping if the other withdraws. Both therefore withdraw in year 3 if it is reached. In year 2, mutual keeping now leads to $3750$ each, below a sole withdrawal of $7000$. Both withdraw in year 2 if reached. The same comparison in year 1 leads to immediate withdrawal, with $3250$ each.
- With $x=8000$, the year-3 continuation has both $(K,K)$ and $(W,W)$ as pure equilibria. One SPE prescribes keeping at each date because the continuation to maturity is worth more than a sole early withdrawal. Another prescribes withdrawal at each date. Given the other player withdraws, withdrawing is better than being left with zero. These are two credible plans. To enumerate all SPE, also consider mixed equilibria and solve each earlier date against its selected continuation.

### 6. Infinite repetition, punishment, and reputation

With bounded stage payoffs and $0<\delta<1$, the infinite discounted sum converges. A payoff of $c$ every round is worth $c/(1-\delta)$ if it starts now, or $\delta c/(1-\delta)$ if it starts next round. Multiplying the sum by $1-\delta$ puts it in per-round units. For a constant stream, this normalized payoff is just $c$.

In these observed repeated games with discounting and bounded payoffs, one-stage deviations suffice. There is no last date to solve backward. Check a representative history in every state that the proposed rule can create, such as a clean history and a punishment history.

#### Grim trigger

Start with the target action and continue while all past rounds followed the target. After any deviation, switch permanently to a credible punishment. A stage-game NE works as a permanent punishment when its use no longer depends on later actions.

Let $R_i$ be $i$'s target payoff each round, $D_i$ their best current deviation payoff, and $P_i$ their punishment payoff per round. At a clean history,

$$
\frac{R_i}{1-\delta}\ge D_i+\frac{\delta P_i}{1-\delta}.
$$

If $D_i>R_i>P_i$, rearrange to $\delta\ge(D_i-R_i)/(D_i-P_i)$. Check every player and take the largest threshold. At equality the two plans tie. The discount test does not check credibility in the punishment state by itself.

**Lecture example.** The stage prisoner's dilemma in §5 gives $R_i=4$, $D_i=5$, $P_i=1$. The immediate gain of $1$ is weighed against losing $3$ per round forever from the next round. Cooperation holds for $\delta\ge1/4$. During punishment, informing is a best response to informing, and a new deviation leaves all future punishment unchanged.

#### Friedman's theorem and feasible targets

A **feasible payoff vector** is a convex combination of pure stage payoff vectors. Each weight is nonnegative, and the weights sum to one. In a two-player payoff plot this is the convex hull of all stage payoff pairs. A feasible average can come from planned alternation or public coordination. Independent private mixing need not produce every point in the hull.

![Feasible stage payoff hull for the repeated prisoner's dilemma.](<Lesson 15 - Repeated games and Friedman's theorem/Pics/gth2012-p19-feasible-payoffs.png>)

*Figure 11. Mutual informing pays $(1,1)$. The theorem's target must give each player strictly more than their component of that punishment payoff. Source: Gth2012.pdf, PDF p. 19.*

**Friedman's theorem.** In a finite stage game with observable past play, let $e_i$ be each player's payoff at a stage NE. A feasible target $x$ with $x_i>e_i$ for every player can be sustained in an SPE for sufficiently patient players. In the exact-payoff statement used here, public coordination is allowed and payoffs are expected normalized discounted sums. The stage NE supplies a credible permanent punishment. The strictly positive gap gives a growing future loss as $\delta$ approaches one.

**Lecture example.** In the prisoner's dilemma, the cycle $F,F,M$ (both players use the indicated action each round) averages $(2,2)$ in the long-run arithmetic sense. From the start of that cycle, its normalized discounted payoff per player is

$$
\frac{1+\delta+4\delta^2}{1+\delta+\delta^2}.
$$

That tends to $2$ as $\delta$ approaches one. To check the actual cycle, punish by mutual $F$ forever after a deviation. A deviation on an $F$ round already costs the deviator $1$. On an $M$ round it gains $1$ now. The next cooperative round is three periods away, so the lost future surplus is $3\delta^3/(1-\delta^3)$. The cycle works if $\delta^3\ge1/4$. The required patience depends on when the benefits arrive.

A security payoff can be below the stage NE payoff $e_i$. Promising a lower punishment can improve deterrence, but the new continuation must still give the punishers a reason to follow it.

#### Tit-for-tat

Start with cooperation, then copy the opponent's last move. Unlike grim trigger, the rule can return to cooperation. Two players using it after an asymmetric outcome may instead copy each other's previous moves and alternate indefinitely.

**Lecture example.** In the prisoner's dilemma in §5, one player about to collect $5$ in that alternation could accept the cycle for value $5/(1-\delta^2)$. Choosing $M$ now restores mutual silence and gives $4/(1-\delta)$, which is higher for $\delta>1/4$. So cooperation from the starting history is not sufficient for SPE.

For this matrix, against a tit-for-tat opponent the state is their current action. Your action becomes their action next round. For $\delta\ge1/4$, the best-response values against current $M$ and $F$ are $4/(1-\delta)$ and $4\delta/(1-\delta)$, attained by playing $M$. Checking $F$ instead in each state gives the same condition $4\delta\ge1$. Thus mutual tit-for-tat is an NE from the start for $\delta\ge1/4$. At equality both actions tie in both states, so it is also an SPE there. Below the threshold, an initial $F$ then $M$ beats perpetual cooperation. These conclusions use this matrix. A different matrix requires redoing both state comparisons.

#### Example · Trust and future business

In Lesson 15's one-shot model, A can refuse trust for $(0,0)$. If A trusts, B can cooperate for $(1,1)$ or defect for $(-1,2)$. The one-shot SPE has refusal because B would defect.

In the repeated version, A trusts and B cooperates on the clean path. After a breakdown, A refuses forever and B defects if unexpectedly trusted. On the clean path, B compares $1/(1-\delta)$ with $2$ followed by zero, giving $\delta\ge1/2$. A prefers trust on the clean path and refusal when B will defect. B's off-path choice to defect is optimal because future play stays at refusal.

A **guarantor** can change the one-shot incentives. With a refundable deposit of $2$ and a fee of $0.1$, B gets $0.9$ from honoring trust and $0$ from defecting when the deposit rule is enforced. If the guarantor can instead keep the deposit improperly, its own incentive matters. A fee stream worth $0.1/(1-\delta)$ beats a one-off gain of $2$ if $\delta\ge0.95$, given the lecture's assumption that an improper seizure ends all future business.

![One-shot trust tree with and without a guarantor.](<Lesson 15 - Repeated games and Friedman's theorem/Pics/gth2012-p28-guarantor-trust-tree.png>)

*Figure 12. The guarantor choice comes before A decides whether to trust. Payoffs are in order $(A,B,G)$. Source: Gth2012.pdf, PDF p. 28.*

### 7. Dynamic duopolies and bargaining

#### Stackelberg quantities

Use the lecture's linear quantity model. Firm $i$ produces $q_i\ge0$, total output is $Q=q_1+q_2$, price is $P(Q)=a-Q$, and constant unit cost is $c$. Write $b=a-c>0$. When firm $j$ produces $q_j$, firm $i$ earns $\pi_i=q_i(b-q_i-q_j)$. The lecture works with the linear price. If a prompt truncates price at zero or imposes capacity limits, check those branches separately.

- **Cournot.** Each firm chooses a quantity without observing the other's choice. Solve both best responses together.
- **Stackelberg.** Firm 1 commits to $q_1$. Firm 2 observes it and chooses $q_2$. Substitute the follower's full response into the leader's profit before maximizing.
- **Bertrand.** The choice is a price. Sales come from the demand and allocation rule. A quantity best response is not a price best response.

The follower's profit is strictly concave in $q_2$, with derivative $b-q_1-2q_2$. The constrained best response is $R_2(q_1)=\max\{0,(b-q_1)/2\}$.

1. For $0\le q_1\le b$, insert $R_2(q_1)$ into firm 1's profit. It becomes $q_1(b-q_1)/2$, maximized at $b/2$.
2. For $q_1\ge b$, the follower is inactive and firm 1 earns $q_1(b-q_1)\le0$, so this branch cannot beat the interior optimum.
3. Thus the equilibrium output is $(b/2,b/4)$. Give the full response $R_2$ as part of the strategy profile.

| Model | Outputs $(q_1,q_2)$ | Profits $(\pi_1,\pi_2)$ |
|---|---|---|
| Cournot | $(b/3,b/3)$ | $(b^2/9,b^2/9)$ |
| Stackelberg | $(b/2,b/4)$ | $(b^2/8,b^2/16)$ |
| Equal monopoly split | $(b/4,b/4)$ | $(b^2/8,b^2/8)$ |

![Best response curves with the Cournot, Stackelberg, and monopoly-split points.](<Lesson 16 - Applications of dynamic games, Stackelberg duopoly, dynamic Cournot and bargaining/Pics/gth2013-p13-18-quantity-best-responses.png>)

*Figure 13. At Cournot both firms are on their own best response curves. The Stackelberg leader optimizes along the follower's curve. Quantities are normalized by $b$. Source: Gth2013.pdf, PDF pp. 13–14 and 17–18, redrawn in the notes.*

**Lecture variant.** Hide the leader's output from the follower. Now the follower cannot vary its action with the realized quantity. Holding $q_2=b/4$ fixed, firm 1 wants $3b/8$ instead of $b/2$. This rejects the Stackelberg candidate under hidden moves. The simultaneous mutual best responses restore the Cournot pair.

#### Repeated Cournot and temporary punishment

Firms observe outputs after each simultaneous round. Suppose they aim for the equal monopoly split and punish any departure with Cournot forever. For the rules in this section, output above $b$ is an off-target move, earns a nonpositive current profit, and gives the same continuation as deviating to zero. You can restrict the deviation search to $[0,b]$, where payoffs are bounded. Against $b/4$, the best deviation produces $3b/8$. Use the three per-firm profits

$$
\pi_R=b^2/8,\qquad \pi_D=9b^2/64,\qquad \pi_C=b^2/9.
$$

Cournot is credible at every punishment history because both outputs are mutual best responses. On the clean path, the grim-trigger condition gives

$$
\delta\ge\frac{\pi_D-\pi_R}{\pi_D-\pi_C}=\frac9{17}.
$$

**Lecture variant.** Set a less ambitious symmetric target output $q^*\in[b/4,b/3]$. Now compliance earns $q^*(b-2q^*)$ and the best deviation earns $(b-q^*)^2/4$. Put $z=q^*/b$, the target output as a fraction of $b$. In units of $b^2$, the immediate gain and per-round loss from punishment are

$$
\frac{\pi_D-\pi_R}{b^2}=\frac{(1-3z)^2}{4},
\qquad
\frac{\pi_R-\pi_C}{b^2}=2(1/3-z)(z-1/6).
$$

Compare the first expression with $\delta/(1-\delta)$ times the second. For $z<1/3$, cancel the positive factor $1/3-z$ and solve for $z$ to get $z\ge(9-5\delta)/[3(9-\delta)]$. The endpoint $z=1/3$ is always sustainable by playing Cournot. On the interval, per-firm profit falls as output rises, so use the smallest sustainable output. It falls from Cournot at $\delta=0$ to the monopoly split at $\delta=9/17$, after which the monopoly split is already attainable with this punishment.

**Lecture example · One-round punishment.** Let $R=b/4$ be the reward quantity and $P=2b/5$ the punishment quantity. Start with $R$. Play $R$ next after $(R,R)$ or $(P,P)$, and $P$ after any other pair. These instructions also cover deviations to outputs other than $R$ and $P$.

At $\delta=1/2$, measure payoffs in units of $b^2$. Following the strategy from the reward state is worth $V_R=(1/8)/(1-\delta)=1/4$. Following from punishment is worth $V_P=2/25+\delta V_R=41/200$.

| State | Follow | Best current deviation and new continuation |
|---|---|---|
| Reward $R$ | $V_R=400/1600$ | Output $3b/8$ gives $9/64+\delta V_P=389/1600$. |
| Punishment $P$ | $V_P=82/400$ | Output $3b/10$ gives $9/100+\delta V_P=77/400$. |

Both checks pass. Producing $P$ is not a one-shot best response to $P$. It works here because following the punishment restores the reward, while deviating repeats the punishment. This sustains the monopoly split at $\delta=1/2$, below the grim-trigger threshold.

#### Alternating-offer bargaining

Two players split a pie of size $1$. A proposer makes an offer. The responder accepts or rejects. After rejection the roles reverse. An agreement in round $t$ is multiplied by $\delta^{t-1}$, where both players have the same discount factor $0<\delta<1$. Use values in current-round units when comparing acceptance with waiting.

Let $v_n$ be the current proposer's share with $n$ offers left. In the final round, rejection gives zero, so the proposer can keep $1$ if the responder accepts zero. At an earlier round the responder becomes the next proposer after rejection, so their continuation is worth $\delta v_{n-1}$. The cheapest acceptable offer gives them that amount.

$$
v_1=1,\qquad v_n=1-\delta v_{n-1},\qquad
v_n=\frac{1-(-\delta)^n}{1+\delta}.
$$

Accept at the threshold. With continuous offers, rejecting equality would let the proposer offer just above the threshold and then improve by offering slightly less, so no smallest strictly acceptable offer would be attained. Immediate agreement beats rejection for the current proposer by $1-\delta$. Report the offer and the acceptance threshold at every round, as well as the first-round split.

**Lecture example.** If $\delta=0.8$ and there are two offers left, the first proposer keeps $1-\delta=0.2$. With three offers left, they keep $1-\delta(1-\delta)=0.84$. In either case agreement is immediate. The last proposer's identity affects the first offer even though the last round never happens.

With an **infinite horizon**, after a rejection the same problem restarts with roles reversed. A stationary proposer share $v$ satisfies $v=1-\delta v$. Offer the responder $\delta v$ and accept any offer at least that large. Waiting gives the proposer $\delta(1-v)<v$. For the usual continuous-offer model with common discounting, the immediate split is

$$
(u_1,u_2)=\left(\frac1{1+\delta},\frac{\delta}{1+\delta}\right).
$$

Could different equilibrium continuations give different proposer values? Let $m$ and $M$ be the lower and upper bounds of those values. Rejecting guarantees the responder at least $\delta m$. Offering slightly more than $\delta M$ guarantees the proposer acceptance. These two limits give $M\le1-\delta m$ and $m\ge1-\delta M$. Since $\delta<1$, the bounds have to meet at $M=m$.

## Part II · Handbook practice

Page numbers below refer to the printed book and to the **full** handbook PDF. Try the questions on paper before reading the checkpoints.

| Exercise | Printed / full PDF | What to practise |
|---|---|---|
| 2.2 · Three rows, two columns | 34–35 / 40–41 | Solve the zero-sum minimax problem. Identify the support and verify both guarantees. |
| 3.1 · Project quality | 47–48 / 53–54 | Draw the tree, list complete responses, and compare the pure NE with the SPE. |
| 4.10 · Marcel and Noah | 86–87 / 92–93 | Change who leads and apply both generous tie rules where specified. |
| 5.2 · Gifts and New Year's Eve | 94–95 / 100–101 | Build both stage matrices. Recalculate the minimum discount factor when mixed continuations are allowed. |
| 5.4 · Two students in a library | 98–99 / 104–105 | Find the binding constraint under grim trigger and under a two-round punishment. |
| 5.9 · Two rounds with an extra action | 107 / 113 | Find the stage equilibria and use two of them to support round-one cooperation. Also appears in Lesson 17, Exercise 4. |

### Solution checkpoints

#### 2.2 · Minimax and support

Let $q$ be player 2's probability of $X$. The row payoffs are $14q-5$, $7-9q$, and $9q-1$. Minimize their **maximum**. The second and third lines intersect at $q=4/9$ and give $3$. Their maximum is higher elsewhere, and the first line at the intersection gives $11/9$. So player 1 uses only $B,C$.

If player 1 uses $B$ with probability $p$, its payoffs against $X,Y$ are $8-10p$ and $8p-1$. Equalize them for $p=1/2$. This gives the two vectors $(0,1/2,1/2)$ and $(4/9,5/9)$, with payoffs $(3,-3)$. The upper-bound program for the column player uses $\le v$ for each row and minimizes $v$. The printed solution's displayed inequalities do not express that program.

#### 3.1 · Project quality

When the professor accepts, the possible payoffs in student, professor order are $(17,3),(20,9),(14,15)$, at qualities $0,1,2$ respectively. Rejection gives zero. The professor needs three letters in the plan, one response per quality. Let $S$ mean success and $N$ mean rejection.

To find the **pure** NE, accept the chosen quality and reject any alternative that would give the student more. This gives $(0,SNS),(0,SNN),(1,SSS),(1,SSN),(1,NSS),(1,NSN),(2,NNS)$. Backward induction gives $SSS$ because $3,9,15$ are all positive, so $(1,SSS)$ is the unique SPE. The professor's choices under $NNS$ deter a better student action but would be costly to follow after quality 1.

#### 4.10 · Who leads?

In the simultaneous game, Noah's $Z$ is strictly dominated by a mix that places probability $1/4$ on $X$ and $3/4$ on $Y$. His mix gives $5/4,9/2,5/2$ against $A,B,C$, beating $0,4,2$. With $Z$ removed, Marcel's $B$ strictly dominates $C$. Noah then prefers $X$ to $Y$ against both remaining rows, leaving $(A,X)$ as the unique NE.

- **Marcel leads.** Noah responds with $X,X,Y$ after $A,B,C$. Marcel compares $2,1,5$ and chooses $C$. The outcome $(C,Y)$ pays $(5,3)$.
- **Noah leads.** Marcel answers $X$ with $A$ and $Y$ with $B$. After $Z$, both $B$ and $C$ pay Marcel $9$. The generous follower selects $B$, giving Noah $4$ instead of $2$. Noah earns $4$ at both $Y$ and $Z$ and generously chooses $Z$, since Marcel then earns $9$ instead of $7$. The outcome $(B,Z)$ pays $(9,4)$ in Marcel, Noah order.

#### 5.2 · Gifts as an investment in coordination

Giving costs $10$ and receiving a gift brings $100$. So not giving is the first-stage best response either way. In the second stage, mutual downtown gives each $50$, mutual staying home gives $0$, and a mismatch gives $-100$ each. Both matching outcomes are pure NE.

An independent SPE prescribes no gifts first and downtown after every first-stage history. To sustain mutual gifts, reward that history with downtown and use home otherwise. The first-stage incentive is $90+50\delta\ge100$, so the minimum with pure continuations is $1/5$.

Now allow a mixed continuation. If the other player goes downtown with probability $p$, going downtown pays $150p-100$ and staying home pays $-100p$. The two tie at $p=2/5$, with payoff $-40$.

Use that equilibrium after a deviation. The incentive test is $90+50\delta\ge100-40\delta$, so $\delta\ge1/9$. The second-stage equilibrium payoffs run from $-40$ to $50$, giving a maximum gap of $90$. That makes $1/9$ the smallest threshold available with mixed continuations.

#### 5.4 · When the players have different incentives

Mutual study pays $10$ each. A movie deviation gives Carl $15$ and Diana $18$. The credible mutual-movie punishment pays $7.5$ and $9$, respectively. Applying the grim-trigger inequality gives Carl $\delta\ge2/3$ and Diana $\delta\ge8/9$. The binding constraint is Diana's.

In the two-round extension, action $P$ yields $-10$ to both whenever either chooses it. Mutual $P$ is a stage NE because against $P$ no alternative pays more. Play mutual study in round one, then reward it with mutual movies and otherwise use mutual $P$. The thresholds are $2/7$ for Carl and $8/19$ for Diana. Thus the plan works for $\delta\ge8/19$. A first-round deviation to $P$ earns less than the movie deviation and receives the same punishment. The reward here follows mutual **study**. The handbook's written rule lists mutual movies as the qualifying history, but its payoff calculation uses mutual study.

#### 5.9 · Cooperation with a known last round

In the stage game, $F$ strictly dominates $M$. The surviving game has payoff $2$ each at $(F,F)$, $6$ at $(H,H)$, and $0$ at the two mismatches. These two matching profiles are pure NE. If the opponent plays $F$ with probability $p$, indifference is $2p=6(1-p)$. Each plays $F$ with probability $3/4$ in the mixed NE, earning $3/2$. The printed $F$ probability of $1/4$ and payoff of $5$ do not satisfy these equations.

Prescribe $M$ in round one, $(H,H)$ after $(M,M)$, and $(F,F)$ otherwise. Round two is credible after every history. Compliance gives $7+6\delta$. The best first-stage deviation earns $9$ and then $2$, for $9+2\delta$. Thus the threshold is $\delta\ge1/2$. If the mixed stage NE is allowed as punishment, it pays $3/2$ instead of $2$, and the threshold falls to $4/9$.

## Part III · Exam reference

| Prompt | What to write and check |
|---|---|
| List strategies (§1) | One entry per information set, with the order stated. For normal form, run each profile through the tree. |
| Find an SPE (§2) | Identify proper subgames. Backward-induct through single decisions and solve simultaneous continuations jointly. Report full plans, path, and payoffs. |
| Find a minimax value (§3) | Fix whose matrix is shown. In zero-sum use row minima and column maxima, then two mixed guarantee checks if needed. |
| Explain a change of plans (§4) | Hold past actions fixed and compare the original remaining weights with the new ones. Check any zero-quantity constraints. |
| Reward or punish in a finite game (§5) | Select credible continuation equilibria after each history. Compare the immediate gain with $\delta$ times the loss in continuation value. |
| Verify a repeated-game rule (§6) | Reset the clock. Identify every state the rule can reach and test a deviation in each. For grim trigger, test $\delta\ge(D_i-R_i)/(D_i-P_i)$ when $D_i>R_i>P_i$. |
| Solve a Stackelberg duopoly (§7) | Compute the follower's full best response, including zero output. Substitute it into the leader's profit. Check the boundary and give the follower's rule. |
| Solve alternating offers (§7) | Price rejection at the next proposer's discounted value. Use $v_n=1-\delta v_{n-1}$ with a deadline or solve $v=1-\delta v$ for the stationary infinite case. |

Keep the payoff order, history order, and probability order explicit. When asked for every solution, check ties, unused actions, and boundary cases before claiming completeness.

### Sources and coverage

- Extensive form, information sets, and randomization use the Lesson 11 note. The copy in Lesson 12 repeats that material, so it was consolidated. [Lesson 11 notes](<Lesson 11 - Extensive form, information sets and behavioral strategies/9. Dynamic games.md>)
- Dynamic NE, subgames, and credibility. [Lesson 12 notes](<Lesson 12 - Backward induction, subgame-perfect equilibria and credibility/11. Dynamic Nash equilibria.md>)
- Security, minimax, linear programming, and leading moves. [Lesson 13 notes](<Lesson 13 - Minimax and Stackelberg equilibrium/13. Minimax and Stackelberg equilibrium.md>)
- Discounting, time consistency, and finite multistage incentives. [Lesson 14 notes](<Lesson 14 - Time consistency and multistage games/14. Time consistency and multistage games.md>)
- Finite and infinite repetition, Friedman, and reputation. [Lesson 15 notes](<Lesson 15 - Repeated games and Friedman's theorem/15. Repeated games and Friedman's theorem.md>)
- Bargaining, Stackelberg quantities, and dynamic Cournot. [Lesson 16 notes](<Lesson 16 - Applications of dynamic games, Stackelberg duopoly, dynamic Cournot and bargaining/16. Applications of dynamic games.md>)
- Lesson 17 has an exercise sheet in place of a Markdown lesson. §5 uses Exercise 1 as a fallback; Part II uses Exercise 4 through its handbook counterpart. [Lesson 17 exercise sheet](<Lesson 17 - Exercises on dynamic games, sequential and repeated games/gt20d.pdf>)
- Practice references were checked in the full handbook. Chapters 3–5 are also available in the local dynamic extract. [Full handbook](<../Game Theory. A Handbook of Problems and Excercises.pdf>) · [Dynamic handbook extract](<2. Dynamic Games - Handbook exercises.pdf>)
