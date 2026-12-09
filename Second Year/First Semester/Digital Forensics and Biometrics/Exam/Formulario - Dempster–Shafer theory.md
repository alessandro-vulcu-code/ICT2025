# Dempster–Shafer theory · Exam formula sheet

The same method solves all five exercises: **define a common frame → assign masses → intersect and multiply → group by intersection → normalize → answer the question**. Exercises 1.2 and 1.3 have two outcomes, so they also admit a shorter calculation. [Exercise notes, §1, pp. 1–7](exercise_notes.pdf#page=1).

## 1. Turn the wording into masses

> [!info] Frame of discernment and basic belief assignment
> The frame $X$ contains all elementary outcomes considered in the exercise. They are mutually exclusive and exhaustive **within the model**. Every source uses this same frame. A mass $m(B)$ is support committed to a subset $B\subseteq X$. A subset with positive mass is a **focal set**.

$$
m:2^X\to[0,1],\qquad m(\varnothing)=0,\qquad
\sum_{B\subseteq X}m(B)=1.
$$

| If a source says… | Write… |
|---|---|
| “$A$ with confidence $p$” | $m(\{A\})=p$. Convert percentages to decimals first. |
| “$A$ or $B$ with confidence $p$” | $m(\{A,B\})=p$. Keep the entire mass on that set. |
| “Uncertain among these causes only” | Put the mass on the subset of those causes. In Exercise 1.5, “uncertain human-related causes” means $\{H,P\}$. |
| “Don't know” or uncertainty with no restriction | Put the mass on the full frame $X$. If the stated masses leave an unspecified remainder, use $m(X)=1-\sum_{B\subsetneq X}m(B)$, assuming the remainder is unrestricted. |
| “Not $A$” | Use the complement $X\setminus\{A\}$. For a verbal category such as “not weather-related,” list the elementary outcomes that fit it. |
| A set receives no explicit mass | Enter zero for that set. It may still receive indirect support from a larger set or acquire mass after fusion. |

Use the wording to distinguish elementary outcomes from groups. In Exercise 1.4, storm, transformer failure, overload and sabotage are the modeled alternatives. “Natural or technical causes” groups three of them. In Exercise 1.5, the solution models lack of food **due to habitat destruction** under the habitat destruction outcome. Check that the input masses add to 1 for **each** source.

## 2. Combine the sources

For two independent sources on the same frame, use **Dempster's normalized rule**:

$$
\begin{aligned}
q(C)&=\sum_{U\cap V=C}m_1(U)m_2(V),\\
\kappa&=q(\varnothing),\\
K&=\sum_{C\ne\varnothing}q(C)=1-\kappa,\\
m_{12}(C)&=\frac{q(C)}{K}\quad(C\ne\varnothing,\ K>0),\qquad
m_{12}(\varnothing)=0.
\end{aligned}
$$

$\kappa$ is **conflict** and $K$ is the **normalization denominator**, following the notation of the exercise notes. The pairs in the sum run over the focal sets of the two sources.

1. Put the focal sets and masses of source 1 on the rows and those of source 2 on the columns.
2. In each cell, write the intersection $U\cap V$ and the product $m_1(U)m_2(V)$.
3. Add every product with the **same exact intersection**. Collect the empty intersections separately to obtain $\kappa$.
4. Divide each nonempty total by the **same** $K$. Check that all cell products sum to 1, all nonempty totals sum to $K$, and the final masses sum to 1 up to rounding.

**Intersections to recognize on sight:** $U\cap X=U$, $U\cap U=U$, and distinct singletons intersect in $\varnothing$. Two groups can produce a smaller set that neither source listed. In Exercise 1.4, $\{T,P,S\}\cap\{T,P,A\}=\{T,P\}$. Carry that new set into the final table.

- **Three or more sources.** Compute $m_{12}=m_1\oplus m_2$, then $m_{123}=m_{12}\oplus m_3$, and repeat as needed. Use the complete **normalized** table from the previous step as input and compute a fresh $K$ at each step. The rule is associative and commutative when defined. Keep full precision between steps.
- **Unrestricted uncertainty.** A source with $m(X)=1$ leaves the other source's masses unchanged. In a two-source table, $m_{12}(X)=m_1(X)m_2(X)/K$ because only $X\cap X$ yields $X$.
- **Conflict.** If $\kappa=0$, then $K=1$. If $K=0$, the normalized rule is undefined. If $K$ is small, a large final mass may come from dividing a small surviving product by an even smaller total of compatible evidence. Report high conflict when interpreting the result. Sources that reuse the same underlying evidence can overstate support.

### Shortcut for two outcomes

If $X=\{A,S\}$, let $(a_i,s_i,u_i)$ be source $i$'s masses on $\{A\}$, $\{S\}$ and $X$. The nine cells reduce to:

$$
\begin{aligned}
q(\{A\}) &= a_1a_2+a_1u_2+u_1a_2,\\
q(\{S\}) &= s_1s_2+s_1u_2+u_1s_2,\\
q(X) &= u_1u_2,\\
\kappa &= a_1s_2+s_1a_2,\qquad K=1-\kappa.
\end{aligned}
$$

Divide the first three results by $K$. Use the same formulas for harmless versus dangerous. If asked to show a table, expand the shortcut into its nine cells.

## 3. Match the answer to the question

For a claim $E\subseteq X$, use the final mass table:

$$
\operatorname{Bel}(E)=\sum_{B\subseteq E}m(B),\qquad
\operatorname{Pl}(E)=\sum_{B\cap E\ne\varnothing}m(B)
=1-\operatorname{Bel}(X\setminus E).
$$

**Belief** counts support that implies $E$. **Plausibility** counts all support compatible with $E$. Their interval $[\operatorname{Bel}(E),\operatorname{Pl}(E)]$ gives the lower and upper bounds on probabilities compatible with the mass assignment. Its width is the total mass on sets that overlap both $E$ and its complement.

| If the question asks… | Do this |
|---|---|
| “Define the hypotheses” | List the elementary outcomes in $X$, then write each source's focal sets and masses. Keep phrases like “either” and “uncertain among” as sets. |
| “Combine the opinions” or “show each step” | Show the intersection and product table, grouped $q$, conflict $\kappa$, denominator $K$ and final normalized $m$. For three sources, show both combinations. |
| “Find the combined mass of $E$” | Use only the products whose intersection equals $E$, then divide by $K$. If $E$ is a group, this calculation still uses exact equality. |
| “Find belief / plausibility” | For belief, add masses on sets **contained in** $E$. For plausibility, add masses on sets that **intersect** $E$. For a singleton, $\operatorname{Bel}(\{A\})=m(\{A\})$ and $\operatorname{Pl}(\{A\})=\sum_{B\ni A}m(B)$. |
| “How likely is an attack?” | Following Exercise 1.2, report the final $m(\{A\})$ as direct support. If an uncertainty range is useful, add $[\operatorname{Bel}(\{A\}),\operatorname{Pl}(\{A\})]=[m(\{A\}),m(\{A\})+m(X)]$ in the binary case. |
| “What uncertainty remains?” | Report $m(X)$ for unrestricted uncertainty and note any mass still held on smaller groups. If the question is about uncertainty for a specific claim, use $\operatorname{Pl}(E)-\operatorname{Bel}(E)$. |
| “Which cause is best supported? Comment.” | Compare singleton masses for direct support. State which outcome leads, which alternatives remain credible and which focal sets leave the outcome unresolved. Mention substantial conflict when it affects the interpretation. |
| “Should they inspect?” | Apply the decision criterion given in the question. If inspection requires a probability of danger of at least $t$, every compatible probability reaches it when $\operatorname{Bel}(E)\ge t$, and none does when $\operatorname{Pl}(E)<t$. Otherwise, the interval alone leaves the decision open. With no criterion given, state the rule you are using. |

Quick checks: $0\le \operatorname{Bel}(E)\le\operatorname{Pl}(E)\le1$, and $\operatorname{Bel}(X)=\operatorname{Pl}(X)=1$ even when $m(X)$ is small.

## Exercise 1.1

**Two sources with a grouped alternative.** Let $X=\{A,B,C\}$. Each table cell gives the intersection and its product.

| John ↓ / Paul → | $\{C\}$, 0.90 | $\{A,B\}$, 0.05 | $X$, 0.05 |
|---|---:|---:|---:|
| $\{A\}$, 0.80 | $\varnothing$, 0.720 | $\{A\}$, 0.040 | $\{A\}$, 0.040 |
| $\{B\}$, 0.10 | $\varnothing$, 0.090 | $\{B\}$, 0.005 | $\{B\}$, 0.005 |
| $X$, 0.10 | $\{C\}$, 0.090 | $\{A,B\}$, 0.005 | $X$, 0.005 |

In the order $\{A\},\{B\},\{C\},\{A,B\},X$, the grouped totals are $(0.080,0.010,0.090,0.005,0.005)$. Conflict is $0.810$ and $K=0.190$. The normalized masses are approximately $(0.4211,0.0526,0.4737,0.0263,0.0263)$. $C$ has the largest singleton mass because Paul's explicit support for $C$ survives through John's uncertainty $m_1(X)$. The sources have high conflict. Use Paul's $m_2(X)=0.05$ from the question. The solution's first table prints $0.06$. [Exercise 1.1, pp. 1–2](exercise_notes.pdf#page=1).

For the grouped claim $E=\{A,B\}$, its exact mass is $0.005/0.190\approx0.0263$. To get belief, add the totals for $\{A\}$ and $\{B\}$ before dividing, giving $0.095/0.190=0.50$. To get plausibility, also include $X$, giving $0.100/0.190\approx0.5263$.

## Exercise 1.2

**Three binary sensors.** In the order $\{A\},\{S\},X$, the first two sensors give $q=(0.400,0.255,0.200)$ and $K_{12}=0.855$. Divide by $0.855$ before combining with sensor 3. The final masses are $(0.5925,0.2559,0.1516)$ when rounded after the last combination. Thus $\operatorname{Bel}(\{A\})\approx0.5925$ and $\operatorname{Pl}(\{A\})\approx0.7441$. The last step in the PDF uses rounded intermediate masses. [Exercise 1.2, pp. 2–3](exercise_notes.pdf#page=2).

## Exercise 1.3

**Missing mass and a decision.** In the order harmless, dangerous, $X$, the input triples are $(0.10,0.70,0.20)$ and $(0.40,0.50,0.10)$, using the exercise's classification of illegal or dangerous contents. The residual masses are $0.20$ and $0.10$. The shortcut gives $q=(0.13,0.52,0.02)$ and $K=0.67$. The $0.02$ comes from multiplying the two guards' residual masses, $0.20\cdot0.10$. Direct support for danger is $0.52/0.67\approx0.7761$ and its plausibility is $0.54/0.67\approx0.8060$. If the action follows the better supported singleton, inspect the package. [Exercise 1.3, pp. 3–4](exercise_notes.pdf#page=3).

## Exercise 1.4

**Different groups and a new focal set.** Use transformer failure $T$, overload $P$, sabotage $A$ and storm $S$. “Natural or technical” gives $\{T,P,S\}$ and “not weather-related” gives $\{T,P,A\}$. The first two witnesses give $K_{12}=0.68$. The two group statements yield $\{T,P\}$ when their sets meet in the second table.

| Set | Final mass | Set | Final mass |
|---|---:|---|---:|
| $\{T\}$ | 0.3488 | $\{T,P\}$ | 0.0698 |
| $\{P\}$ | 0.2093 | $\{T,P,S\}$ | 0.0233 |
| $\{A\}$ | 0.0930 | $\{T,P,A\}$ | 0.0349 |
| $\{S\}$ | 0.2093 | $X$ | 0.0116 |

With full precision, the second denominator is approximately $0.5059$. Transformer failure leads, and overload and storm tie for direct support. The PDF reports slightly different masses after rounding the intermediate table. [Exercise 1.4, pp. 4–6](exercise_notes.pdf#page=4).

## Exercise 1.5

**Restricted uncertainty and eliminated support.** The environmental scientist allocates the last $0.10$ to $\{H,P\}$ (habitat destruction or pollution), so every focal set of that source excludes disease $D$. Every product involving the ornithologist's $\{D\}$ lands in conflict, and no surviving set contains $D$. With $K=0.28$, $m(\{H\})\approx0.8214$, $m(\{P\})\approx0.1429$ and $m(\{H,P\})\approx0.0357$. Habitat destruction has the strongest direct support. [Exercise 1.5, pp. 6–7](exercise_notes.pdf#page=6).

Course theory reference: [Lesson 6 · Network forensics and evidence fusion](../First%20part/Lesson%206/6.%20Network%20forensics%20and%20evidence%20fusion.md#dempstershafer-theory).
