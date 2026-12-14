# Static games exam guide

## Part I · Theory with examples

| Topic                                                         | Section |
| ------------------------------------------------------------- | ------- |
| Preferences, utility, and choices                             | §1      |
| Lotteries and the value of information                        | §2      |
| Normal form, best responses, dominance, and Pareto efficiency | §3      |
| Mixed strategies and support                                  | §4      |
| Voting rules and constitutions                                | §5      |
| Nash's theorem, potential games, and computation              | §6      |
| Cournot, Bertrand, and Hotelling                              | §7      |
| Commons, routing, and social cost                             | §8      |
| Zero-sum games and minimax                                    | §9      |

The written exam has three exercises in 75 minutes. Use the reference in Part III to look up a method during the exam.

### 1. Preferences, utility, and choices

A preference tells you how a decision maker ranks alternatives.

- A **complete** preference compares every pair.
- A **transitive** preference satisfies $a\succeq b$ and $b\succeq c\Rightarrow a\succeq c$.

Here $a$, $b$, and $c$ are alternatives, and $\Rightarrow$ means "implies." For example, $a\succ b\succ c\succ a$ is a strict cycle and violates transitivity.

| Symbol | Meaning |
|---|---|
| $A$ | Set of available alternatives. |
| $a\in A$ | Alternative $a$ belongs to the set $A$. |
| $a\succeq b$ | $a$ is at least as good as $b$. |
| $a\succ b$ | $a$ is strictly preferred to $b$. |
| $a\sim b$ | The decision maker is indifferent between $a$ and $b$. |
| $u(a)$ | Utility assigned to $a$. A higher value represents a more preferred outcome. |

On a finite set, you can represent any complete, transitive preference by assigning each alternative a number. More preferred alternatives get higher numbers, and ties get the same number. This is an **ordinal utility representation**. One way to build it is to count how many alternatives each one weakly outranks.

You can ask for the highest utility or for the action that gives it.

- $\max_{a\in A}u(a)$ returns the **largest utility**.
- $\arg\max_{a\in A}u(a)$ returns the **actions that attain it**.

If two actions tie at the maximum, both belong to the arg max.

For a reward $x$ received $t$ periods from now, the discounted value is $\delta^t x$, where $0<\delta<1$ is the discount factor. The exponent counts periods, so a reward received today has weight 1.

#### A decision tree

Start at the leaves, where the payoffs are already known. At each decision node, keep the branch that gives the player the highest payoff they can reach. Working back through the tree this way is called backward induction.

![Canteen tree with a first choice of ravioli or soup and a second choice of fish or vegetables.](<Lesson 1 - Course introduction, pre-requisites, single-person decision problem/Pics/gth2001-p29-canteen-tree.png>)

*Figure 1. The terminal utilities are 8 and 7 after ravioli, and 4 and 3 after soup. The best continuation is fish in either branch, so the first choice is ravioli. The values in parentheses belong to an earlier starter-only example. Source: Gth2001.pdf, PDF p. 29.*

### 2. Lotteries, expected utility, and information

A **lottery** is a probability distribution over outcomes. Write $X$ for the random outcome, $x$ for a possible realization, and $p(x\mid a)$ for its probability after taking action $a$. These probabilities are nonnegative and sum to 1. A certain outcome has probability 1.

#### Expected utility and chance nodes

The expected utility of action $a$ is

$$
U(a)=\mathbb E[u(X)\mid a]=\sum_x p(x\mid a)u(x).
$$

Read $u(x)$ as the utility of one outcome. $U(a)$ averages those values over everything that can happen if you choose $a$. For a continuous outcome, use $\int u(x)f(x\mid a)\,dx$, where $f(x\mid a)$ is the conditional probability density.

As you work backward through the tree, check whether you are at a decision or a random event.

- At a **chance node**, average the branch values using their probabilities.
- At a **decision node**, keep the highest branch value.

To collapse several chance nodes into one lottery, multiply the conditional probabilities along each path and add probabilities for paths ending in the same outcome.

![Compound lottery with successive chance nodes for the ravioli and soup alternatives.](<Lesson 2 - Lotteries, expected utility/Pics/gth2002-p16-compound-lottery.png>)

*Figure 2. Branch labels are probabilities and leaf labels are utilities. Average the later lotteries first, then use those continuation values at the earlier chance nodes. Source: Gth2002.pdf, PDF p. 16.*

##### Example · Digging a well with a depth cap

Depth $d\geq0$ produces uniform water yield on $[0,20d]$ and costs $d^2/2$. Mean yield is half the upper bound, so expected net utility is $10d-d^2/2$.

The derivative $10-d$ is positive below 10 and negative above it, so utility peaks at $d=10$, with value 50. If you can dig at most 6 units deep, utility is still rising when you hit the cap. Dig to $d=6$ for utility 42.

#### Risk and the utility scale

The von Neumann–Morgenstern theorem gives an expected utility representation for preferences over lotteries on a finite outcome set under four conditions.

- Under **completeness**, you can compare any two lotteries.
- Under **transitivity**, if you weakly prefer the first lottery to the second and the second to the third, you also weakly prefer the first to the third.
- Under **continuity**, you can match an intermediate lottery to a suitable mixture of a better and a worse lottery.
- Under **independence**, mixing both options with the same third lottery in the same proportion preserves their ranking.

A change of scale $v(x)=\alpha u(x)+\beta$ preserves lottery rankings when $\alpha>0$. Here $\alpha$ rescales utility and $\beta$ shifts its origin. Other increasing transformations can change expected utility rankings even if they preserve the order of certain outcomes.

For a monetary lottery $X$, compare the utility of its sure expected amount, $u(\mathbb E[X])$, with its expected utility, $\mathbb E[u(X)]$.

- With **concave utility**, the sure amount is at least as good as the lottery.
- With **linear utility**, the two are equally good.
- With **convex utility**, the lottery is at least as good as the sure amount.

#### When information changes the choice

Suppose a random state $\omega$ determines the quality of each available action $a$. The resulting utility is $u(a,\omega)$.

- **Before observing the state.** Choose one action that maximizes expected utility.
- **After observing the state.** Choose the best action for each possible state, then average the resulting values.

$$
V_{\mathrm{before}}=\max_a\mathbb E[u(a,\omega)],
\qquad
V_{\mathrm{after}}=\mathbb E\big[\max_a u(a,\omega)\big].
$$

$V_{\mathrm{after}}-V_{\mathrm{before}}$ is the value of full information in utility units. With only a signal about the state, average over the conditional distribution given the signal before choosing.

![Nature first determines food qualities. The student then chooses a dish for each observed state.](<Lesson 2 - Lotteries, expected utility/Pics/gth2002-p34-perfect-information.png>)

*Figure 3. Nature moves first and the student observes its outcome before choosing. Each decision node can therefore have a different optimal action. Source: Gth2002.pdf, PDF p. 34.*

##### Example · Value of information in the canteen

Ravioli yields utility 5 or 2 with equal probability. Soup yields 10 with probability $0.2$ and 1 otherwise. Choosing before observing quality gives $U(r)=3.5$ for ravioli and $U(s)=2.8$ for soup, so choose ravioli.

Suppose you get to see both dishes before choosing, and their qualities are independent. Take soup when it yields 10 and ravioli otherwise. Expected utility is $0.2(10)+0.8(3.5)=4.8$, so seeing the dishes is worth $4.8-3.5=1.3$. If the qualities are correlated, use their joint probabilities.

### 3. Normal form, pure strategies, and equilibrium

In a static game, you pick your action before seeing what the others pick. **Complete information** concerns what everyone knows about the game itself. The rules, strategy sets, and payoff functions are common knowledge. Everyone knows them, everyone knows that everyone knows them, and so on.

If you see an opponent's move first, you can base your choice on what they did. That gives you a different game.

| Symbol | Meaning |
|---|---|
| $i,j$ | Player indices. In a two-player game, $j$ can denote the rival of $i$. |
| $n$ | Number of players. |
| $S_i$ | Player $i$'s set of pure strategies. In a one stage static game these are the available actions. |
| $s=(s_1,\ldots,s_n)$ | A profile containing one strategy for each player. |
| $s_{-i}$ | The profile of everyone except $i$. |
| $u_i(s_i,s_{-i})$ | Player $i$'s utility from the complete profile. |
| $BR_i(s_{-i})$ | Set of player $i$'s best responses to the fixed choices $s_{-i}$. |
| $s^*$ | A candidate equilibrium profile. The star marks the proposed solution. |

In a two-player **bimatrix**, each cell gives $(u_1,u_2)$ in row, column order. The other player's choice stays fixed during each comparison.

- For the **row player**, move down one column and compare first entries.
- For the **column player**, move across one row and compare second entries.

With a third player, use a separate table per action of that player. Compare across those tables to check their deviations.

#### Best responses and Nash equilibrium

A best response is a choice that gives you the highest payoff given what the others do. You can also best respond to what you expect them to do, even if your prediction turns out to be wrong.

In a **Nash equilibrium** (NE), each player is already playing a best response. To check a proposed equilibrium, hold everyone else's choices fixed and try each alternative $t_i\in S_i$ for player $i$.

$$
u_i(s_i^*,s_{-i}^*)\geq u_i(t_i,s_{-i}^*).
$$

A tie is fine. In a bimatrix, mark every maximum for each player, including ties. Any cell marked for both players is a pure equilibrium.

![Bimatrix with marked best responses for both players.](<Lesson 4 - Best response, beliefs and Nash equilibrium/Pics/gth2004-p14-mutual-best-responses.png>)

*Figure 4. The first entry in each pair belongs to A, the row player. The second belongs to B, the column player. Only the cell $(D,R)$ has both payoffs marked. Source: Gth2004.pdf, PDF p. 14.*

##### Example · The grade game and a threshold

Each player picks an integer from 18 to 30. If they tie at $k$, both score $k$. If one picks $x$ and the other picks a higher $y$, the lower pick earns $x+R$ and the higher pick earns $x-R$. The positive number $R$ is the bonus for one player and the penalty for the other.

Start with unequal picks. The player who picked $y$ can switch to $x$ and bring their score up from $x-R$ to $x$, so no unequal pair is an equilibrium.

At a tie above 18, the best downward deviation chooses $k-1$ and gains $R-1$. When $R>1$ only $(18,18)$ survives. When $0<R\leq1$ every equal pair is a pure NE. At $R=1$, the best downward deviation ties rather than improving.

#### Dominance and elimination

Compare two strategies $t_i$ and $s_i$ of the same player $i$ against each fixed opponent profile.

- **Strict dominance.** $t_i$ gives a higher payoff than $s_i$ in every case.
- **Weak dominance.** $t_i$ gives at least as much in every case and strictly more in at least one.

**Iterated elimination of strictly dominated strategies** (IESDS) repeats the comparison on the remaining game. Recheck all remaining profiles after every deletion. In later rounds, each player can reason that other players have already ruled out their own dominated strategies. This reasoning uses common knowledge of rationality.

Strict elimination preserves all equilibria in finite games, including mixed equilibria. If one strategy per player remains, their profile is the unique NE. If several remain, use mutual best responses to find equilibria. Weak elimination can delete equilibria because a weakly dominated action can tie for best against a particular opponent choice.

##### Example · What can you eliminate first?

| A / B | $L$ (left) | $R$ (right) |
|---|---|---|
| $U$ (up) | $(8,0)$ | $(0,5)$ |
| $M$ (middle) | $(1,0)$ | $(4,3)$ |
| $D$ (down) | $(0,7)$ | $(2,0)$ |

Apply strict elimination to the remaining table at each step.

1. Delete $D$. For A, $M$ beats $D$ at both columns ($1>0$, $4>2$).
2. Delete $L$. For B, $R$ beats $L$ at both remaining rows ($5>0$, $3>0$).
3. Delete $U$. Against $R$, player A gets $4>0$ from switching to $M$.

The unique NE is $(M,R)$ with payoffs $(4,3)$. The second deletion depends on the first because at the original row $D$, B prefers $L$.

##### Example · Weak dominance and ties

In the odds-and-evens variant, add action $P$ that gives both players $-5$ whenever either chooses it. Ordinary play transfers 5 from loser to winner. For each player, an ordinary action weakly dominates $P$.

At $(P,P)$, every deviation still gives $-5$. Ordinary cells let the loser gain by switching. At a cell with a single $P$, the player choosing $P$ can switch to the winning ordinary action. So $(P,P)$ is the only pure NE.

![Odds-and-evens payoff table extended with action P.](<Lesson 4 - Best response, beliefs and Nash equilibrium/Pics/gth2004-p23-weak-dominance-punch.png>)

*Figure 5. Rows are Odd's actions and columns are Even's. The $P$ column fixes Odd's payoff at $-5$ and the $P$ row fixes Even's payoff at $-5$. Redrawn from Gth2004.pdf, PDF p. 23.*

#### Pareto efficiency

Profile $s'$ **Pareto dominates** $s$ if every player gets at least as much at $s'$ and at least one gets strictly more. A profile is **Pareto efficient** if nothing in the feasible set dominates it.

Nash compares unilateral deviations. Pareto efficiency compares feasible profiles, which can change several players' choices at once. The prisoner's dilemma illustrates how these two tests can give different answers. State whether the feasible set includes only pure profiles or also lotteries, transfers, or other outcomes.

##### Example · Prisoner's dilemma and Pareto efficiency

Under $M$, you pay one yourself. Under $F$, you make the other player pay twenty. Payoffs are negative payments, so the smaller bill gives the higher payoff.

Against $M$, choosing $F$ pays $0>-1$. Against $F$, choosing $F$ pays $-20>-21$. Both players therefore choose $F$ in the unique NE.

Both players would prefer $(M,M)$, where they each earn $-1$. Among pure profiles, $(M,M),(M,F),(F,M)$ are efficient. Each mismatch gives one player their unique maximum. Neither mismatch improves both payoffs over $(M,M)$.

### 4. Mixed strategies and support

A **mixed strategy** $m_i$ assigns a probability $m_i(s_i)$ to each pure action $s_i\in S_i$. The probabilities are nonnegative and sum to 1. Its **support**, written $\operatorname{supp}(m_i)$, contains the actions with positive probability. The simplex $\Delta S_i$ is the set of all allowable probability vectors.

Write $m=(m_1,\ldots,m_n)$ for everyone's distributions and $m_{-i}$ for the opponents' distributions. In a mixed Nash equilibrium, the players randomize independently. To find the chance of a pure profile $s$, multiply the probabilities of the actions in that profile, $\prod_j m_j(s_j)$.

To get player $i$'s expected utility, multiply every pure profile's payoff by that profile's probability and add:

$$
u_i(m)=\sum_s \left(\prod_j m_j(s_j)\right)u_i(s).
$$

The sum runs over all pure profiles $s$. The product runs over all players $j$.

![Weighted payoff contributions of four pure outcomes in odds and evens.](<Lesson 5 - Mixed strategies and Nash theorem/Pics/gth2007-p7-weighted-payoffs.png>)

*Figure 6. The row player chooses action 0 with probability $q$, and the column player chooses 0 with probability $r$. Cell $(0,1)$ has weight $q(1-r)$. Source: Gth2007.pdf, PDF p. 7.*

#### Why indifference matters

The expression $u_i(s_i,m_{-i})$ gives player $i$'s expected payoff from choosing $s_i$ while the others keep mixing. If player $i$ also mixes, their payoff is an average of these pure-action payoffs.

Let $v_i$ be the maximum payoff player $i$ can get against the opponents' fixed mixture. Check two conditions at equilibrium.

- Every action the player uses gives exactly $v_i$.
- Every unused action gives at most $v_i$.

If a supported action paid less, the player could shift probability to a maximizing action and gain.

To solve a candidate support, assign variables to the players' probabilities and work through these checks.

1. Equalize **each player's supported payoffs** using the **opponents'** probability variables.
2. Check that the calculated probabilities are positive on the proposed support and sum to 1.
3. Check that every unused action pays at most the common supported value.

A probability of zero belongs to a smaller support. An indifference equation that holds over an interval can leave a whole interval of best responses. One player can choose a unique pure best response while the other mixes.

##### Example · Battle of the Sexes

Ann and Brian choose romance $R$ or science fiction $S$ without observing the other's choice.

| Ann / Brian | $R$ | $S$ |
|---|---|---|
| $R$ | $(2,1)$ | $(0,0)$ |
| $S$ | $(0,0)$ | $(1,2)$ |

Both want to see the same film, so $(R,R)$ and $(S,S)$ are pure NE. Now let $q$ be Ann's probability of choosing $R$ and $r$ Brian's.

- Ann earns $2r$ from romance and $1-r$ from science fiction. Set them equal to find Brian's probability.
- Brian earns $q$ from romance and $2(1-q)$ from science fiction. Set them equal to find Ann's probability.

$$
(q,r)=\left(\frac23,\frac13\right).
$$

Each gets expected payoff $2/3$, and they meet with probability $qr+(1-q)(1-r)=4/9$. If either player picks one film for sure, the other strictly prefers to match. That rules out any equilibrium where only one player mixes.

![Best-response correspondences for Battle of the Sexes showing three equilibrium intersections.](<Lesson 5 - Mixed strategies and Nash theorem/Pics/gth2007-p32-battle-of-sexes-intersections.png>)

*Figure 7. The axes put Brian's $r$ horizontally and Ann's $q$ vertically. The interior intersection reads $(r,q)=(1/3,2/3)$ on the graph. The segments at the thresholds show every mixture that is a best response there. Source: Gth2007.pdf, PDF p. 32.*

**Variant.** Raise Ann's payoff at $(R,S)$ from 0 to 1. Her expected payoffs from $R$ and $S$ become $1+r$ and $1-r$. She strictly prefers $R$ if $r>0$ and is indifferent if $r=0$.

Brian's threshold stays $q=2/3$. Check the two cases.

- If $r>0$, Ann chooses $q=1$ and Brian's best response is $r=1$.
- If $r=0$, Ann can use any mixture. Brian's $S$ is a best response for all $q\leq2/3$.

The full set is $(1,1)$ and the interval $(q,0)$ with $0\leq q\leq2/3$.

##### Example · Stag Hunt, Hawk–Dove, and odds and evens

| Game | Incentives and pure NE | Fully mixed equilibrium |
|---|---|---|
| Stag Hunt | Match. Stag pays 10 when both hunt it and 0 alone. Hare always pays 7. Both stag and both hare are pure NE. | Each hunts stag with probability $p=7/10$, from $10p=7$. |
| Hawk–Dove | Choose opposite actions. Hawk pays $-99$ against hawk and 10 against dove. Dove pays $-10$ against hawk and 0 against dove. Either assignment of one hawk and one dove is a pure NE. | Each plays hawk with probability $p=10/99$, from $10-109p=-10p$. |
| Odds and evens | Odd wants opposite actions and Even wants matching actions. The transfer is 4. Every pure cell gives the loser a profitable deviation. | Both use 0 with probability $1/2$. Either action earns 0 against a fair opponent, so the zero-sum value is 0. |

#### Dominance by a mixture

A random mixture can strictly dominate a pure action even if its components cannot do so separately. Compare the mixture's expected payoff against every **pure** opponent profile. Strict gains in all those comparisons imply strict gains against any mixture of those profiles.

##### Example · Dominance by a mixture

B's payoffs against rows $T,D$ are $(4,0)$ from $L$, $(0,4)$ from $C$, and $(1,1)$ from $R$. A mixture giving probability $x$ to $L$ and $1-x$ to $C$ beats $R$ if $4x>1$ and $4(1-x)>1$. Thus every $x$ in $(1/4,3/4)$ works. At $x=1/2$ the mixture guarantees 2.

![Payoff matrix in which a mixture of L and C strictly dominates R.](<Lesson 5 - Mixed strategies and Nash theorem/Pics/gth2007-p17-mixed-dominance.png>)

*Figure 8. A chooses rows $T,D$ and B chooses columns $L,C,R$. Once $R$ is removed, A prefers $T$ at both remaining columns. B then prefers $L$, giving the unique NE $(T,L)$ with payoffs $(7,4)$. Source: Gth2007.pdf, PDF p. 17.*

### 5. Voting rules, social rankings, and manipulation

A **constitution** turns the voters' rankings into one complete, transitive **social ranking**. Pairwise majority counts how many voters prefer each candidate in a head-to-head contest. If a column stands for a group of voters, count everyone in that group.

A **Condorcet winner** beats every other candidate head to head. A **Condorcet loser** loses every head-to-head contest. A cycle such as $A\succ_M B\succ_M C\succ_M A$ is possible even with individually transitive rankings. Here $A,B,C$ are candidates and $\succ_M$ means "defeats by pairwise majority."

![Three voter rankings that generate a cycle under pairwise majority.](<Lesson 6 - Utility functions, preferences and constitutions/Pics/gth2005-p12-condorcet-cycle.png>)

*Figure 9. Each column gives one voter's ranking from best to worst. Different pairs are decided by different two-voter majorities. Source: Gth2005.pdf, PDF p. 12.*

#### How each rule counts ballots

| Rule | Count |
|---|---|
| Plurality | Count first places. The largest total wins even without a majority. |
| Two-round runoff | Select the two leading first-place totals, then compare those candidates head to head. |
| Borda | With $M$ candidates, score ranks $M-1,\ldots,0$. With $n$ complete ballots there are $nM(M-1)/2$ points in total. |
| Top-$N$ approval | Give each of a voter's top $N$ candidates one point. Total points equal $nN$. |
| Instant runoff | Count current first choices, eliminate the lowest candidate if nobody has a majority, then transfer ballots to the next remaining choice. |

In a pairwise elimination bracket, the winner of each contest moves on. If $A$ beats $B$, $B$ beats $C$, and $C$ beats $A$, starting with $A$ versus $B$ leaves $C$ the winner. Start with $B$ versus $C$ and $A$ wins. A Condorcet winner beats anyone they face, so the bracket order cannot eliminate them if voters vote sincerely.

#### Which property is being tested?

**Independence of irrelevant alternatives (IIA)** means that the social ordering of a fixed pair depends only on how each voter orders that pair. To test it, compare two profiles with identical individual orderings of the pair. A reversal of the social ordering demonstrates a failure.

Three more properties are used to compare constitutions.

- **Pareto unanimity** means the social ranking reflects a unanimous preference.
- Under **non-dictatorship**, no fixed voter always decides how society ranks every pair.
- **Non-imposition** means every admissible social ranking can occur.

Changing a ballot can reveal either of two problems with a voting rule.

- **Monotonicity.** Can raising a candidate on some ballots make that candidate fare worse?
- **Strategy-proofness.** Can one voter get a winner they truly prefer by reporting a false ranking while all other reports stay fixed?

A coordinated change by a group tests a coalition's incentives.

##### Example · Borda when a candidate withdraws

Groups of sizes 5, 2, and 2 rank $D>C>B>A$, $A>D>B>C$, and $A>B>D>C$. With four candidates, Borda scores are $(3,2,1,0)$. Candidate totals are $(12,11,10,21)$ in $(A,B,C,D)$ order.

Remove $D$ and score the remaining choices with $(2,1,0)$. The totals become $(8,9,10)$ in $(A,B,C)$ order. No voter changed their mind about $A$ versus $C$. Borda still moved $C$ above $A$.

##### Example · Raising a candidate in instant runoff

Voter groups of sizes 6, 5, 4, and 2 rank $A>B>C$, $C>A>B$, $B>C>A$, and $B>A>C$. First choices total $(6,6,5)$ in $(A,B,C)$ order. Eliminate $C$ and transfer five votes to $A$, who wins 11–6.

![Original instant runoff profile with seventeen voters and A winning after C is eliminated.](<Lesson 6 - Utility functions, preferences and constitutions/Pics/gth2005-p38-irv-original.png>)

*Figure 10. Original ballot groups. The five ballots headed by $C$ transfer to $A$ when $C$ is eliminated. Source: Gth2005.pdf, PDF p. 38.*

Now move $A$ up to first place on those last two ballots. The first-choice totals become $(8,4,5)$. This time $B$ is out first, and its four remaining votes transfer to $C$, who wins 9–8. Raising $A$ changed who was eliminated first and cost $A$ the election.

#### Impossibility theorems

The two impossibility theorems use different outputs from the voting rule.

- **Arrow.** For complete, transitive social rankings with at least three alternatives and unrestricted individual rankings, Pareto unanimity and IIA force dictatorship.
- **Gibbard–Satterthwaite.** For a deterministic single-winner rule with at least three alternatives and unrestricted strict rankings, being onto and strategy-proof forces dictatorship.

For a single-winner rule, *onto* means each candidate wins for at least one profile.

### 6. Nash's theorem, potential games, and computation

#### Existence and fixed points

Nash's theorem guarantees at least one equilibrium in mixed strategies for a game with finitely many players, nonempty finite pure strategy sets, and real payoffs. Pure strategies count as probability-one mixtures. A finite game without a pure NE therefore needs genuine randomization at equilibrium.

Write $BR(m)$ for the set of profiles in which each player best responds to the others' choices in $m$. At a Nash equilibrium, $m^*$ is itself one of those profiles, so $m^*\in BR(m^*)$. This is a fixed point of a correspondence. One input $m$ can give several best response profiles.

Kakutani's theorem applies to $BR$. The product of probability simplexes is nonempty, compact, and convex. Each best response set is also nonempty and convex, and continuity of expected payoffs gives $BR$ a closed graph.

Brouwer's theorem applies to a continuous function that maps a nonempty, compact, convex set into itself. A function gives one output for each input.

![A continuous map crosses the diagonal at a fixed point.](<Lesson 5 - Mixed strategies and Nash theorem/Pics/gth2007-p34-fixed-point.png>)

*Figure 11. A crossing with the diagonal satisfies $f(x)=x$. Here $x$ is the input and $f(x)$ is the map's output. The figure illustrates the single-valued case. Source: Gth2007.pdf, PDF p. 34.*

#### Potential tracks the mover's incentives

A **potential** $\Phi(s)$ assigns one number to each pure profile. Let player $i$ switch from $s_i$ to $t_i$ while everyone else keeps playing $s_{-i}$. Write $\Delta u_i$ for the change in that player's utility and $\Delta\Phi$ for the change in potential.

| Type | Requirement on every unilateral change |
|---|---|
| Exact | $\Delta\Phi=\Delta u_i$. |
| Weighted | $\Delta\Phi=w_i\Delta u_i$, where $w_i>0$ is fixed for player $i$. |
| Ordinal | $\Delta\Phi$ and $\Delta u_i$ have the same sign, including ties. |

To build an exact potential in a finite game, set any cell to zero. Follow moves by one player at a time and add that player's payoff change at each step. If two paths reach the same cell, they must give it the same value.

A strict improvement cycle rules out even an ordinal potential. Its value would have to go up at every step and still come back to where it started.

In a finite ordinal potential game, a pure profile is a Nash equilibrium if no unilateral move increases $\Phi$. A global maximum therefore gives one equilibrium, and other unilateral maxima can also be equilibria. One player moving at a time by strict improvements must eventually stop. Maximizing potential need not maximize anyone else's payoff or total welfare.

##### Example · Constructing an exact potential

In the jail version of the prisoner's dilemma, $M$ means staying silent and $F$ means confessing. The payoff pairs in row order are $(-1,-1),(-9,0),(0,-9),(-6,-6)$.

Start at $\Phi(M,M)=0$. The first player to switch to $F$ gains 1, so both off-diagonal cells have potential 1. The second player to switch gains 3. Either order of moves gives $\Phi(F,F)=4$.

![The prisoner's dilemma payoff matrix beside its exact potential.](<Lesson 5 - Mixed strategies and Nash theorem/Pics/gth2007-p41-prisoners-dilemma-potential.png>)

*Figure 12. Compare first entries along vertical moves and second entries along horizontal moves. They give the same changes as the potential table. Source: Gth2007.pdf, PDF p. 41.*

#### Congestion games and dummy terms

In a finite, unweighted **congestion game** with additive resource costs, let $n_e$ be the number of users of resource $e$ and $c_e(k)$ its cost per user when there are $k$ users. In utility units, where utility is negative cost, the exact potential is $-\sum_e\sum_{k=1}^{n_e}c_e(k)$. A departure and arrival remove and add the last cost terms, respectively.

Any exact potential game has $u_i(s)=\Phi(s)+d_i(s_{-i})$. The **dummy term** $d_i$ depends only on other players' actions. It changes player $i$'s utility level without changing their incentives against fixed opponents.

#### Updates, search, and approximation

Successive pure best responses can cycle, as in rock–paper–scissors when the loser switches to beat the last move. **Fictitious play** responds instead to the empirical frequency of opponents' past actions. Stabilizing those frequencies and stabilizing the current pure actions are different convergence questions.

Finding an exact NE in a two-player bimatrix game with rational payoffs is **PPAD-complete**. PPAD is a class of total search problems, meaning a solution is guaranteed for every valid input.

The End-of-Line problem gives the idea behind the class. You know one starting vertex and have rules for finding each vertex's predecessor and successor, if they exist. Your task is to find another endpoint. You know there is one. How long it takes to reach is a separate question.

For an **additive $\varepsilon$-Nash equilibrium**, let $\varepsilon\geq0$ be the largest allowed unilateral payoff gain. Against fixed opponents it suffices to check pure deviations:

$$
\rho_i(m)=\max_{s_i\in S_i}u_i(s_i,m_{-i})-u_i(m).
$$

Here $\rho_i(m)$ is player $i$'s largest deviation gain and $u_i(m)$ is their current expected payoff. The profile passes when $\rho_i(m)\leq\varepsilon$ for every $i$.

##### Example · Checking approximate equilibrium

In Battle of the Sexes, suppose both use romance with probability $1/2$. Each gets expected utility $3/4$. Against the fixed fair opponent, each can get 1 by switching to their preferred pure action. Both deviation gains are $1/4$, so the profile is an $\varepsilon$-NE for any $\varepsilon\geq1/4$.

### 7. Firms choosing quantities, prices, or locations

A duopoly has two firms. Each maximizes its own profit holding the rival's choice fixed.

- In **Cournot**, hold the rival's output fixed.
- In **Bertrand**, hold the rival's price fixed.

| Symbol | Meaning |
|---|---|
| $q_i$ | Output chosen by firm $i$ in Cournot. Sales determined by demand in Bertrand. |
| $Q$ | Total output $q_1+q_2$. |
| $p_i$ | Price chosen by firm $i$ in Bertrand. |
| $P(Q)$ | Market-clearing price for total output $Q$ in Cournot. |
| $a$ | Demand intercept. In the homogeneous models it is the price at which demand falls to zero. |
| $c_i$ or $c$ | Constant cost per unit for firm $i$, or common cost when both have the same cost. |
| $\pi_i$ | Firm $i$'s profit, equal to revenue minus cost. |
| $b$ | In the differentiated Bertrand model, how strongly the rival's higher price increases a firm's demand. |

#### Cournot

The firms simultaneously choose $q_i\geq0$. The market sets $P(Q)=\max\{a-Q,0\}$. With positive unit cost $c_i$, firm $i$ earns $\pi_i=q_i[P(Q)-c_i]$. Where price is positive, this is a concave quadratic in $q_i$.

$$
\frac{\partial\pi_i}{\partial q_i}=a-c_i-2q_i-q_j,
\qquad
BR_i(q_j)=\max\left\{0,\frac{a-c_i-q_j}{2}\right\}.
$$

When you differentiate, keep $q_j$ fixed. The second derivative is $-2$, so a feasible stationary point maximizes profit on the positive-price branch. If the stationary quantity is positive, it falls below the cutoff where price reaches zero. Beyond that cutoff, any positive output costs the firm money and earns no revenue.

Solve both best responses together, checking which case applies.

- **Both firms active.** Solve both first-order equations and check that both quantities are positive.
- **At least one firm inactive.** For each inactive firm, test its entry derivative $a-c_i-q_j$ at zero. With positive unit cost, a nonpositive derivative means zero output is a best response.
- **Zero unit cost.** Check separately for ties on the zero-price branch.

For equal costs and $a>c>0$, both firms produce $(a-c)/3$. Total output is $2(a-c)/3$, the market price is $(a+2c)/3$, and each profit is $(a-c)^2/9$. If one firm were inactive, the rival would produce $(a-c)/2$, leaving the inactive firm a positive entry derivative.

A monopolist or cartel controls total output $Q$ and maximizes $Q(a-c-Q)$ on the positive-price branch. The joint optimum is $Q_m=(a-c)/2$, where the subscript $m$ denotes monopoly. To test a cartel split for Nash stability, hold the other firm's agreed quantity fixed and recalculate the first firm's best response.

##### Example · Cournot versus cartel

For $a=10$ and common cost $c=1$, the Nash output is $(3,3)$, price is 4, and profit is 9 each. The cartel instead produces total output $Q_m=4.5$, at price 5.5. An equal split gives each firm $q_i=2.25$ and profit $10.125$.

Now hold one firm's output at 2.25. The other firm's best response is $(9-2.25)/2=3.375$. Its profit rises from $10.125$ to $11.390625$, so it has a reason to break the agreement.

##### Example · Cournot with an inactive firm

Keep $a=10$ and set $(c_1,c_2)=(1,6)$. Solving the interior equations gives $q_1=14/3$ and $q_2=-1/3$. The second output violates nonnegativity.

Try the boundary $q_2=0$. Firm 1's best response is $9/2$. Against that output, firm 2's entry derivative is $10-6-9/2=-1/2$, so it prefers to stay out.

Firm 1, by contrast, would want to enter if firm 2 were alone and producing 2. Firm 1 would also enter if both outputs were zero. The unique pure NE is $(9/2,0)$, with price $11/2$ and profits $(81/4,0)$.

##### Example · Potential for the untruncated Cournot model

For the **untruncated** Cournot price $P=a-q_1-q_2$, a product candidate $\Phi_{\mathrm{prod}}=q_1q_2(a-c-q_1-q_2)$ changes by $q_j\Delta u_i$ on firm $i$'s unilateral move. It preserves signs when $q_j>0$. At zero rival output it stays flat even if firm $i$ can profit by producing.

An exact potential on the nonnegative output domain of that untruncated model is

$$
\Phi=(a-c)(q_1+q_2)-q_1^2-q_2^2-q_1q_2.
$$

Hold $q_j$ fixed. The terms involving $q_i$ are exactly firm $i$'s payoff. Terms involving only $q_j$ cancel when firm $i$ deviates.

#### Bertrand with identical goods

Both firms can serve the entire market. Market demand at price $p$ is $D(p)=\max\{a-p,0\}$. Compare firm $i$'s price with the rival's.

- If $p_i<p_j$, firm $i$ sells all demand at its price.
- If $p_i=p_j$, firm $i$ sells half of demand.
- If $p_i>p_j$, firm $i$ sells nothing.

Its profit is sales times the margin $p_i-c$.

With equal costs $c<a$ and continuous nonnegative prices, the unique pure equilibrium is $(c,c)$. Increasing price loses demand. Cutting below cost gives a negative margin. Both deviations give at most the equilibrium profit of zero.

To exclude other pairs, look at the lowest price and identify a profitable deviation.

- **Below cost.** The low-price seller can withdraw by pricing high.
- **Above cost and below the demand cutoff.** A losing firm can undercut profitably. At a tie, one seller can cut slightly and capture the whole market.
- **At or above the demand cutoff.** Either firm can enter below the cutoff at a positive margin.
- **Exactly one firm charges $c$.** That firm can raise its price slightly while remaining cheaper than its rival.

Matching a rival's price can cut your sales from the whole market to half. If prices come in fixed steps, look for the best allowed price below the rival's. With continuous prices, a firm may earn more by moving ever closer to the rival's price without reaching it.

##### Example · Bertrand with unequal costs on a price grid

Let demand be $D(p)=\max\{4-p,0\}$, costs $(c_1,c_2)=(1,2)$, and prices move in $0.01$ steps. Fix firm 2's price at $p_2=2$. Firm 1 has three options.

- If it undercuts, it earns $(p_1-1)(4-p_1)$. That expression rises up to a price of 2.5, so the best allowed price below 2 is 1.99. Profit is 1.9899.
- If it matches at 2, its profit is 1.
- If it charges more than 2, its profit is zero.

Against 1.99, firm 2 would have to price below its own cost to win or share demand. Price 2 sells nothing and gives zero. Thus $(1.99,2)$ is a pure NE.

With continuous prices and the rival fixed at 2, firm 1 can approach profit 2 by pricing ever closer to 2 from below. At a tie its profit falls to 1. The supremum is unattained, which explains why this grid argument changes in the continuous game.

#### Bertrand with differentiated goods

Suppose sales are $q_i=\max\{a-p_i+bp_j,0\}$, with $0\leq b<2$ and $a>c\geq0$. Demand falls with a firm's own price and grows with its rival's price when $b>0$. There is no jump at a price tie.

On the positive-demand branch, differentiate $\pi_i=(p_i-c)(a-p_i+bp_j)$ with respect to $p_i$. The derivative is $a+c+bp_j-2p_i$, and the second derivative is $-2$. Setting the derivative to zero gives $BR_i(p_j)=(a+c+bp_j)/2$.

At that price, both demand and the margin are positive, so selling beats sitting out. Solve the two best response equations together to get the common equilibrium price $(a+c)/(2-b)$.

##### Example · Bertrand with differentiated products

With $a=10$, common cost $c=1$, and cross-price coefficient $b=1/2$, the price formula from §7 gives each firm $p_i=22/3$. Substituting into demand gives $q_i=19/3$. The margin is also $19/3$, so each profit is $361/9$.

#### Hotelling location game

With uniform customers on a street of length $L$, equally priced vendors at positions $x<y$ split the market at the midpoint $(x+y)/2$. The left vendor's share is $(x+y)/(2L)$ and the right vendor gets the rest. If they share a location, each serves half.

To check a deviation, compare the market share from three types of relocation.

- Move toward the other vendor and stay on the same side.
- Share the other vendor's location and split demand.
- Cross to the other side and serve customers on that side of the new midpoint.

Which moves are feasible depends on the location grid. How many customers each move attracts depends on their distribution.

##### Example · Hotelling on a street grid

Take $L=100$ and positions $0,\ldots,100$. At $(22,35)$, the left vendor serves $28.5\%$. By moving to 36 it serves the customers to the right of midpoint 35.5, a share of $64.5\%$.

At $(50,50)$, moving would drop either vendor's share below half. Every other pair leaves someone a better location.

- If the vendors are at least two grid steps apart, the left vendor can move one step right and pick up more customers without crossing.
- If they are adjacent, the vendor with less than half can join the other vendor and get half.
- If they share a spot away from 50, either vendor can step toward the longer side and get more than half.

So $(50,50)$ is the only pure NE.

### 8. Shared resources, routing, and social cost

#### Commons

Think of farmers sharing a pasture. Farmer $i$ puts $g_i$ goats on it, for a total of $G=\sum_i g_i$ goats. Each goat brings in $v(G)$ and costs $c$, so farmer $i$ earns $u_i=g_i[v(G)-c]$.

Write $v'(G)$ for how the value per goat changes as the pasture gets more crowded. One more goat brings in $v(G)-c$. It also adds a crowding term of $g_i v'(G)$ to the farmer's marginal payoff. This term is negative when $v'(G)<0$. A planner counts the crowding effect on all $G$ goats. At interior optima the conditions are

$$
\begin{aligned}
v(G)-c+g_i v'(G)&=0 &&\text{for a private best response},\\
v(G)-c+Gv'(G)&=0 &&\text{for the planner optimizing total welfare}.
\end{aligned}
$$

If $v'<0$ and $v''\leq0$ on the relevant range, the objectives are concave. For identical users, subtract the first-order conditions of two active users. Their quantities must be equal. An inactive user would have a positive entry derivative $v(G)-c$ whenever another user is at an interior best response. With $n$ active users, substitute $g_i=G/n$ into the private condition.

For $n>1$ and interior solutions, private equilibrium total $G^*$ exceeds the social optimum $G_m$. At the planner's solution an individual still wants to increase use because they bear only part of the additional crowding.

![Per-unit value curve with the social optimum to the left of the equilibrium total.](<Lesson 8 - Applications of Nash equilibrium, duopolies and commons/Pics/gth2006-p22-commons-private-social-use.png>)

*Figure 13. The filled marker is the planner's total $G_m$ and the outlined marker is equilibrium use $G^*$. The curve is per-unit value $v(G)$, and the two totals are determined by the marginal conditions above. Source: Gth2006.pdf, PDF p. 22.*

##### Example · Commons with four users

Set $v(G)=13-G^2$, $c=1$, and $n=4$. The symmetric private condition is $12-\tfrac32G^2=0$, so $G^*=2\sqrt2$. Each user chooses $G^*/4$ and earns $2\sqrt2$.

The planner solves $12-3G^2=0$, giving $G_m=2$. An equal allocation there gives everyone 4 and total welfare 16. At that allocation a user's private derivative is $12-4-2(1/2)(2)=6$, so that user wants to increase use.

#### Nonatomic routing

In **nonatomic routing**, one person's route change has a negligible effect on link loads. Each person therefore chooses a route based on the travel times they see. At a **Wardrop equilibrium**, all routes in use for the same trip tie for shortest travel time. An unused route may tie too, or it may take longer.

Let $e$ index links, $x_e$ be the flow on link $e$, and $\ell_e(x_e)$ be its latency per user. The planner minimizes

$$
C=\sum_e x_e\ell_e(x_e).
$$

For a differentiable latency, the marginal total cost of additional flow on link $e$ is $\ell_e(x_e)+x_e\ell_e'(x_e)$. The extra term accounts for the delay imposed on other users. For unit total demand, average latency equals total cost.

#### Price of anarchy and stability

Let $K$ be the cost society wants to minimize, and let $K_{\mathrm{opt}}>0$ be the smallest feasible cost.

- The **price of anarchy** (PoA) divides the worst equilibrium cost by $K_{\mathrm{opt}}$.
- The **price of stability** (PoS) divides the best equilibrium cost by the same number.

State whose costs count and which equilibria you are comparing.

For nonatomic routing with fixed demand and nonnegative affine latencies $\ell_e(x)=a_e x+b_e$, where $a_e$ is the slope and $b_e$ the intercept, the course's worst-case PoA bound is $4/3$. Pigou's network attains it. Nonlinear latency models can have larger ratios.

##### Example · Social cost in the prisoner's dilemma

Use total payments as the social cost in the prisoner's dilemma from §3. If both pay one themselves, the total is 2. The unique equilibrium costs 40, so both the price of anarchy and the price of stability equal $40/2=20$.

##### Example · Pigou's two routes

One unit of traffic can take either of two routes. The first takes time $x$, where $x$ is the amount of traffic on it. The second always takes time 1. Whenever $x<1$, anyone on the second route would rather switch. At $x=1$ the routes tie, with all traffic on the first and total cost 1.

The planner minimizes $C(x)=x^2+1-x$ on $[0,1]$. The derivative $2x-1$ gives $x=1/2$, with cost $3/4$. The PoA is $4/3$.

![Pigou network at the social optimum with half the traffic on each route.](<Lesson 8 - Applications of Nash equilibrium, duopolies and commons/Pics/gth2006-p26-pigou-optimal-split.png>)

*Figure 14. At the optimal split, half the traffic experiences latency $1/2$ and half experiences latency 1. Source: Gth2006.pdf, PDF p. 26.*

**Variant.** Replace latency $x$ by $x^\alpha$, where $\alpha>1$. The equilibrium is still $x=1$. The planner minimizes $x^{\alpha+1}+1-x$, so $x^{\mathrm{opt}}=(\alpha+1)^{-1/\alpha}$. This tends to 1 as $\alpha$ grows, and the optimal total cost tends to zero. The PoA can therefore grow without bound in this family.

##### Example · Braess's paradox

One unit travels from source $s$ to destination $d$. Before the extra link, the upper path has a link whose latency equals its flow, then a link with constant latency 1. The lower path has these in the opposite order. The equal split costs $3/2$ and is both an equilibrium and optimal.

![Braess network before and after the addition of a directed zero-latency link.](<Lesson 8 - Applications of Nash equilibrium, duopolies and commons/Pics/gth2006-p28-braess-before-after.png>)

*Figure 15. The added link $r_1\to r_2$ connects the middle vertices. Each "cost = x" label refers to the flow on that particular link. Source: Gth2006.pdf, PDF p. 28.*

After adding the link, let $u,l,z$ be flows on the upper, lower, and new central routes, with $u+l+z=1$. The variable links carry $1-l$ and $1-u$. The route costs are $2-l$, $2-u$, and $2-l-u$.

If $u>0$, the central route is quicker than the upper route. If $l>0$, it is quicker than the lower route. So everyone uses the central route at equilibrium, at total cost 2.

For the planner, fix the central flow $z$. The loads of the two variable links add up to $1+z$. The sum of their squared costs is smallest when their loads are equal. Adding the constant links gives a total cost of at least $(1+z)^2/2+1-z=3/2+z^2/2$. The old equal split, with $z=0$, attains $3/2$. The shortcut raises the PoA to $4/3$.

### 9. Zero-sum games and security levels

In a two-player **zero-sum** game, one player's gain equals the other's loss. Write $A_{ij}$ for the row player's payoff at row $i$, column $j$. Payoffs are $(A_{ij},-A_{ij})$. Thus the row player maximizes the displayed matrix and the column player minimizes it.

A row's security level is its smallest entry, because the column player could select that entry. A column's upper bound on the row payoff is its largest entry. The pure security bounds, both in row payoff units, are

$$
\underline v=\max_i\min_j A_{ij},
\qquad
\overline v=\min_j\max_i A_{ij}.
$$

Compare the two pure security bounds.

- **Equal bounds.** A maximizing row and a minimizing column intersect at a **saddle point**.
- **A gap.** There is no pure saddle point. Use mixed strategies to find the value.

For a finite two-player zero-sum game, the minimax theorem gives

$$
v=\max_p\min_j (p^\mathsf{T}A)_j=\min_q\max_i (Aq)_i.
$$

Here $p$ is the row player's probability vector and $q$ is the column player's. Both expressions refer to the row player's payoff.

- $(p^\mathsf{T}A)_j$ is the payoff from mixing according to $p$ against pure column $j$.
- $(Aq)_i$ is the payoff from choosing pure row $i$ against the mixture $q$.

To verify $v$, find a $p$ guaranteeing at least $v$ against every pure column and a $q$ holding every pure row to at most $v$. These guarantees extend to mixed deviations by averaging. Equilibrium utilities are $(v,-v)$.

#### Example · Security levels in odds and evens

Return to the game in §4 with a transfer of 4. In Odd's payoff matrix, both row minima are $-4$ and both column maxima are $4$. The pure bounds differ, so there is no pure saddle point.

A fair row mixture gives Odd 0 against either column. A fair column mixture also holds Odd to 0 against either row. The two guarantees meet at the mixed value $v=0$.

## Part II · Handbook practice

The first page number is printed in the book. The second is what the viewer shows in the full handbook PDF. In the static extract, the viewer page matches the printed number for Exercises 1.4 and 2.1.

| Exercise | Printed / full PDF | Task |
|---|---|---|
| 1.4 · Choosing a supervisor | 14–15 / 20–21 | Build the game, find all equilibria, and check unused actions. |
| 2.1 · Playing numbered cards | 32–33 / 38–39 | Build a one-matrix representation and find all equilibria and security levels. |
| 4.1 · Internship applications | 71–72 / 77–78 | Average over hiring outcomes and solve the resulting matrix game. |

### 1.4 · Choosing a supervisor

Against choices $X,Y,Z$, supervisor $Y$ gives either player $(60,42,60)$ and $X$ gives $(28,40,40)$. Delete $X$ by strict dominance. The reduced table in $Y,Z$ order has payoff pairs $(42,42),(60,50),(50,60),(35,35)$. The pure NE are $(Y,Z)$ and $(Z,Y)$.

With $p$ the opponent's probability of $Y$, compare $60-18p$ against $35+15p$. Indifference for each player gives $p=25/33$. Each earns $510/11>40$, so unused $X$ cannot improve the payoff. The two pure NE and this fully mixed equilibrium of the reduced game exhaust the original game's equilibria.

### 2.1 · Playing numbered cards

With row card choices $9,6,2$ and column card choices $9,8,2$, row player Coral's payoff matrix has rows $(9,1,7)$, $(-3,-2,4)$, and $(-7,-6,2)$. Column player Dwayne gets the negatives. Coral's 9 strictly dominates the other rows, and Dwayne uniquely minimizes Coral's payoff with 8 against 9. Thus $(9,8)$ is the unique NE.

The row minima are $(1,-3,-7)$ and the column maxima are $(9,1,7)$. The pure bounds meet at 1 for Coral, giving security level $-1$ in Dwayne's own payoff units.

### 4.1 · Internship applications

When both apply to the same company, the probabilities of neither, only Luca, only Marco, and both being hired are $0.4,0.4,0.1,0.1$. At company A, shared success pays 200 each and solo success pays 100. Thus $(A,A)$ yields $(60,30)$ in Luca, Marco order.

The complete table is $(60,30),(50,55),(55,50),(66,33)$ in row order. Luca wants to match, Marco wants to differ, and there is no pure NE. Let $p$ be Luca's probability of A and $q$ Marco's. Luca is indifferent when $50+10q=66-11q$. Marco is indifferent when $50-20p=33+22p$. This gives the unique mixed profile $(p,q)=(17/42,16/21)$, since best responses to pure choices are strict.

## Part III · Exam reference

| Question asks for… | Check |
|---|---|
| Best decision under uncertainty | Average utility over chance. If information arrives before the choice, maximize within each observed state. |
| All pure NE | Mark all conditional payoff maxima for each player, including ties. |
| All mixed NE | Equalize supported payoffs, check feasibility and unused actions, then examine smaller supports. |
| Zero-sum value | Try pure row minima and column maxima, then verify both mixed guarantees if needed. |
| Cournot | Fix rival output. Check $BR_i=\max\{0,(a-c_i-q_j)/2\}$ for positive costs and truncated linear price. |
| Bertrand | Compare full demand, tie demand, and zero demand. Use the actual demand model. |
| Private versus social cost | For routing, distinguish $\ell_e(x_e)$ from $x_e\ell_e(x_e)$. For commons, distinguish $g_i$ from $G$. |
| Potential or approximate equilibrium | Check the mover's payoff change for potential. Check each player's largest deviation gain for approximate NE. |
| Voting rule or manipulation | Weight ballot groups and track the rule. Evaluate a changed report using the voter's true ranking. |

On the exam, show how you got from the setup to your answer.

1. State who chooses what and define your notation.
2. Show the conditions that identify the equilibrium or optimum candidates.
3. Report the choices or probabilities, then the resulting payoffs.

When asked for all solutions, also explain why the other supports, price branches, or output boundaries fail.

### Sources

- Theory §§1–2 and decision examples. [Lesson 1](<Lesson 1 - Course introduction, pre-requisites, single-person decision problem/1. Introduction, preferences and decision problems.md>) · [Lesson 2](<Lesson 2 - Lotteries, expected utility/2. Lotteries, expected utility and decisions under uncertainty.md>) · [Lecture 2 information tree](<Lesson 2 - Lotteries, expected utility/Gth2002.pdf#page=34>)
- Theory §§3–4 and the equilibrium examples. [Lesson 3](<Lesson 3 - Static games, Pareto efficiency and dominance/3. Static games, Pareto efficiency and dominance.md>) · [Lesson 4](<Lesson 4 - Best response, beliefs and Nash equilibrium/4. Best responses, beliefs and Nash equilibrium.md>) · [Lesson 5](<Lesson 5 - Mixed strategies and Nash theorem/5. Mixed strategies and Nash theorem.md>)
- Voting, potential games, and computation. [Lesson 6](<Lesson 6 - Utility functions, preferences and constitutions/6. Utility functions, preferences and constitutions.md>) · [Lesson 7](<Lesson 7 - Nash theorem, potential games and PPAD/7. Nash theorem, potential games and PPAD.md>)
- Markets, commons, and routing. [Lesson 8](<Lesson 8 - Applications of Nash equilibrium, duopolies and commons/8. Applications of Nash equilibrium, duopolies and commons.md>)
- Zero-sum theory and selected exercises. [Static handbook extract](<1. Static Games - Handbook exercises.pdf>) · [Full handbook](<../Game Theory. A Handbook of Problems and Excercises.pdf>)
