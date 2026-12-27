import Game.Metadata
import Game.Levels.LessOrEqual
import Game.Levels.Multiplication

/-!
# Advanced Multiplication World

Advanced *Addition* World proved various implications
involving addition, such as `x + y = 0 → x = 0` and `x + y = x → y = 0`.
These lemmas were used to prove basic facts about ≤ in ≤ World.

In Advanced Multiplication World we prove analogous
facts about multiplication, such as `x * y = 1 → x = 1`, and
`x * y = x → y = 1` (assuming `x ≠ 0` in the latter result).

Multiplication World is more complex than Addition World. In the same
way, Advanced Multiplication world is more complex than Advanced Addition
World. One reason for this is that certain intermediate results are only
true under the additional hypothesis that one of the variables is non-zero.
This causes some unexpected extra twists.
-/

namespace MyNat

/-!
## Advanced Multiplication World, level 1: mul_le_mul_right

Let's warm up with an easy one, which works even if `t = 0`.
-/

/-- `mul_le_mul_right a b t` is a proof that `a ≤ b → a * t ≤ b * t`. -/
theorem mul_le_mul_right (a b t : ℕ) (h : a ≤ b) : a * t ≤ b * t := by
  sorry

/-!
## Advanced Multiplication World, level 2: mul_left_ne_zero

If you have completed Algorithm World then you can use the `contrapose` tactic
here. If not then I'll talk you through a manual approach.
-/

/-- `mul_left_ne_zero a b` is a proof that `a * b ≠ 0 → b ≠ 0`. -/
theorem mul_left_ne_zero (a b : ℕ) (h : a * b ≠ 0) : b ≠ 0 := by
  sorry

/-!
## Advanced Multiplication World, level 3: eq_succ_of_ne_zero

Multiplication usually makes a number bigger, but multiplication by zero can make
it smaller. Thus many lemmas about inequalities and multiplication need the
hypothesis `a ≠ 0`. Here is a key lemma that enables us to use this hypothesis.
To help us with the proof, we can use the `tauto` tactic. The name is short for
"tautology". Click on the tactic's name on the right to see what it does.

**New tactic:** `tauto`
-/

/-- `eq_succ_of_ne_zero a` is a proof that `a ≠ 0 → ∃ n, a = succ n`. -/
theorem eq_succ_of_ne_zero (a : ℕ) (ha : a ≠ 0) : ∃ n, a = succ n := by
  sorry

/-!
## Advanced Multiplication World, level 4: one_le_of_ne_zero

The previous lemma can be used to prove this one.
-/

/-- `one_le_of_ne_zero a` is a proof that `a ≠ 0 → 1 ≤ a`. -/
theorem one_le_of_ne_zero (a : ℕ) (ha : a ≠ 0) : 1 ≤ a := by
  sorry

/-!
## Advanced Multiplication World, level 5: le_mul_right

One day this game might have a Prime Number World, with a final boss
of proving that `2` is prime.
To do this, we will have to rule out things like `2 = 37 * 42`.
We will do this by proving that any factor of `2` is at most `2`,
which we will do using this lemma. The proof I have in mind manipulates the hypothesis
until it becomes the goal, using `mul_left_ne_zero`, `one_le_of_ne_zero` and
`mul_le_mul_right`.
-/

/-- `le_mul_right a b` is a proof that `a * b ≠ 0 → a ≤ a * b`.

It's one way of saying that a divisor of a positive number
has to be at most that number. -/
theorem le_mul_right (a b : ℕ) (h : a * b ≠ 0) : a ≤ a * b := by
  sorry

/-!
## Advanced Multiplication World, level 6: mul_right_eq_one

This level proves `x * y = 1 → x = 1`, the multiplicative analogue of Advanced Addition
World's `x + y = 0 → x = 0`. The strategy is to prove that `x ≤ 1` and then use the
lemma `le_one` from `≤` world.

We'll prove it using a new and very useful tactic called `have`.

**New tactic:** `have`
-/

/-- `mul_right_eq_one a b` is a proof that `a * b = 1 → a = 1`. -/
theorem mul_right_eq_one (x y : ℕ) (h : x * y = 1) : x = 1 := by
  sorry

/-!
## Advanced Multiplication World, level 7: mul_ne_zero

This level proves that if `a ≠ 0` and `b ≠ 0` then `a * b ≠ 0`. One strategy
is to write both `a` and `b` as `succ` of something, deduce that `a * b` is
also `succ` of something, and then `apply zero_ne_succ`.
-/

/-- `mul_ne_zero a b` is a proof that if `a ≠ 0` and `b ≠ 0` then `a * b ≠ 0`. -/
theorem mul_ne_zero (a b : ℕ) (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0 := by
  sorry

/-!
## Advanced Multiplication World, level 8: mul_eq_zero

This level proves that if `a * b = 0` then `a = 0` or `b = 0`. It is
logically equivalent to the last level, so there is a very short proof.
-/

/-- `mul_eq_zero a b` is a proof that if `a * b = 0` then `a = 0` or `b = 0`. -/
theorem mul_eq_zero (a b : ℕ) (h : a * b = 0) : a = 0 ∨ b = 0 := by
  sorry

/-!
## Advanced Multiplication World, level 9: mul_left_cancel

In this level we prove that if `a * b = a * c` and `a ≠ 0` then `b = c`. It is tricky, for
several reasons. One of these is that
we need to introduce a new idea: we will need to understand the concept of
mathematical induction a little better.

Starting with `induction b with d hd` is too naive, because in the inductive step
the hypothesis is `a * d = a * c → d = c` but what we know is `a * succ d = a * c`,
so the induction hypothesis does not apply!

Assume `a ≠ 0` is fixed. The actual statement we want to prove by induction on `b` is
"for all `c`, if `a * b = a * c` then `b = c`". This *can* be proved by induction,
because we now have the flexibility to change `c`.

**New definition:** `∀`
-/

/-- `mul_left_cancel a b c` is a proof that if `a ≠ 0` and `a * b = a * c` then `b = c`. -/
theorem mul_left_cancel (a b c : ℕ) (ha : a ≠ 0) (h : a * b = a * c) : b = c := by
  sorry

/-!
## Advanced Multiplication World, level 10: mul_right_eq_self

The lemma proved in the final level of this world would be helpful
in a future Divisibility World.
-/

/-- `mul_right_eq_self a b` is a proof that if `a ≠ 0` and `a * b = a` then `b = 1`. -/
theorem mul_right_eq_self (a b : ℕ) (ha : a ≠ 0) (h : a * b = a) : b = 1 := by
  sorry

end MyNat
