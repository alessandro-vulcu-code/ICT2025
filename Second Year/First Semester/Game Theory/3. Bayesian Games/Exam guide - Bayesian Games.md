# Bayesian Games exam guide

## Part I · Theory with worked examples

| If the question gives you… | Start here |
|---|---|
| A common prior, private observations, or correlated types | §1 · Types and beliefs |
| Simultaneous moves after a private draw | §2 · Bayesian Nash equilibrium |
| A continuous private value, a cutoff, or a firm with unknown costs | §3 · Cutoffs and Bayesian Cournot |
| Entry, an unreached decision, or a proposed threat | §4 · Dynamic games and PBE |
| An informed sender and a responding receiver | §5 · Signaling |
| A possibly committed player or a tough negotiator | §6 · Reputation and bargaining |
| A costless message from a biased adviser | §7 · Cheap talk |

The written exam has three exercises in 75 minutes and allows printed material. Part II gives handbook practice and Part III gives a quick reference.

### 1. Types, actions, and beliefs

In a Bayesian game, a player has private information that can change how people play. A **type** records what that player privately knows, such as a production cost, a taste, or a signal about a shared state. The **common prior** is the joint probability distribution over those types.

In the Harsanyi construction, Nature draws the types before anyone makes a choice. Each player learns their own type. Play then proceeds in the order specified by the game. On the tree, join nodes that look identical to the person making the decision. Everyone can know the distribution while remaining unable to see which branch Nature selected.

| Symbol | Meaning |
|---|---|
| $T_i$, $t_i$ | Player $i$'s possible types and their realized type. |
| $t=(t_i,t_{-i})$ | The full type profile, with $t_{-i}$ denoting everyone else's types. |
| $\phi(t)$ | The common prior probability of the full profile. |
| $A_i$, $a_i$ | Player $i$'s action set and one possible action. |
| $s_i(t_i)$ | The action prescribed by player $i$'s plan at type $t_i$. |
| $u_i(a_i,a_{-i};t)$ | Payoff to $i$ from the action profile $(a_i,a_{-i})$ and type profile $t$. |

In a **private-values** model, once the actions are fixed, $i$'s own payoff depends on their own type alone. In an interdependent-values model it can depend directly on others' types too. In either model those types can change opponents' actions and therefore matter to $i$'s decision.

#### Condition before you calculate

When player $i$ knows $t_i$, the relevant probability of opponents' types is

$$
\phi_i(t_{-i}\mid t_i)
=\frac{\phi(t_i,t_{-i})}{\sum_{\hat t_{-i}}\phi(t_i,\hat t_{-i})}
\quad\text{if }\Pr(t_i)>0.
$$

The symbol $\hat t_{-i}$ runs over the possible profiles of everyone else's types. Keep the states that match your type and divide their probabilities by the total probability of those states. With independent types the conditional distribution of others equals their unconditional distribution. With correlated types the two can differ.

**Lecture example.** Exactly one of two players is assigned Odd and the other Even, with either assignment initially equally likely. Learning you are Odd makes the probability that the other player is Even equal to one. The prior probability $1/2$ is the wrong weight for a decision made after you learn your role. Conditional independence is also different from unconditional independence. Two signals can be independent given a shared state while remaining correlated when that state is hidden.

### 2. Static Bayesian Nash equilibrium

In a static game, the players choose without seeing one another's actions. A **pure strategy** is the complete map $s_i:T_i\to A_i$. If types have different feasible actions, the prescription for each type must lie in its own feasible set. A **mixed strategy** randomizes over complete plans. Even a player who never flips a coin can be hard to predict if you don't know their type.

A **Bayesian Nash equilibrium** (BNE) requires a best response at every type that can occur. To test a pure candidate, hold the other players' plans fixed. For each type $t_i$ of each player, compare all allowed $a_i$ using

$$
U_i(a_i\mid t_i;s_{-i})
=\sum_{t_{-i}}\phi_i(t_{-i}\mid t_i)\,
u_i\bigl(a_i,s_{-i}(t_{-i});t_i,t_{-i}\bigr).
$$

For continuous types, integrate over their conditional distribution. Ties are allowed. If a type mixes, each action in the mix must earn the highest expected payoff. An unused action can tie that payoff.

You can also build a normal form of complete plans. For each cell, apply both plans in each type state and average the resulting payoff pairs using the joint prior. This is an **ex ante** calculation, before types are drawn. A type-by-type test is **interim**, after a player knows their own type. In a simultaneous game, you can change what your plan does at just one type. If that type can occur and the change helps it, the plan's average payoff rises too. That is why the two tests agree.

#### Example · Chicken with private punishments

In Lesson 19, both drivers choose to steer ($C$) or drive straight ($D$). Steering pays zero. A lone driver gets $8$. If both drive, a driver with lenient parents ($L$) earns $4$ and one with hard parents ($H$) earns $-12$. Types are independent and equally likely. The plan $DC$ lists actions in the order $(L,H)$.

![Chicken tree with four type pairs and information sets grouping what each driver knows.](<Lesson 19 - Bayesian Nash equilibrium and applications/Pics/gth2015-p04-chicken-tree.png>)

*Figure 1. Each player sees their own type. The second player drawn on the tree cannot observe the first player's action, so the decisions are strategically simultaneous. Source: Gth2015.pdf, PDF p. 4.*

Let $r$ be the chance the opponent drives. The lenient type earns $8(1-r)+4r>0$ from $D$, so always drives. This implies $r\ge1/2$. The hard type's return to $D$ is $8(1-r)-12r=8-20r\le-2$, so always steers. Thus $(DC,DC)$ is the unique BNE, including mixed plans. The ex ante payoff for each player is $3$: half the time they are lenient and earn $6$ on average, and half the time they steer for zero.

To check the expected-payoff matrix by hand, take the cell $(CD,DC)$. In the order $LL,LH,HL,HH$, the payoff pairs are $(0,8),(0,0),(-12,4),(8,0)$. Their average is $(-1,3)$. This uses the slide's punishment of zero for lenient parents.

**Adaptation.** If the lenient type has probability $\ell$ and types remain independent, $DC$ against $DC$ gives $r=\ell$. The hard type steers when $\ell\ge2/5$, with a tie at equality. For $0<\ell<2/5$, one symmetric BNE has the hard type drive with probability $(2/5-\ell)/(1-\ell)$. Together with lenient types always driving, the overall driving probability is then $2/5$. This makes the hard type indifferent while the lenient type still strictly prefers driving.

#### Example · Voting and the pivotal event

In Lesson 19, each juror earns $1$ for a correct verdict and $0$ for an incorrect one. Conviction takes two guilty votes. Let $G$ mean truly guilty, $I$ innocent, and $\Pr(G)=q>1/2$. Each juror gets a private signal $t_G$ or $t_I$ with symmetric accuracy $p>1/2$. The signals are independent **conditional on the state**.

For a sole juror the decision is whether their posterior exceeds $1/2$. After an innocent signal it is

$$
\Pr(G\mid t_I)=\frac{q(1-p)}{q(1-p)+(1-q)p}.
$$

That juror prefers acquittal after $t_I$ exactly when $p>q$. With two jurors, only cases in which the other votes to convict make your vote matter. If the other juror follows their signal, that pivotal event means they received $t_G$.

- With your own $t_G$, the pivotal posterior is $qp^2/[qp^2+(1-q)(1-p)^2]>1/2$.
- With your own $t_I$, opposite signals have the same likelihood in either state, so the pivotal posterior is the prior $q>1/2$.

Thus always convicting is the strict best response to a juror who follows their signal. Symmetric signal following fails even when $p>q$. If the other always convicts, the sole-juror test applies. So both always convicting is a BNE for $p\le q$, whereas for $p>q$ either asymmetric profile with one always convicting and the other following their signal is a BNE. Both always acquitting is also an equilibrium: no single vote changes the verdict. Before comparing votes, ask what you learn from the fact that your vote matters.

#### Example · Matching operating systems

*Lesson 23, Exercise 1, adapted as a worked example.* Two interns choose Mac or Windows simultaneously. Each knows their favorite. Favorites are independent, with Mac probability $p$. A favorite gives $1$ and matching the other person's choice adds $2$.

Assume the other intern follows their type. A Mac type compares $1+2p$ from Mac with $2(1-p)$ from Windows, so following their type requires $p\ge1/4$. A Windows type compares $1+2(1-p)$ from Windows with $2p$ from Mac, so following requires $p\le3/4$. Both conditions must hold, giving $p\in[1/4,3/4]$ with ties allowed.

### 3. Continuous types, cutoff strategies, and Bayesian Cournot

A **cutoff strategy** uses different actions on the two sides of a threshold. Subtract one action's expected payoff from the other's. Find the type for which that difference is zero, then see which way the inequality goes on each side. Use the actual type distribution to convert the threshold into an action probability. Check that the threshold lies inside the possible type range. Outside it, the best response can be a constant action.

#### Example · Battle of the Sexes and the interpretation of mixing

In the original simultaneous game, Ann and Brian choose romance $R$ or science fiction $S$. Matching at $R$ gives $(2,1)$, matching at $S$ gives $(1,2)$, and a mismatch pays zero. The two matching profiles are pure NE. In the mixed NE, Brian plays $R$ with probability $1/3$ so Ann is indifferent, and Ann plays $R$ with probability $2/3$ so Brian is indifferent.

In the lecture's Bayesian version, Ann receives a private bonus $c$ at $(R,R)$ and Brian receives a private bonus $d$ at $(S,S)$. The bonuses are independent and uniform on $[0,x]$, where $x>0$. Ann chooses $R$ above cutoff $C$ and Brian chooses $S$ above cutoff $D$.

![Battle of the Sexes payoff matrix with private bonuses on the two coordinated outcomes.](<Lesson 18 - Introduction to Bayesian games, types and equivalence with dynamic games/Pics/gth2014-p33-battle-of-the-sexes-with-types.png>)

*Figure 2. Ann observes only $c$, and Brian observes only $d$. Source: Gth2014.pdf, PDF p. 33.*

- Ann compares $(2+c)D/x$ from $R$ with $1-D/x$ from $S$. Her cutoff solves $D(C+3)=x$.
- Brian compares $(2+d)C/x$ from $S$ with $1-C/x$ from $R$. His cutoff solves $C(D+3)=x$.

The two equations give $C=D$ and $C^2+3C=x$. The positive root $C=(\sqrt{9+4x}-3)/2$ satisfies $0<C<x$. Each payoff difference increases with that player's bonus, so the plans prescribe the right action on either side. Since $C/x=1/(C+3)\to1/3$ as $x\to0$, the aggregate probabilities of $R$ approach $(2/3,1/3)$. Pure choices based on private types can therefore reproduce the probabilities of a mixed equilibrium in the limit.

**Variant with one private type.** In Lesson 23, Exercise 4, only the row player has a private favorite. Ania prefers $R$ with probability $p$, and Bruno always prefers $S$. Let $q$ be Bruno's probability of $R$. Ania's romance type chooses $R$ above $q=1/3$, and her science-fiction type chooses $R$ above $q=2/3$. Bruno mixes only if Ania's overall probability of $R$ is $2/3$.

- If $0<p<2/3$, this requires $q=2/3$. The romance type plays $R$ and the other type plays $R$ with probability $(2/3-p)/(1-p)$.
- If $2/3<p<1$, this requires $q=1/3$. The romance type plays $R$ with probability $2/(3p)$ and the other type plays $S$.
- At $p=2/3$, following the favorite gives the required aggregate probability for every $q$ in $[1/3,2/3]$.

Both pooling coordination outcomes, all $R$ or all $S$, are also BNE. If you get a mixing probability outside $[0,1]$, revisit which type can be indifferent.

#### Example · Joint effort with private values

In Lesson 21–22, two students privately observe independent uniform types $t_i\in[0,1]$. A successful project is worth $t_i^2$ to student $i$. One person's effort suffices. Effort costs $c>0$.

If the other student shirks with probability $q_j$, effort gives $t_i^2-c$, while shirking gives $(1-q_j)t_i^2$. The gain from effort is $q_jt_i^2-c$. With a uniform distribution, an interior cutoff $q_i$ is also the probability of shirking. The two equations are $q_i^2q_j=c=q_j^2q_i$. For $0<c<1$, they give $q_i=q_j=c^{1/3}$.

Check the boundaries. Effort cannot be optimal for all types at positive cost. If one student never works, the other uses cutoff $\sqrt c$, and the first would then choose cutoff $c^{1/4}<1$. So neither is always inactive for $0<c<1$. For $c\ge1$, effort has probability zero, with a possible tie for $t_i=1$ at $c=1$.

#### Extension · Cournot with an unknown rival cost

*Original worked extension of the linear quantity model in Dynamic Games, Lesson 16.* Firms choose quantities simultaneously. Firm 1 has unit cost $c_1=2$. Firm 2 privately knows whether its unit cost is $c_L=2$ or $c_H=6$, each with probability $1/2$. The price is $10-q_1-q_2$, with no price floor in this model.

Firm 2's complete plan gives $q_L,q_H$, the output for each cost type. A type with cost $c_t$ earns $q_t(10-c_t-q_t-q_1)$. Differentiating and checking zero gives

$$
q_t=\max\{0,(10-c_t-q_1)/2\},\qquad
q_1=\max\{0,(8-\mathbb E[q_2])/2\}.
$$

The second equation follows by maximizing firm 1's expected profit with its rival's **whole plan fixed**. Because price is linear, $\mathbb E[q_2]=(q_L+q_H)/2$ is enough for that calculation.

- With both types active, $\mathbb E[q_2]=3-q_1/2$. Solving gives $q_1=10/3$, $q_L=7/3$, and $q_H=1/3$. All quantities are admissible.
- Raise $c_H$ to $8$. Treating both types as active gives $q_1=11/3$, which is above the high type's entry threshold $10-c_H=2$. Set $q_H=0$ and use $\mathbb E[q_2]=(8-q_1)/4$. This gives $q_1=24/7$, $q_L=16/7$, and $q_H=0$. The high type's entry derivative is $2-24/7<0$, as required.

In either case, verify the quantity constraint type by type. The high-cost firm's output can be zero even while the low-cost type produces.

### 4. Dynamic Bayesian games, subgames, and PBE

For a dynamic game, a plan gives an action at every information set. The normal-form Nash test evaluates the plans from the start of the game. A threat can survive that test when nobody calls the player's bluff.

A proper subgame begins at a node that can stand on its own and includes every successor without cutting an information set. Subgame perfection (SPE) requires a Nash equilibrium in the whole game and in every proper subgame. If the receiver cannot identify their node, the receiver's decision may belong to a larger information set that no individual node can start. In that case, test the receiver's choice using their beliefs at the joined nodes.

#### Example · Who knows the type in an entry game?

In Lessons 18–19, the entrant chooses enter ($E$) or stay out ($O$). After entry, the incumbent chooses accept ($A$) or fight ($F$). In the known-type game, the entrant earns $0$ outside, $1$ if accepted and $-1$ if fought. The incumbent earns $2,1,-1$ in those same cases. Backward induction gives $(E,A)$. The Nash profile $(O,F)$ is possible because fighting would deter entry, but after entry the incumbent would rather accept.

Now give the incumbent a private type. The normal type, with probability $p$, prefers acceptance. The other type earns $2$ from fighting and prefers it to acceptance. The entrant chooses without seeing the type, and the incumbent knows it when responding.

![Entry tree with two incumbent types and a single information set for the entrant.](<Lesson 18 - Introduction to Bayesian games, types and equivalence with dynamic games/Pics/gth2014-p09-entry-tree-with-types.png>)

*Figure 3. The incumbent's two post-entry decisions are separate. The entrant's two decision nodes are joined. Source: Gth2014.pdf, PDF p. 9.*

The incumbent's plan lists responses in normal, other order. Its credible plan is $AF$. Then entry earns $p-(1-p)=2p-1$. The entrant enters if $p>1/2$, stays out if $p<1/2$, and ties at equality. At $p=2/3$, the expected-payoff cell $(E,AF)$ is $(1/3,4/3)$ in entrant, incumbent order. The pure normal-form equilibria are $(E,AF),(O,FA),(O,FF)$, but only $(E,AF)$ is an SPE. The last two plans ask the normal incumbent to fight in a subgame it can identify.

In the second lecture version, the **entrant** privately knows the type, Competitive ($C$) or Weak ($W$). Both types earn $0$ outside. If accepted they earn $1$ and $-1$, respectively. If fought they earn $-1$ and $-2$. Upon entry, the incumbent earns $1$ from accepting either type, and $-1$ or $0$ from fighting a Competitive or Weak entrant.

![One incumbent information set joins Competitive and Weak entry.](<Lesson 19 - Bayesian Nash equilibrium and applications/Pics/gth2015-p33-entrant-types-and-beliefs.png>)

*Figure 4. The incumbent observes entry, without observing the entrant's type. Neither of its decision nodes alone can start a subgame. Source: Gth2015.pdf, PDF p. 33.*

At prior $p=\Pr(C)=1/2$, the pure BNE are $(EO,A)$ and $(OO,F)$, with the entrant's responses ordered $(C,W)$. Both are SPE because there are no proper subgames. The second uses a threat that does not survive the belief-based test below.

#### How to check perfect Bayesian equilibrium

A **perfect Bayesian equilibrium** (PBE) specifies a strategy profile and a belief distribution at every information set. An information set is **on path** if Nature and the specified strategies reach it with positive probability.

- **Belief consistency on path.** For a reached set, take its nodes' probabilities under the profile and divide by the probability of reaching the set.
- **Off-path beliefs under weak PBE.** If the set is unreached, Bayes' rule gives no conditional probability. Choose a probability distribution over the nodes in that set, or find the range supporting the prescribed response. A singleton has belief one even off path.
- **Sequential rationality.** At every information set, check the best continuation given those beliefs and the other players' strategies. Then check each informed type's incentive to reach a different set, using the response prescribed there.

**Return to the informed entrant.** Write $q_C,q_W$ for the probabilities of entry by the two types. If entry occurs with positive probability, the incumbent's posterior is

$$
\mu=\Pr(C\mid E)=\frac{p q_C}{p q_C+(1-p)q_W}.
$$

With $EO$, entry identifies the Competitive type, so $\mu=1$. The incumbent accepts, the Competitive type gets $1$ by entering, and the Weak type prefers staying out to earning $-1$. With $OO$, entry is off path and the formula has a zero denominator. Even so, fighting earns $-\mu\le0$ under every belief, while accepting earns $1$. Thus no off-path belief can make $(OO,F)$ a PBE.

#### Example · Weak PBE versus sequential equilibrium

In Lesson 19, Nature chooses between two equally likely branches. Player 1 sees neither and chooses $U$ (end) or $D$ (continue). After $D$, player 2 also cannot tell the branches apart. Player 2 earns $2$ from $L$ in either branch, and $3$ or $0$ from $R$. Player 1 gets $1$ from $U$, $2$ from $(D,L)$, and $0$ from $(D,R)$.

![Two hidden branches, with a shared information set for each player.](<Lesson 19 - Bayesian Nash equilibrium and applications/Pics/gth2015-p39-off-path-beliefs.png>)

*Figure 5. Player 1 has one information set, so any positive probability of $D$ is the same in both branches. Source: Gth2015.pdf, PDF p. 39.*

If $D$ occurs, the posterior on the branch paying $3$ is $1/2$, and player 2 chooses $L$ because $2>3/2$. This gives the PBE $(D,L)$. If player 1 always chooses $U$, weak PBE can put off-path probability $\mu\ge2/3$ on the branch paying $3$. Then $R$ is optimal and deters $D$.

A **sequential equilibrium** requires beliefs to be limits of Bayes beliefs under completely mixed profiles approaching the proposed strategies. Every available action is taken with positive probability in those profiles. Here any small probability of $D$ is the same in both branches, keeping the conditional belief at $1/2$. That rules out $(U,R)$ as a sequential equilibrium. Here, a small chance of reaching the receiver's decision fixes a belief that weak PBE would leave open.

### 5. Signaling games

The informed player, the **sender**, learns their type and chooses a signal. The **receiver** sees the signal and responds. A sender's plan lists signals by type. A receiver's plan lists responses by observation, including observations off the path.

| Symbol | Meaning |
|---|---|
| $H,L$ | Two example sender types. The meaning of the labels depends on the exercise. |
| $p=\Pr(H)$ | Prior probability of type $H$. |
| $s_H(m),s_L(m)$ | Chances that each type sends message $m$. |
| $\mu_m$ | Posterior probability of $H$ after observing $m$. |

For a reached $m$, compute

$$
\mu_m=\frac{p\,s_H(m)}{p\,s_H(m)+(1-p)s_L(m)}.
$$

Start by asking which types use each message.

- **Separating.** Each type uses a different message, so each reached message identifies the type. Check both directions of imitation.
- **Pooling.** All types use the same message, so its posterior is the prior. The unused message requires an off-path response backed by a belief.
- **Semi-separating.** Types use overlapping message distributions that differ. A type that mixes needs to be indifferent. A receiver who mixes after a signal also needs to be indifferent there.

To solve a mixed candidate, use the **receiver's** indifference to solve for the sender's probabilities via Bayes. Use the **sender's** indifference to solve for the receiver's probabilities. Then check that the other type wants to follow the plan and all probabilities lie between zero and one. In these two-stage examples, a verifiable disclosure leads to a singleton receiver node. This differs from a signal that reveals type only because the types choose differently in equilibrium.

#### Example · A coffee for Brian

In Lesson 20, Ann is Jealous ($J$) with probability $4/5$, otherwise Easygoing ($E$). She stays silent ($S$) or criticizes Zöe ($T$). Brian sees the signal and chooses coffee ($C$) or declines ($D$). The receiver's payoff from $C$ is $-3$ against $J$ and $2$ against $E$. Declining pays zero.

![Coffee signaling tree with one receiver information set per signal.](<Lesson 20 - Signaling games/Pics/gth2016-p09-coffee-tree.png>)

*Figure 6. The left wing is Jealous and the right wing is Easygoing. The top receiver information set follows $S$. Source: Gth2016.pdf, PDF p. 9.*

Write $\mu_m=\Pr(J\mid m)$ and $r_m=\Pr(C\mid m)$. Coffee gives Brian $2-5\mu_m$, so he accepts below $\mu_m=2/5$, declines above it, and can mix at equality. Ann's payoffs are

| Type | Silence | Criticism |
|---|---:|---:|
| Jealous | $3-9r_S$ | $1-7r_T$ |
| Easygoing | $3-4r_S$ | $1-2r_T$ |

For pooling, use the prior $4/5$ at the common signal. Brian declines there.

- **Both send $S$.** Ann gets $3$ by following and at most $1$ by switching. Any sequentially rational pair of belief and response after $T$ works.
- **Both send $T$.** Ann gets $1$ by following. The two deviation checks are $3-9r_S\le1$ and $3-4r_S\le1$, so $r_S\ge1/2$. This can be supported by $\mu_S<2/5$ with $r_S=1$, or by $\mu_S=2/5$ with $r_S\in[1/2,1]$.

Neither separating plan works. Brian would decline against $J$ and accept against $E$. Easygoing Ann earns $-1$ whichever message gets accepted, and can switch to the other message to get at least $1$.

For a nonpooling candidate, both signals are reached. If Brian accepted after $T$ with positive probability, then $\mu_T\le2/5$. The reached posteriors average to $4/5$ when weighted by signal probabilities, so $\mu_S>2/5$. Brian would decline after $S$, and both types would prefer $S$. Thus $r_T=0$. If only Easygoing Ann sent $S$, Brian would accept it for sure, and she would switch. Jealous Ann must sometimes send $S$, which requires $r_S\le2/9$. This makes Easygoing Ann strictly prefer $S$. To keep $T$ in use, Jealous Ann must mix, so $r_S=2/9$.

Let $q=\Pr(S\mid J)$. Easygoing Ann always sends $S$. For Brian to mix after silence, solve $4q/(4q+1)=2/5$, which gives $q=1/6$. After $T$, only Jealous Ann can be present, so $\mu_T=1$ and Brian declines. The mix gives Jealous Ann $1$ from either signal and Easygoing Ann $19/9>1$ from silence. Both beliefs are on path.

#### Example · Revealing or hiding evidence

In Lesson 20 and Lesson 23, Exercise 3, a lawyer sees whether the client is innocent ($I$) or guilty ($G$). The prior probability of innocence is $3/5$. Revealing ($R$) makes the type verifiable and costs $1$. Hiding ($H$) leaves the judge to infer the type. The judge earns $1$ for the correct decision.

![Revealing leads to two separate judge decisions, and hiding leads to a shared information set.](<Lesson 20 - Signaling games/Pics/gth2016-p31-lawyer-judge-tree.png>)

*Figure 7. After revelation the judge observes the actual type. The joined nodes appear only after hiding. Source: Gth2016.pdf, PDF p. 31.*

After revelation, the judge acquits innocence and convicts guilt, so the lawyer gets $1$ or $-1$. After hiding, let $\mu=\Pr(I\mid H)$ and $r$ be the probability of acquittal. The judge acquits if $\mu>1/2$, convicts if $\mu<1/2$, and may mix at equality. Hiding gives the lawyer $3r-1$ for innocence and $2r$ for guilt. Guilty always hides because $2r\ge0>-1$.

- **Separating.** Innocent reveals and guilty hides. The judge convicts after hiding, so innocent prefers revealing for $1$ over hiding for $-1$.
- **Pooling.** Both hide. The posterior is $3/5$, so the judge acquits and innocent prefers hiding for $2$ over revealing for $1$.
- **Hybrid.** Innocent mixes only when $3r-1=1$, so $r=2/3$. For the judge to mix, $\mu=1/2$. If innocent hides with probability $h$, then $(3h)/(3h+2)=1/2$ gives $h=2/3$. Guilty still hides for sure.

All three cases include the judge's sequentially optimal responses after revelation, even when either revelation never happens.

#### Example · A degree as a costly signal

In Lesson 20 and Lesson 21–22, the student is high-skilled with prior probability $1/4$. The degree $D$ costs $2$ for high skill and $5$ for low skill. An undergraduate credential $U$ costs zero. The employer assigns a manager role ($M$, wage $10$) or a blue-collar role ($B$, wage $6$). The degree changes what the employer can infer without changing the underlying productivity payoffs.

![Degree tree with employer information sets after each credential.](<Lesson 21-22 - Bayesian examples, reputation building and Bayesian bargaining/Pics/gth2017-p05-degree-tree.png>)

*Figure 8. The high- and low-skill branches join at the employer decision after each credential. Payoffs are in student, employer order. Source: Gth2017.pdf, PDF p. 5.*

Given $\mu_m=\Pr(\text{high}\mid m)$ after credential $m$, the employer compares $10\mu_m$ from $M$ with $3+2\mu_m$ from $B$. The threshold is $3/8$. Let $r_m$ denote the probability of a manager role. The student's gain from a degree is $4(r_D-r_U)-c$, where $c$ is their degree cost. Low skill always chooses $U$ because the largest wage gain is $4$.

For separation, high skill chooses $D$. The beliefs are $\mu_D=1,\mu_U=0$, so high skill gets $8$ from the degree instead of $6$, and low skill gets $6$ from $U$ instead of $5$ from imitation.

For pooling on $U$, the on-path posterior is $1/4$, so the employer assigns $B$. High skill prefers to stay with $U$ when $6\ge4+4r_D$, or $r_D\le1/2$. This works with $B$ at any off-path $\mu_D<3/8$, and with any $r_D\in[0,1/2]$ at $\mu_D=3/8$. Above that belief threshold, the employer would give $M$ and high skill would deviate. A hybrid cannot work here: once some high types buy a degree, it identifies high skill; people with $U$ have posterior at most $1/4$. The two role assignments then make a degree strictly better for high skill.

**Adaptation.** Raise the high-skill prior to $1/2$ and hold costs and wages fixed. If both pool on $U$, the employer now assigns $M$ there. A high-skill student earns $10$ by staying with $U$, versus at most $8$ from the unused degree. Pooling can survive without needing the employer to punish degrees. With the higher prior, an undergraduate credential already earns the manager wage. Paying for a degree cannot raise it.

### 6. Reputation and bargaining

#### Reputation in a finitely repeated game

Under complete information, a finitely repeated prisoner's dilemma with a unique stage NE unravels from the last round. With a possible **commitment type**, the final strategic best response is unchanged, but the committed type can still cooperate. Actions taken earlier can then affect what the opponent thinks they will face later.

**Lecture example.** A and B choose cooperate ($C$) or defect ($D$) each round. They observe completed outcomes and add payoffs without discounting. B is strategic. A is committed to grim trigger with probability $p$ or strategic otherwise. The committed type plays $C$ until B first defects, then plays $D$ forever.

| A / B | $C$ | $D$ |
|---|---:|---:|
| $C$ | $(1,1)$ | $(-1,2)$ |
| $D$ | $(2,-1)$ | $(0,0)$ |

In the last round, either strategic player chooses $D$. With two rounds, strategic A also defects first, since a first-round reputation no longer affects B's final action. B's first-round comparisons include the final payoff:

| B starts with | Total against committed A | Total against strategic A | Expected total |
|---|---:|---:|---:|
| $C$ | $1+2$ | $-1+0$ | $4p-1$ |
| $D$ | $2+0$ | $0+0$ | $2p$ |

B starts with $C$ when $p>1/2$ and with $D$ when $p<1/2$. At equality B can mix. In this example B cooperates early to keep the committed type cooperating long enough to gain from a last-round defection.

With **three rounds and $p>1/2$**, consider both A types starting with $C$. After mutual cooperation, B's posterior is still $p$. With two rounds left, B cooperates and then defects, while strategic A defects in both. Strategic A earns $1+2=3$ if it starts with $C$, and $2$ if it defects immediately and exposes itself as strategic.

B also prefers to start with $C$. It gets $4p$ from cooperating versus $2$ from defecting and breaking the commitment. If B ever defects, the committed type switches to $D$ and both strategic players subsequently defect. If A defects while the commitment is still active, B can infer that A is strategic and the remaining game unravels. The strategic type cooperates in round one because that keeps B cooperating in round two.

#### Bargaining with a tough responder

In the lecture, the same proposer makes every offer. A normal responder ($N$) accepts the high offer $H$ for payoff $1$, or the moderate offer $M$ for payoff $2$. The proposer gets $2$ or $1$, respectively. A tough responder ($J$) instead gets $-1$ from accepting $H$. Final rejection gives both zero. Let $p=\Pr(J)$.

With just one offer, $N$ accepts either, while $J$ rejects $H$ and accepts $M$. The proposer compares $2(1-p)$ with $1$. Thus $H$ is strictly better at $p<1/2$, and $M$ is strictly better at $p>1/2$. With another offer left, a rejection can change what the proposer believes about the responder.

**Lecture example · Two offers.** Take $p=1/10$ and discount the second round by $\delta=9/10$. In round two use the one-offer rules after every history. Both types accept $M$ in round one, since they get $2$ now and could get at most $2\delta$ later. The tough type rejects $H$. Starting with $H$ is optimal: even if the proposer were to repeat $H$ after any rejection, its expected payoff would be at least $2\delta(1-p)=1.62$, above the $1$ from offering $M$ first.

![Reduced bargaining tree after incorporating the final-round acceptance rules.](<Lesson 21-22 - Bayesian examples, reputation building and Bayesian bargaining/Pics/gth2017-p33-bargaining-reduced-tree.png>)

*Figure 9. On rejecting the first $H$, a normal type can imitate the tough type. The proposer then faces a joined information set. Source: Gth2017.pdf, PDF p. 33.*

- If normal always accepts $H$, rejection reveals tough, so the proposer switches to $M$. Normal would rather reject first and take $2\delta$.
- If normal always rejects $H$, the posterior stays at $p=1/10$, so the proposer repeats $H$. Normal would rather accept for $1$ now than $\delta$ later.

Let $r$ be the normal type's first-round rejection probability and $h$ the probability the proposer repeats $H$ after its rejection. The proposer is indifferent in round two when the tough posterior is $1/2$. The normal type is indifferent in round one when $1=\delta(2-h)$, since it receives $\delta$ from a delayed $H$ and $2\delta$ from a delayed $M$. Thus

$$
\frac{p}{p+(1-p)r}=\frac12
\quad\Longrightarrow\quad r=\frac19,\qquad
h=2-\frac1\delta=\frac89.
$$

Normal **accepts** with probability $8/9$. This is distinct from the $8/9$ chance the proposer repeats $H$. The tough type strictly prefers rejection. A rejected first-round $M$ is off path: for instance, take the prior $1/10$ as the posterior there and prescribe $H$ in round two. More generally, the proposer chooses $H$ there below a tough posterior of $1/2$, $M$ above it, and can mix at equality. A full PBE must specify one such response as well as the final acceptance rules.

### 7. Cheap talk

In a **cheap-talk** game, the sender knows a state and sends a costless message. The receiver chooses an action. A message influences payoffs through the action it induces. First find the action the receiver prefers given the message. Then check whether the sender could get a better action by saying something else.

With squared loss $(t-a)^2$ for the receiver, state $t$, and action $a$, the unconstrained best action is the posterior mean $\mathbb E[t\mid m]$ given message $m$. Expanding the quadratic gives the squared distance to that mean plus the posterior variance. The variance does not depend on $a$. If only a discrete menu is available, choose the allowed action closest to the mean.

#### Example · Choosing where to live

In Lesson 21–22, the state is $t\in\{1,3,5\}$, equally likely. The receiver can pick any integer location from $1$ to $5$. The receiver's ideal location is $t$, and the sender's is $t+b$, with bias $b=1.1$. Both prefer locations closer to their respective ideals.

- **Full revelation fails.** At $t=1$ the truthful location would be $1$, which is $1.1$ from the sender's ideal $2.1$. A message inducing $a=3$ gets within $0.9$, so the sender gains by lying.
- **Babbling works.** Send the same message in every state and choose $a=3$, the prior mean, after any message. Use prior beliefs for any unused message. No deviation changes the receiver's action.
- **Partial revelation works.** Send low at $t=1$ and high at $t=3,5$. The receiver chooses $1$ or $4$, the conditional means. Type $1$ prefers $1$ to $4$, while types $3$ and $5$ have ideals $4.1$ and $6.1$ and prefer $4$. If a third message is available, an off-path belief concentrated at $t=1$ induces $1$ again and gives no new profitable move.

#### Example · Continuous states and policy rules

In the lecture's advice problem, $t$ is uniform on $[-w,w]$, where $w>0$. The receiver wants $a=t$, and the sender wants $a=t+b$ with $b\ge0$. Without informative advice, the best action is $0$ and the receiver's expected squared loss there is the variance $w^2/3$.

**Open rule.** The receiver can pick any action. For a two-message solution, split types at $k$. The conditional means below and above $k$ are $a_L=(k-w)/2$ and $a_H=(k+w)/2$. The sender at the cutoff must be equally far from both actions, so $k+b=(a_L+a_H)/2$. Solving gives $k=-2b$. Both messages are used if $b<w/2$. At the boundary, one interval has probability zero.

**Closed rule.** The receiver can accept the proposal or take status quo $0$. Consider proposing $0$ below $k$ and $a_H=(k+w)/2$ above it. The receiver accepts $a_H$ because it equals the high group mean. At the cutoff, indifference between $0$ and $a_H$ gives $k+b=a_H/2$, hence $k=(w-4b)/3$. This is interior for $0\le b<w$. Unexpected proposals can be rejected under off-path beliefs concentrated at $t=0$. These bounds apply to these two-message constructions. The cutoff moves because the receiver can now reject a proposal in favor of a fixed status quo.

## Part II · Handbook practice

The table gives the printed page and the page in the **full** handbook PDF. Work through each problem first, then compare your reasoning with the checkpoints.

| Exercise | Printed / full PDF | What to practise |
|---|---|---|
| 6.4 · Franco and Gino | 125–127 / 131–133 | Fill the expected-payoff matrix at $p=0.3$. Find the pure BNE and check the indifferent type. |
| 6.5 · Greeting Camilla | 128–129 / 134–135 | Draw the hidden type and the two separate responses to a greeting. Compare BNE, SPE, and PBE. |
| 6.12 · Product campaign | 142–143 / 148–149 | Solve the responses to a verifiable disclosure before analyzing the ambiguous signal. |
| 6.15 · Effort offer | 148–149 / 154–155 | Count contingent strategies, then use acceptance thresholds to find a PBE. |
| 6.16 · Displaying a credential | 150–152 / 156–158 | Find the pure PBEs and check which off-path beliefs deter a deviation from pooling. |

### Solution checkpoints

#### 6.4 · Expected-payoff matrix

Gino chooses conspicuous ($C$) or inconspicuous ($I$). Franco's hidden type is undercover with probability $0.3$, otherwise a henchman. Write Franco's strategies in undercover, henchman order, and use Gino, Franco payoff order.

For example, against $CI$, Gino's $C$ yields $(-30,20)$ if Franco is undercover and $(10,10)$ otherwise, for an expectation of $(-2,13)$. Against Franco's columns $CC,CI,IC,II$, Gino's best replies are $I,I,I,C$. Franco's best reply to $C$ is $CI$. Against $I$, the henchman type strictly prefers $C$ and the undercover type gets zero either way. Thus the pure BNE are $(I,CC)$ and $(I,IC)$.

#### 6.5 · Greeting Camilla

John chooses greet ($G$) or ignore ($I$) without knowing the girl's identity. After a greeting she knows whether she is Camilla and chooses wave ($W$) or silence ($S$). At $p=0.3$, the payoffs in John, girl order are

| John / Girl (Camilla, other) | $SS$ | $SW$ | $WS$ | $WW$ |
|---|---:|---:|---:|---:|
| $I$ | $(-20,-15)$ | $(-20,-15)$ | $(-20,-15)$ | $(-20,-15)$ |
| $G$ | $(-15,3)$ | $(-8,10)$ | $(3,9)$ | $(10,16)$ |

These entries use the stated terminal payoffs. For example, $(G,WW)$ gives her $0.3(30)+0.7(10)=16$, rather than the printed $23$. John strictly prefers greeting against every plan. Each type strictly prefers waving after greeting. Thus $(G,WW)$ is the unique BNE and SPE. John's reached information set uses the prior and the two response nodes are singletons, giving the corresponding PBE.

#### 6.12 · Verifiable disclosure

A campaign costs $20$ and identifies the product's type. The incumbent yields to effective products after a campaign and fights useless ones after a campaign. Those responses fix the sender's campaign payoff at $30$ for effective and $-20$ for useless.

Keeping a low profile gives the effective type at least $50$ and the useless type at least zero. Both strictly prefer it. The posterior after keeping a low profile is $1/2$, so fighting earns the incumbent $40$ in expectation and yielding earns $50$. The unique PBE pools on a low profile and yields there, with the type-specific responses after disclosure as above.

#### 6.15 · Acceptance thresholds

Maria has two types and observes one of five offers. She has ten decision situations with two actions each, so there are $2^{10}=1024$ pure plans. Restricting to threshold plans leaves six per type, including accept all and reject all, for $36$ plans before solving optimality.

At effort $e$, joining gives Maria $e+m$. A low type ($m=1$) accepts for $e\ge2$ and a high type ($m=3$) accepts for $e\ge3$, using the stated tie preference for joining. Lorenzo gets $e$ if rejected and $(e+m)-e+2=m+2$ if accepted. With $p=\Pr(m=3)\in(0,1)$, his payoff is $e$ for $e\le1$, $3-p$ at $e=2$, and $3+2p$ at either $e=3$ or $4$. Either of those last two offers or any mixture is optimal with Maria's specified responses. The published solution subtracts effort a second time after it cancels from the joint payoff.

#### 6.16 · Off-path responses to a displayed credential

Let $\mu_D$ and $\mu_H$ be the probabilities the credential is valid after display ($D$) and hide ($H$). The professor admits ($A$) after $D$ if $10\mu_D-100(1-\mu_D)\ge-50\mu_D$, or $\mu_D\ge5/8$. After $H$, admission is optimal if $10\mu_H-200(1-\mu_H)\ge0$, or $\mu_H\ge20/21$. At equality the professor can also keep the student out ($O$).

An invalid type strictly prefers hiding under every response plan. In the separating profile $(DH,AO)$, the posteriors are $(\mu_D,\mu_H)=(1,0)$. A valid type displays and gets $10$ instead of $0$. In the pooling profile $(HH,OO)$, $\mu_H=0.9<20/21$, so hiding leads to being kept out. Pooling requires $O$ off path after display, supported by $\mu_D\le5/8$. If the professor admitted after display, the valid type would deviate for $10$. The handbook's belief discussion gives the receiver threshold, but only the response that also deters the valid type supports pooling. The on-path probability of a **valid** credential is $0.9$.

## Part III · Exam reference

| If asked to… | Check |
|---|---|
| Compute a posterior (§1, §5) | Use joint probability over total probability of the observation. Condition on your own type when types are correlated. |
| Find a BNE (§2) | List complete plans. Check every positive-probability type against the other types' induced actions, or construct the expected normal form. |
| Solve a cutoff or quantity game (§3) | Compute the payoff difference by type. Convert an interior cutoff into a probability. Verify tail cases, zero quantities, and the other player's response. |
| Refine a dynamic Nash profile (§4) | Identify proper subgames. For PBE, add beliefs at every information set and check responses even off path. |
| Check pooling (§5) | At the common message, use the prior. At the unused message, find a belief and a best response that deter both types. |
| Check separation or a hybrid (§5) | Update at every reached signal. Test imitation by each type. For mixtures, equalize used payoffs on both sides and check unused actions. |
| Solve reputation or bargaining (§6) | Determine final-round behavior first. Use the relevant history to update. Compare the current gain from deviating with the continuation it changes. |
| Solve cheap talk (§7) | Compute the receiver's posterior best action, then check whether each sender type prefers that action to the one induced by another message. |

State the type order, message order, payoff order, and what the receiver observes. Report the **strategies and beliefs** separately from the equilibrium outcome. A zero denominator marks a signal reached with probability zero. The receiver still needs an optimal response there.

### Sources and coverage

- Types, priors, entry, and Battle of the Sexes. [Lesson 18 notes](<Lesson 18 - Introduction to Bayesian games, types and equivalence with dynamic games/18. Bayesian games.md>)
- BNE, Chicken, jury voting, entry, PBE, and sequential equilibrium. [Lesson 19 notes](<Lesson 19 - Bayesian Nash equilibrium and applications/19. Bayesian Nash equilibrium and dynamic Bayesian games.md>)
- Coffee, evidence, and degree signaling. The degree example also appears in Lesson 21–22 and is worked once here. [Lesson 20 notes](<Lesson 20 - Signaling games/20. Signaling games.md>)
- Reputation, bargaining, joint effort, and cheap talk. [Lesson 21–22 notes](<Lesson 21-22 - Bayesian examples, reputation building and Bayesian bargaining/21-22. Bayesian examples, reputation building and Bayesian bargaining.md>)
- Lesson 23 has an exercise sheet in place of a Markdown lesson. Exercises 1, 3, and 4 supplement §§2, 3, and 5. [Lesson 23 exercise sheet](<Lesson 23 - Exercises on Bayesian games/gt20b.pdf>)
- The Bayesian Cournot extension uses the linear quantity model from the dynamic games lessons. [Quantity competition notes](<../2. Dynamic games/Lesson 16 - Applications of dynamic games, Stackelberg duopoly, dynamic Cournot and bargaining/16. Applications of dynamic games.md>)
- Reference pages were checked in the full handbook. Chapter 6 is also in the local Bayesian extract. [Full handbook](<../Game Theory. A Handbook of Problems and Excercises.pdf>) · [Bayesian handbook extract](<3. Bayesian Games - Handbook exercises.pdf>)
