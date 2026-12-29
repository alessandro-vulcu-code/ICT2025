## Agentic AI
Agentic AI refers to systems in which Large Language Models (LLMs) act as autonomous agents:
they observe the state of an environment, reason about it, and take actions, possibly interacting
with other agents. This makes it possible to let LLMs play games, either against each other
or against other players, and to study their behavior with the tools of game theory. Two main
directions can be followed.

**Games with a known solution.** LLM agents can play games whose equilibria can be com-
puted a priori, either in closed form or numerically. This allows testing the rationality of the
agents, i.e., checking whether they play a Nash equilibrium and, if not, how and why they de-
viate from it. The games must not be too simple or too well known: in classic games such as
the Prisoner’s Dilemma, an LLM may simply reproduce the solution found in its training data,
rather than reasoning about the game. For this reason, it is better to use less common games,
or modified versions of known games, e.g., with different rules or payoffs.
![[Pasted image 20261228113249.png]]
**Games without a known solution.** LLM agents can also play games whose equilibria cannot
be found in closed form and are hard to compute even numerically. In this case, the goal is
to observe how the agents play, which strategies emerge, and how they compare with simple
heuristics. For example, in networking, an LLM could act in the control plane of a software-
defined network, interacting strategically with the nodes of the network, e.g., when allocating
resources to selfish nodes. Applications of this kind are realistic but considerably more complex
to implement.
In both cases, the agents interact through a game engine, which describes the state of the
game to each agent in text, collects its move, checks that the move is legal, and updates the state
Figure 8: Architecture of an LLM-based game playground: agent players (and, optionally, human
players) interact with a sandbox playground, which implements the game, through actions and
observations [30].
Suggested readings. An example setup is the one of Alympics [30] (Fig. 8): a sandbox
implements the game and its rules, while LLM agents, possibly with memory and personas, play
it through actions and observations, so that their behavior can be compared with the theoretical
equilibria. Such comparisons can test the single ingredients of rationality, i.e., preferences, beliefs,
and optimal actions [31], or estimate the depth of strategic reasoning of the agents beyond the
19
Nash equilibrium [32]. When LLMs are used as players, it can also be useful to steer their
behavior, i.e., to shift it in a desired direction (e.g., making an agent more cooperative or more
risk-averse) without retraining the model. The simplest approach is prompt steering, where a
persona or an objective is assigned through the prompt; however, the behavior of a model can
be shifted only to a limited extent in this way, and some directions are easier to reach than
others [33]. When the weights of the model are accessible, activation steering, e.g., contrastive
activation addition [34], adds a steering vector to the internal activations of the model during
generation; the vector is computed as the average difference between the activations obtained
with and without a given behavior, and a coefficient controls the intensity of the effect. Finally,
the preferences of LLMs can be described by coherent utility functions, which can be estimated
from pairwise choices and even controlled [35]: this makes it possible to measure the actual utility
of an LLM player, and compare it with the one assumed in the game.
## Project 52 – Drone Squads covering every Hotspot
A set of N AI-controlled drones must cover L locations, and each location is covered only if at
least k agents are there. For instance, five drones must cover two locations with at least two
drones each. Each drone chooses which location to go to, or to stay idle, paying an energy
cost that depends on the distance. It is inefficient that all drones participate, but drones
deciding independently may fail to cover all locations.
The project consists of the following tasks: Model the probability that each location
is covered as a function of the choices of the agents. Define the players’ utility functions,
accounting for the coverage of the locations and the energy cost. Analyze suitable game-theoretic solutions for this problem and compare them with the social optimum

