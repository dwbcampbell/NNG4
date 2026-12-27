import Game.Metadata
import Game.Levels.Addition
import Game.MyNat.PeanoAxioms

/-!
# Implication World

We've proved that `2 + 2 = 4`; in Implication World we'll learn
how to prove `2 + 2 ≠ 5`.

In Addition World we proved *equalities* like `x + y = y + x`.
In this second tutorial world we'll learn some new tactics,
enabling us to prove *implications*
like `x + 1 = 4 → x = 3`.

We'll also learn two new fundamental facts about
natural numbers, which Peano introduced as axioms.

Click on "Start" to proceed.
-/

namespace MyNat

/-!
## Implication World, level 1: The `exact` tactic

In this world we'll learn how to prove theorems of the form `P → Q`.
In other words, how to prove theorems of the form "if `P` is true, then `Q` is true."
To do that we need to learn some more tactics.

The `exact` tactic can be used to close a goal which is exactly one of
the hypotheses. It takes the name of the hypothesis as argument: `exact h`.

**New tactic:** `exact`
-/

/-- Assuming `x + y = 37` and `3 * x + z = 42`, we have `x + y = 37`. -/
example (x y z : ℕ) (h1 : x + y = 37) (h2 : 3 * x + z = 42) : x + y = 37 := by
  sorry

/-!
## Implication World, level 2: `exact` practice.

If the goal is not *exactly* a hypothesis, we can sometimes
use rewrites to fix things up.
-/

/-- Assuming `0 + x = (0 + y) + 2`, we have `x = y + 2`. -/
example (x y : ℕ) (h : 0 + x = 0 + y + 2) : x = y + 2 := by
  sorry

/-!
## Implication World, level 3: The `apply` tactic.

In this level, the hypothesis `h2` is an *implication*. It says
that *if* `x = 37` *then* `y = 42`. We can use this
hypothesis with the `apply` tactic. Remember you can click on
`apply` or any other tactic on the right to see a detailed explanation
of what it does, with examples.

**New tactic:** `apply`
-/

/-- If `x = 37` and we know that `x = 37 → y = 42` then we can deduce `y = 42`. -/
example (x y : ℕ) (h1 : x = 37) (h2 : x = 37 → y = 42) : y = 42 := by
  sorry

/-!
## Implication World, level 4: succ_inj : the successor function is injective

If `a` and `b` are numbers, then `succ_inj a b` is a proof
that `succ a = succ b` implies `a = b`. Click on this theorem in the *Peano*
tab for more information.

Peano had this theorem as an axiom, but in Algorithm World
we will show how to prove it in Lean. Right now let's just assume it,
and let's prove `x + 1 = 4 → x = 3` using it. Again, we will proceed
by manipulating our hypothesis until it becomes the goal. I will
walk you through this level.

**New theorem:** `succ_inj`
-/

/-- If `x + 1 = 4` then `x = 3`. -/
example (x : ℕ) (h : x + 1 = 4) : x = 3 := by
  sorry

/-!
## Implication World, level 5: Arguing backwards

In the last level, we manipulated the hypothesis `x + 1 = 4`
  until it became the goal `x = 3`. In this level we'll manipulate
  the goal until it becomes our hypothesis! In other words, we
  will "argue backwards". The `apply` tactic can do this too.
  Again I will walk you through this one (assuming you're in
  "Typewriter" mode).
-/

/-- If `x + 1 = 4` then `x = 3`. -/
example (x : ℕ) (h : x + 1 = 4) : x = 3 := by
  sorry

/-!
## Implication World, level 6: intro

We have seen how to `apply` theorems and assumptions
of the form `P → Q`. But what if our *goal* is of the form `P → Q`?
To prove this goal, we need to know how to say "let's assume `P` and deduce `Q`".
In Lean, we do this with the `intro` tactic.

**New tactic:** `intro`
-/

/-- `x = 37 → x = 37`. -/
example (x : ℕ) : x = 37 → x = 37 := by
  sorry

/-!
## Implication World, level 7: intro practice

Let's see if you can use the tactics we've learnt to prove `x + 1 = y + 1 → x = y`.
Try this one by yourself; if you need help then click on "Next hint".
-/

/-- `x + 1 = y + 1 → x = y`. -/
example (x y : ℕ) : x + 1 = y + 1 → x = y := by
  sorry

/-!
## Implication World, level 8: ≠

We still can't prove `2 + 2 ≠ 5` because we have not talked about the
definition of `≠`. In Lean, `a ≠ b` is *notation* for `a = b → False`.
Here `False` is a generic false proposition, and `→` is Lean's notation
for "implies". In logic we learn
that `True → False` is false, but `False → False` is true. Hence
`X → False` is the logical opposite of `X`.

Even though `a ≠ b` does not look like an implication,
you should treat it as an implication. The next two levels will show you how.

`False` is a goal which you cannot deduce from a consistent set of assumptions!
So if your goal is `False` then you had better hope that your hypotheses
are contradictory, which they are in this level.

**New definition:** `≠`
-/

/-- If `x = y` and `x ≠ y` then we can deduce a contradiction. -/
example (x y : ℕ) (h1 : x = y) (h2 : x ≠ y) : False := by
  sorry

/-!
## Implication World, level 9: zero_ne_succ

As warm-up for `2 + 2 ≠ 5` let's prove `0 ≠ 1`. To do this we need to
introduce Peano's last axiom `zero_ne_succ n`, a proof that `0 ≠ succ n`.
The `ne` in the name is short for "not equal".
To learn about this result, click on it in the list of lemmas on the right.

**New theorem:** `zero_ne_succ`
-/

/-- `0 ≠ 1`. -/
theorem zero_ne_one : (0 : ℕ) ≠ 1 := by
  sorry

/-!
## Implication World, level 10: 1 ≠ 0

We know `zero_ne_succ n` is a proof of `0 = succ n → False` -- but what
if we have a hypothesis `succ n = 0`? It's the wrong way around!

The `symm` tactic changes a goal `x = y` to `y = x`, and a goal `x ≠ y`
to `y ≠ x`. And `symm at h`
does the same for a hypothesis `h`. The name is short for "symmetry".
We've proved `0 ≠ 1` and called
the proof `zero_ne_one`; now try proving `1 ≠ 0`.

**New tactic:** `symm`
-/

/-- `1 ≠ 0`. -/
theorem one_ne_zero : (1 : ℕ) ≠ 0 := by
  sorry

/-!
## Implication World, level 11: 2 + 2 ≠ 5

2 + 2 ≠ 5 is boring to prove in full, given only the tools we have currently.
To make it a bit less painful, I have unfolded all of the numerals for you.
See if you can use `zero_ne_succ` and `succ_inj` to prove this.
-/

/-- `2 + 2 ≠ 5`. -/
example : succ (succ 0) + succ (succ 0) ≠ succ (succ (succ (succ (succ 0)))) := by
  sorry

end MyNat
