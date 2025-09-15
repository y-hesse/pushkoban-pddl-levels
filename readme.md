# Pushkoban PDDL Levels

This repository contains Pushkoban levels generated for my **master’s thesis** on **neural-symbolic planning** using **relational graph neural networks**. The aim of the work was to address the sequential decision-making and reasoning challenges in Pushworld.

The problems are provided in three sets: **train**, **test**, and **generalization**. A **text-based version** (non-PDDL) of each problem is available in the `/problems` folder. You can use these files to create your own parser and convert them into `.pddl` instances. Preprocessed PDDL versions are also included in separate folders.

---

# Problem Description Guide

All problems are documented in a general problem description file, allowing evaluation **without requiring PDDL**. Each problem was **randomly generated** and verified as solvable using **LAMA**, with a generous time limit.

---

## Naming Convention

Each problem file follows this pattern:

```
problem-{WxH}-{id}-{blocks}-{opt_steps}
```

Where:

* **W** – Width of the grid
* **H** – Height of the grid
* **id** – Unique problem identifier
* **blocks** – Number of movable blocks
* **opt\_steps** – Number of steps LAMA needed to solve the problem

---

## File Symbols

Each problem file uses the following symbols to represent elements on the grid:

* **W** – Wall (static, cannot be moved)
* **B** – Box (movable, without a goal)
* **A** – Agent
* **G** – Goal (destination for a movable box)
* **M** – Movable goal box (the box that must reach the goal G)

---

For any questions or feedback, feel free to email me at **[pushkoban@yhesse.de](mailto:pushkoban@yhesse.de)**.
