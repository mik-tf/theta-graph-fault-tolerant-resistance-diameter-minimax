---
title: "Which Two Vertices Matter When a Wire Breaks?"
author: "Michaël Perreault"
description: "A three-path circuit explains how to spend a fixed conductance budget before one edge fails."
date: "2027-01-01"
format: "article"
toc: false
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "Latin Modern Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
header_footer_policy: "all"
footer: "© 2027 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header_title: "When a wire breaks"
header-includes:
  - |
    ```{=latex}
    \AtBeginDocument{\hypersetup{pdfsubject={A three-path circuit explains how to spend a fixed conductance budget before one edge fails.}}}
    \usepackage{float}\floatplacement{figure}{H}
    ```
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** A circuit has three routes between two junctions. One wire will break. How should we spend a fixed budget so that even the hardest pair of points to connect still has low resistance?

**Keywords.** resistance, conductance, network design.

*Version 1.0.1, 2027-01-01. DOI: [10.5281/zenodo.25877128](https://doi.org/10.5281/zenodo.25877128). Preprint. CC BY 4.0.*

# Look at the ends of the break {#sec.break}

Start with the left drawing. The upper route has seven wires. The other two have four each. The black dots are the only places where we may connect a meter. Suppose someone cuts one wire and then chooses where to attach the meter to get the largest reading.

![Two ways to break the same circuit. In the middle drawing, current between the hollow dots must travel along both remaining pieces of the upper route.](figures/fig1.pdf)

<!-- audio-description
Three routes share two endpoints. Open dots show the ends of the broken upper or middle route.
-->

Try the hollow dots in the middle drawing. To go from one to the other, current has to travel back to a junction, cross the circuit along the two intact routes, and follow the other broken piece to its tip. All six surviving upper wires contribute to the reading. Only the crossing offers a choice.

Resistance measures the voltage needed to drive one unit of current between two points [KR93]. Conductance is its reciprocal for a single wire. A wire with conductance $1/10$ has resistance $10$. Giving that wire twice the conductance halves its resistance. We have one unit of conductance to divide among all the wires before the cut [GBS08].

# Count each wire six times {#sec.count}

Imagine cutting the upper route in each of its seven possible places, repairing it between trials. Record the reading across each break. Any particular upper wire appears in six readings. The crossing between the junctions appears in all seven. The largest reading has to be at least the average.

If the upper route receives a total amount $X$, splitting it evenly gives each wire resistance $7/X$. The six survivors contribute $42/X$. Uneven spending can only raise their average contribution. To see why, moving two unequal conductances closer to their common mean decreases the sum of their reciprocals.

The remaining budget is $1-X$. Divide it equally among the eight other wires. Each four-wire route has resistance $32/(1-X)$. Two identical routes in parallel halve that to $16/(1-X)$. We can even move money between these two routes without changing the crossing resistance, provided we keep each route internally uniform. A route with budget $Y$ contributes conductance $Y/16$ to the crossing, and parallel conductances add.

The best possible average is therefore the minimum of
$$
 \frac{42}{X}+\frac{16}{1-X}.
$$
It occurs when the two budgets are in the ratio $\sqrt{42}:4$. The resulting reading is $(\sqrt{42}+4)^2$, about $109.85$. The balanced design keeps every pair below or at this value, even if a four-wire route breaks instead.

# When the shorter routes matter {#sec.limit}

For an upper route of $L$ wires and two other routes of $m$ wires, replace $42$ by $L(L-1)$ and $4$ by $m$. The same rule works exactly when $L\ge2m-1$. It also leaves room for a small transfer between the two shorter routes. A large transfer can make the weaker route too expensive to traverse after a break.

How much can we move? If $L\ge2m$, either short route can receive any fraction from $(m-1)/(2m-1)$ to $m/(2m-1)$ of the money left for the two together. With eight wires on top and four on each short route, this means anything from $3/7$ to $4/7$. With seven on top, as in the drawing, the range is narrower. Its limit comes from measuring across a break in the less funded short route.

Now shorten the seven-wire route to six while leaving the other two at four. The average still gives a lower bound. At the design that balances the shorter routes and minimizes that average, breaking a short route produces a reading about $1.24$ above the bound. Favoring one short route exposes the other. This is why the change from seven to six matters.

# Acknowledgements {#sec.ack .unnumbered}

We are grateful to Arpita Ghosh, Stephen Boyd and Amin Saberi, whose formulation of conductance allocation in *Minimizing Effective Resistance of a Graph*, SIAM Review **50** [GBS08], led us to the single-edge failure problem.

# Use of AI {#sec.ai .unnumbered}

ChatGPT (OpenAI), Qwen (Alibaba) and Claude (Anthropic) were used in December 2026 to January 2027, under the author's direction, for drafting, figures and checks.

# Read the research paper {#sec.read .unnumbered}

For the proof and the exact limits on unequal splits, see *Fault-Tolerant Resistance Diameter on Theta Graphs with Two Equal Branches*.


# References {#sec.refs .unnumbered}

- **[GBS08]** A. Ghosh, S. Boyd and A. Saberi, *Minimizing Effective Resistance of a Graph*, SIAM Rev. **50** (2008), no. 1, 37-66, doi:10.1137/050645452.

- **[KR93]** D. J. Klein and M. Randić, *Resistance distance*, J. Math. Chem. **12** (1993), 81-95, doi:10.1007/BF01164627.
