import Game.Metadata
import Game.Levels.Implication
import Game.Levels.Algorithm

/-!
# Advanced Addition World

In Advanced Addition World we will prove some basic
addition facts such as `x + y = x → y = 0`. The theorems
proved in this world will be used to build
a theory of inequalities in `≤` World.

Click on "Start" to proceed.
-/

namespace MyNat

/-!
## Advanced Addition World, level 1: add_right_cancel

In this world I will mostly leave you on your own.

`add_right_cancel a b n` is the theorem that `a + n = b + n → a = b`.
-/

/-- `a + n = b + n → a = b`. -/
theorem add_right_cancel (a b n : ℕ) : a + n = b + n → a = b := by
  sorry

/-!
## Advanced Addition World, level 2: add_left_cancel

`add_left_cancel a b n` is the theorem that `n + a = n + b → a = b`.
You can prove it by induction on `n` or you can deduce it from `add_right_cancel`.
-/

/-- `n + a = n + b → a = b`. -/
theorem add_left_cancel (a b n : ℕ) : n + a = n + b → a = b := by
  sorry

/-!
## Advanced Addition World, level 3: add_left_eq_self

`add_left_eq_self x y` is the theorem that `x + y = y → x = 0`.
-/

/-- `x + y = y → x = 0`. -/
theorem add_left_eq_self (x y : ℕ) : x + y = y → x = 0 := by
  sorry

/-!
## Advanced Addition World, level 4: add_right_eq_self

`add_right_eq_self x y` is the theorem that `x + y = x → y = 0`.
Two ways to do it spring to mind; I'll mention them when you've solved it.
-/

/-- `x + y = x → y = 0`. -/
theorem add_right_eq_self (x y : ℕ) : x + y = x → y = 0 := by
  sorry

/-!
## Advanced Addition World, level 5: add_right_eq_zero

The next result we'll need in `≤` World is that if `a + b = 0` then `a = 0` and `b = 0`.
Let's prove one of these facts in this level, and the other in the next.

## A new tactic: `cases`

The `cases` tactic will split an object or hypothesis up into the possible ways
that it could have been created.

For example, sometimes you want to deal with the two cases `b = 0` and `b = succ d` separately,
but don't need the inductive hypothesis `hd` that comes with `induction b with d hd`.
In this situation you can use `cases b with d` instead. There are two ways to make
a number: it's either zero or a successor. So you will end up with two goals, one
with `b = 0` and one with `b = succ d`.

Another example: if you have a hypothesis `h : False` then you are done, because a false statement implies
any statement. Here `cases h` will close the goal, because there are *no* ways to
make a proof of `False`! So you will end up with no goals, meaning you have proved everything.

**New tactic:** `cases`
-/

/-- If `a + b = 0` then `a = 0`. -/
theorem add_right_eq_zero (a b : ℕ) : a + b = 0 → a = 0 := by
  sorry

/-!
## Advanced Addition World, level 6: add_left_eq_zero

You can just mimic the previous proof to do this one -- or you can figure out a way
of using it.
-/

/-- If `a + b = 0` then `b = 0`. -/
theorem add_left_eq_zero (a b : ℕ) : a + b = 0 → b = 0 := by
  sorry

end MyNat
