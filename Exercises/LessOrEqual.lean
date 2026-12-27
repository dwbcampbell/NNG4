import Game.Metadata
import Game.MyNat.LE
import Game.Tactic.Use
import Game.Levels.AdvAddition

/-!
# ≤ World

In this world we define `a ≤ b` and prove standard facts
about it, such as "if `a ≤ b` and `b ≤ c` then `a ≤ c`."

The definition of `a ≤ b` is "there exists a number `c`
such that `b = a + c`. " So we're going to have to learn
a tactic to prove "exists" theorems, and another one
to use "exists" hypotheses.

Click on "Start" to proceed.
-/

namespace MyNat

/-!
## ≤ World, level 1: The `use` tactic

`a ≤ b` is *notation* for `∃ c, b = a + c`. This "backwards E"
means "there exists". So `a ≤ b` means that there exists
a number `c` such that `b = a + c`. This definition works
because there are no negative numbers in this game.

In the names of theorems, `≤` is written `le`, which is short for "less than or equal".

To *prove* an "exists" statement, use the `use` tactic.
Let's see an example.

**New tactic:** `use`
**New definitions:** `≤`, `∃`
-/

/-- If `x` is a number, then `x ≤ x`. -/
theorem le_refl (x : ℕ) : x ≤ x := by
  sorry

/-!
## ≤ World, level 2: 0 ≤ x

To solve this level, you need to `use` something such that `x = 0 + ?`.
-/

/-- If `x` is a number, then `0 ≤ x`. -/
theorem zero_le (x : ℕ) : 0 ≤ x := by
  sorry

/-!
## ≤ World, level 3: x ≤ succ x

If you `use` the wrong number, you get stuck with a goal you can't prove.
What number will you `use` here?
-/

/-- If `x` is a number, then `x ≤ succ x`. -/
theorem le_succ_self (x : ℕ) : x ≤ succ x := by
  sorry

/-!
## ≤ World, level 4: x ≤ y and y ≤ z implies x ≤ z

In this level, we see inequalities as *hypotheses*. We have not seen this before.
The `cases` tactic can be used to take `hxy` apart.
-/

/-- If `x ≤ y` and `y ≤ z`, then `x ≤ z`. -/
theorem le_trans (x y z : ℕ) (hxy : x ≤ y) (hyz : y ≤ z) : x ≤ z := by
  sorry

/-!
## ≤ World, level 5: x ≤ 0 → x = 0

It's "intuitively obvious" that there are no numbers less than zero,
but to prove it you will need a result which you showed in advanced
addition world.
-/

/-- If `x ≤ 0`, then `x = 0`. -/
theorem le_zero (x : ℕ) (hx : x ≤ 0) : x = 0 := by
  sorry

/-!
## ≤ World, level 6: x ≤ y and y ≤ x implies x = y

This level asks you to prove *antisymmetry* of `≤`.
In other words, if `x ≤ y` and `y ≤ x` then `x = y`.
It's the trickiest one so far. Good luck!
-/

/-- If `x ≤ y` and `y ≤ x`, then `x = y`. -/
theorem le_antisymm (x y : ℕ) (hxy : x ≤ y) (hyx : y ≤ x) : x = y := by
  sorry

/-!
## ≤ World, level 7: Dealing with `or`

Totality of `≤` is the boss level of this world, and it's coming up next. It says that
if `a` and `b` are naturals then either `a ≤ b` or `b ≤ a`.
But we haven't talked about `or` at all. Here's a run-through.

1) The notation for "or" is `∨`. You won't need to type it, but you can
type it with `\or`.

2) If you have an "or" statement in the *goal*, then two tactics make
progress: `left` and `right`. But don't choose a direction unless your
hypotheses guarantee that it's the correct one.

3) If you have an "or" statement as a *hypothesis* `h`, then
`cases h with h1 h2` will create two goals, one where you went left,
and the other where you went right.

**New tactics:** `left`, `right`
-/

/-- If `x = 37` or `y = 42`, then `y = 42` or `x = 37`. -/
example (x y : ℕ) (h : x = 37 ∨ y = 42) : y = 42 ∨ x = 37 := by
  sorry

/-!
## ≤ World, level 8: x ≤ y or y ≤ x

This is I think the toughest level yet.
Don't go left or right until your hypotheses guarantee that
you can prove the resulting goal!

I've left hidden hints; if you need them, retry from the beginning
and click on "Next hint"
-/

/-- If `x` and `y` are numbers, then either `x ≤ y` or `y ≤ x`. -/
theorem le_total (x y : ℕ) : x ≤ y ∨ y ≤ x := by
  sorry

/-!
## ≤ World, level 9: succ x ≤ succ y → x ≤ y

We've proved that `x ≤ 0` implies `x = 0`. The last two levels
in this world will prove which numbers are `≤ 1` and `≤ 2`.
This lemma will be helpful for them.
-/

/-- If `succ x ≤ succ y` then `x ≤ y`. -/
theorem le_of_succ_le_succ (x y : ℕ) (hx : succ x ≤ succ y) : x ≤ y := by
  sorry

/-!
## ≤ World, level 10: x ≤ 1

We've seen `le_zero`, the proof that if `x ≤ 0` then `x = 0`.
Now we'll prove that if `x ≤ 1` then `x = 0` or `x = 1`.
-/

/-- If `x ≤ 1` then either `x = 0` or `x = 1`. -/
theorem le_one (x : ℕ) (hx : x ≤ 1) : x = 0 ∨ x = 1 := by
  sorry

/-!
## ≤ World, level 11: le_two

We'll need this lemma to prove that two is prime!

You'll need to know that `∨` is right associative. This means that
`x = 0 ∨ x = 1 ∨ x = 2` actually means `x = 0 ∨ (x = 1 ∨ x = 2)`.
This affects how `left` and `right` work.
-/

/-- If `x ≤ 2` then `x = 0` or `1` or `2`. -/
theorem le_two (x : ℕ) (hx : x ≤ 2) : x = 0 ∨ x = 1 ∨ x = 2 := by
  sorry

end MyNat
