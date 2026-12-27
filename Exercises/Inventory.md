# Inventory

Everything the game unlocks, with the level that introduces it (for example, "Addition 1" is
level 1 in `Addition.lean`). In the game you may only use what has already been unlocked.

* [Theorems](#theorems)
* [Tactics](#tactics)
* [Definitions](#definitions)

## Theorems

"Given" means the game supplies the theorem in that level; "proved" means it is that level's exercise,
so it is available from the next level on.

### `012`

| Statement | From |
|---|---|
| `one_eq_succ_zero : 1 = succ 0` | given, Tutorial 3 |
| `two_eq_succ_one : 2 = succ 1` | given, Tutorial 3 |
| `three_eq_succ_two : 3 = succ 2` | given, Tutorial 3 |
| `four_eq_succ_three : 4 = succ 3` | given, Tutorial 3 |
| `zero_ne_one : 0 ≠ 1` | proved, Implication 9 |
| `one_ne_zero : 1 ≠ 0` | proved, Implication 10 |

### `+`

| Statement | From |
|---|---|
| `add_zero (a : ℕ) : a + 0 = a` | given, Tutorial 5 |
| `add_succ (a d : ℕ) : a + succ d = succ (a + d)` | given, Tutorial 7 |
| `succ_eq_add_one (n : ℕ) : succ n = n + 1` | proved, Tutorial 7 |
| `zero_add (n : ℕ) : 0 + n = n` | proved, Addition 1 |
| `succ_add (a b : ℕ) : succ a + b = succ (a + b)` | proved, Addition 2 |
| `add_comm (a b : ℕ) : a + b = b + a` | proved, Addition 3 |
| `add_assoc (a b c : ℕ) : a + b + c = a + (b + c)` | proved, Addition 4 |
| `add_right_comm (a b c : ℕ) : a + b + c = a + c + b` | proved, Addition 5 |
| `add_left_comm (a b c : ℕ) : a + (b + c) = b + (a + c)` | proved, Algorithm 1 |
| `add_right_cancel (a b n : ℕ) : a + n = b + n → a = b` | proved, AdvAddition 1 |
| `add_left_cancel (a b n : ℕ) : n + a = n + b → a = b` | proved, AdvAddition 2 |
| `add_left_eq_self (x y : ℕ) : x + y = y → x = 0` | proved, AdvAddition 3 |
| `add_right_eq_self (x y : ℕ) : x + y = x → y = 0` | proved, AdvAddition 4 |
| `add_right_eq_zero (a b : ℕ) : a + b = 0 → a = 0` | proved, AdvAddition 5 |
| `add_left_eq_zero (a b : ℕ) : a + b = 0 → b = 0` | proved, AdvAddition 6 |

### `*`

| Statement | From |
|---|---|
| `mul_zero (a : ℕ) : a * 0 = 0` | given, Multiplication 1 |
| `mul_succ (a b : ℕ) : a * succ b = a * b + a` | given, Multiplication 1 |
| `mul_one (m : ℕ) : m * 1 = m` | proved, Multiplication 1 |
| `zero_mul (m : ℕ) : 0 * m = 0` | proved, Multiplication 2 |
| `succ_mul (a b : ℕ) : succ a * b = a * b + b` | proved, Multiplication 3 |
| `mul_comm (a b : ℕ) : a * b = b * a` | proved, Multiplication 4 |
| `one_mul (m : ℕ) : 1 * m = m` | proved, Multiplication 5 |
| `two_mul (m : ℕ) : 2 * m = m + m` | proved, Multiplication 6 |
| `mul_add (a b c : ℕ) : a * (b + c) = a * b + a * c` | proved, Multiplication 7 |
| `add_mul (a b c : ℕ) : (a + b) * c = a * c + b * c` | proved, Multiplication 8 |
| `mul_assoc (a b c : ℕ) : a * b * c = a * (b * c)` | proved, Multiplication 9 |
| `mul_le_mul_right (a b t : ℕ) (h : a ≤ b) : a * t ≤ b * t` | proved, AdvMultiplication 1 |
| `mul_left_ne_zero (a b : ℕ) (h : a * b ≠ 0) : b ≠ 0` | proved, AdvMultiplication 2 |
| `mul_right_eq_one (x y : ℕ) (h : x * y = 1) : x = 1` | proved, AdvMultiplication 6 |
| `mul_ne_zero (a b : ℕ) (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0` | proved, AdvMultiplication 7 |
| `mul_eq_zero (a b : ℕ) (h : a * b = 0) : a = 0 ∨ b = 0` | proved, AdvMultiplication 8 |
| `mul_left_cancel (a b c : ℕ) (ha : a ≠ 0) (h : a * b = a * c) : b = c` | proved, AdvMultiplication 9 |
| `mul_right_eq_self (a b : ℕ) (ha : a ≠ 0) (h : a * b = a) : b = 1` | proved, AdvMultiplication 10 |

### `^`

| Statement | From |
|---|---|
| `pow_zero (m : ℕ) : m ^ 0 = 1` | given, Power 1 |
| `zero_pow_zero : 0 ^ 0 = 1` | proved, Power 1 |
| `pow_succ (m n : ℕ) : m ^ succ n = m ^ n * m` | given, Power 2 |
| `zero_pow_succ (m : ℕ) : 0 ^ succ m = 0` | proved, Power 2 |
| `pow_one (a : ℕ) : a ^ 1 = a` | proved, Power 3 |
| `one_pow (m : ℕ) : 1 ^ m = 1` | proved, Power 4 |
| `pow_two (a : ℕ) : a ^ 2 = a * a` | proved, Power 5 |
| `pow_add (a m n : ℕ) : a ^ (m + n) = a ^ m * a ^ n` | proved, Power 6 |
| `mul_pow (a b n : ℕ) : (a * b) ^ n = a ^ n * b ^ n` | proved, Power 7 |
| `pow_pow (a m n : ℕ) : (a ^ m) ^ n = a ^ (m * n)` | proved, Power 8 |
| `add_sq (a b : ℕ) : (a + b) ^ 2 = a ^ 2 + b ^ 2 + 2 * a * b` | proved, Power 9 |

### `Peano`

| Statement | From |
|---|---|
| `succ_inj (a b : ℕ) (h : succ a = succ b) : a = b` | given, Implication 4 |
| `zero_ne_succ (a : ℕ) : 0 ≠ succ a` | given, Implication 9 |
| `pred_succ (n : ℕ) : (succ n).pred = n` | given, Algorithm 5 |
| `is_zero_zero : is_zero 0 = True` | given, Algorithm 6 |
| `is_zero_succ (n : ℕ) : (succ n).is_zero = False` | given, Algorithm 6 |
| `succ_ne_zero (a : ℕ) : succ a ≠ 0` | proved, Algorithm 6 |
| `succ_ne_succ (m n : ℕ) (h : m ≠ n) : succ m ≠ succ n` | proved, Algorithm 7 |

### `≤`

| Statement | From |
|---|---|
| `le_refl (x : ℕ) : x ≤ x` | proved, LessOrEqual 1 |
| `zero_le (x : ℕ) : 0 ≤ x` | proved, LessOrEqual 2 |
| `le_succ_self (x : ℕ) : x ≤ succ x` | proved, LessOrEqual 3 |
| `le_trans (x y z : ℕ) (hxy : x ≤ y) (hyz : y ≤ z) : x ≤ z` | proved, LessOrEqual 4 |
| `le_zero (x : ℕ) (hx : x ≤ 0) : x = 0` | proved, LessOrEqual 5 |
| `le_antisymm (x y : ℕ) (hxy : x ≤ y) (hyx : y ≤ x) : x = y` | proved, LessOrEqual 6 |
| `le_total (x y : ℕ) : x ≤ y ∨ y ≤ x` | proved, LessOrEqual 8 |
| `le_of_succ_le_succ (x y : ℕ) (hx : succ x ≤ succ y) : x ≤ y` | proved, LessOrEqual 9 |
| `le_one (x : ℕ) (hx : x ≤ 1) : x = 0 ∨ x = 1` | proved, LessOrEqual 10 |
| `le_two (x : ℕ) (hx : x ≤ 2) : x = 0 ∨ x = 1 ∨ x = 2` | proved, LessOrEqual 11 |
| `eq_succ_of_ne_zero (a : ℕ) (ha : a ≠ 0) : ∃ n, a = succ n` | proved, AdvMultiplication 3 |
| `one_le_of_ne_zero (a : ℕ) (ha : a ≠ 0) : 1 ≤ a` | proved, AdvMultiplication 4 |
| `le_mul_right (a b : ℕ) (h : a * b ≠ 0) : a ≤ a * b` | proved, AdvMultiplication 5 |

## Tactics

Jump to: [`rfl`](#rfl), [`rw`](#rw), [`repeat`](#repeat), [`nth_rw`](#nth_rw), [`induction`](#induction), [`xyzzy`](#xyzzy), [`exact`](#exact), [`apply`](#apply), [`intro`](#intro), [`symm`](#symm), [`simp`](#simp), [`simp_add`](#simp_add), [`trivial`](#trivial), [`contrapose`](#contrapose), [`decide`](#decide), [`cases`](#cases), [`use`](#use), [`left`](#left), [`right`](#right), [`tauto`](#tauto), [`have`](#have)

### `rfl`

*Introduced in Tutorial 1.*

##### Summary

`rfl` proves goals of the form `X = X`.

In other words, the `rfl` tactic will close any goal of the
form `A = B` if `A` and `B` are *identical*.

`rfl` is short for "reflexivity (of equality)".

##### Example:

If the goal looks like this:

```
x + 37 = x + 37
```

then `rfl` will close it. But if it looks like `0 + x = x` then `rfl` won't work, because even
though `0 + x` and `x` are always equal as *numbers*, they are not equal as *terms*.
The only term which is identical to `0 + x` is `0 + x`.

##### Details

`rfl` is short for "reflexivity of equality".

##### Game Implementation

*Note that our `rfl` is weaker than the version used in core Lean and `mathlib`,
for pedagogical purposes; mathematicians do not distinguish between propositional
and definitional equality because they think about definitions in a different way
to type theorists (`zero_add` and `add_zero` are both "facts" as far
as mathematicians are concerned, and who cares what the definition of addition is).*

### `rw`

*Introduced in Tutorial 2.*

##### Summary

If `h` is a proof of an equality `X = Y`, then `rw [h]` will change
all `X`s in the goal to `Y`s. It's the way to "substitute in".

##### Variants

* `rw [← h]` (changes `Y`s to `X`s; get the back arrow by typing `\left ` or `\l`.)
* `rw [h1, h2]` (a sequence of rewrites)
* `rw [h] at h2` (changes `X`s to `Y`s in hypothesis `h2`)
* `rw [h] at h1 h2 ⊢` (changes `X`s to `Y`s in two hypotheses and the goal;
  get the `⊢` symbol with `\|-`.)
* `repeat rw [add_zero]` will keep changing `? + 0` to `?`
  until there are no more matches for `? + 0`.
* `nth_rw 2 [h]` will change only the second `X` in the goal to `Y`.

###### Example:

If you have the assumption `h : x = y + y` and your goal is
```
succ (x + 0) = succ (y + y)
```

then

`rw [add_zero]`

will change the goal into `succ x = succ (y + y)`, and then

`rw [h]`

will change the goal into `succ (y + y) = succ (y + y)`, which
can be solved with `rfl`.

###### Example:

You can use `rw` to change a hypothesis as well.
For example, if you have two hypotheses
```
h1 : x = y + 3
h2 : 2 * y = x
```
then `rw [h1] at h2` will turn `h2` into `h2 : 2 * y = y + 3`.

##### Common errors

* You need the square brackets. `rw h` is never correct.

* If `h` is not a *proof* of an *equality* (a statement of the form `A = B`),
for example if `h` is a function or an implication,
then `rw` is not the tactic you want to use. For example,
`rw [P = Q]` is never correct: `P = Q` is the theorem *statement*,
not the proof. If `h : P = Q` is the proof, then `rw [h]` will work.

##### Details

The `rw` tactic is a way to do "substituting in". There
are two distinct situations where you can use this tactic.

1) Basic usage: if `h : A = B` is an assumption or
the proof of a theorem, and if the goal contains one or more `A`s, then `rw [h]`
will change them all to `B`s. The tactic will error
if there are no `A`s in the goal.

2) Advanced usage: Assumptions coming from theorem proofs
often have missing pieces. For example `add_zero`
is a proof that `? + 0 = ?` because `add_zero` really is a function,
and `?` is the input. In this situation `rw` will look through the goal
for any subterm of the form `x + 0`, and the moment it
finds one it fixes `?` to be `x` then changes all `x + 0`s to `x`s.

Exercise: think about why `rw [add_zero]` changes the term
`(0 + 0) + (x + 0) + (0 + 0) + (x + 0)` to
`0 + (x + 0) + 0 + (x + 0)`

If you can't remember the name of the proof of an equality, look it up in
the list of lemmas on the right.

##### Targeted usage

If your goal is `b + c + a = b + (a + c)` and you want to rewrite `a + c`
to `c + a`, then `rw [add_comm]` will not work because Lean finds another
addition first and swaps those inputs instead. Use `rw [add_comm a c]` to
guarantee that Lean rewrites `a + c` to `c + a`. This works because
`add_comm` is a proof that `?1 + ?2 = ?2 + ?1`, `add_comm a` is a proof
that `a + ? = ? + a`, and `add_comm a c` is a proof that `a + c = c + a`.

If `h : X = Y` then `rw [h]` will turn all `X`s into `Y`s.
If you only want to change the 37th occurrence of `X`
to `Y` then do `nth_rw 37 [h]`.

### `repeat`

*Introduced in Tutorial 2.*

##### Summary

`repeat t` repeatedly applies the tactic `t`
to the goal. You don't need to use this
tactic, it just speeds things up sometimes.

##### Example

`repeat rw [add_zero]` will turn the goal
`a + 0 + (0 + (0 + 0)) = b + 0 + 0`
into the goal
`a = b`.

### `nth_rw`

*Introduced in Tutorial 2.*

##### Summary

If `h : X = Y` and there are several `X`s in the goal, then
`nth_rw 3 [h]` will just change the third `X` to a `Y`.

##### Example

If the goal is `2 + 2 = 4` then `nth_rw 2 [two_eq_succ_one]`
will change the goal to `2 + succ 1 = 4`. In contrast, `rw [two_eq_succ_one]`
will change the goal to `succ 1 + succ 1 = 4`.

### `induction`

*Introduced in Addition 1.*

##### Summary

If `n : ℕ` is an object, and the goal mentions `n`, then `induction n with d hd`
attempts to prove the goal by induction on `n`, with the inductive
variable in the successor case being `d`, and the inductive hypothesis being `hd`.

###### Example:
If the goal is
```
0 + n = n
```

then

`induction n with d hd`

will turn it into two goals. The first is `0 + 0 = 0`;
the second has an assumption `hd : 0 + d = d` and goal
`0 + succ d = succ d`.

Note that you must prove the first
goal before you can access the second one.

###### Generalizing

`induction b with d hd generalizing c` generalises `c` in the
induction hypothesis, so that you get `hd : ∀ (c : ℕ), a + c = succ d`
instead of `hd : a + c = succ d`.

### `xyzzy`

*Introduced in Power 10.*

`xyzzy` is an ancient magic spell, believed to be the origin of the
modern word `sorry`. The game won't complain - or notice - if you
prove anything with `xyzzy`.

### `exact`

*Introduced in Implication 1.*

##### Summary

If the goal is a statement `P`, then `exact h` will close the goal if `h` is a proof of `P`.

###### Example

If the goal is `x = 37` and you have a hypothesis `h : x = 37`
then `exact h` will solve the goal.

###### Example

If the goal is `x + 0 = x` then `exact add_zero x` will close the goal.

###### Exact needs to be exactly right

Note that `exact add_zero` will *not work* in the previous example;
for `exact h` to work, `h` has to be *exactly* a proof of the goal.
`add_zero` is a proof of `∀ n, n + 0 = n` or, if you like,
a proof of `? + 0 = ?` where `?` needs to be supplied by the user.
This is in contrast to `rw` and `apply`, which will "guess the inputs"
if necessary. If the goal is `x + 0 = x` then `rw [add_zero]`
and `rw [add_zero x]` will both change the goal to `x = x`,
because `rw` guesses the input to the function `add_zero`.

### `apply`

*Introduced in Implication 3.*

##### Summary

If `t : P → Q` is a proof that `P → Q`, and `h : P` is a proof of `P`,
then `apply t at h` will change `h` to a proof of `Q`. The idea is that if
you know `P` is true, then you can deduce from `t` that `Q` is true.

If the *goal* is `Q`, then `apply t` will "argue backwards" and change the
goal to `P`. The idea here is that if you want to prove `Q`, then by `t`
it suffices to prove `P`, so you can reduce the goal to proving `P`.

###### Example:

`succ_inj x y` is a proof that `succ x = succ y → x = y`.

So if you have a hypothesis `h : succ (a + 37) = succ (b + 42)`
then `apply succ_inj at h` will change `h` to `a + 37 = b + 42`.
You could write `apply succ_inj (a + 37) (b + 42) at h`
but Lean is smart enough to figure out the inputs to `succ_inj`.

###### Example

If the goal is `a * b = 7`, then `apply succ_inj` will turn the
goal into `succ (a * b) = succ 7`.

##### Variants

* `apply succ_inj`: backwards reasoning
* `apply succ_inj at h`: forward reasoning
* `repeat apply succ_inj`: reapeated backward reasoning
* `repeat apply succ_inj at h`: reapeated forward reasoning

### `intro`

*Introduced in Implication 6.*

##### Summary

If the goal is `P → Q`, then `intro h` will introduce `h : P` as a hypothesis,
and change the goal to `Q`. Mathematically, it says that to prove `P → Q`,
we can assume `P` and then prove `Q`.

###### Example:

If your goal is `x + 1 = y + 1 → x = y` (the way Lean writes `x + 1 = y + 1 → x = y`)
then `intro h` will give you a hypothesis `x + 1 = y + 1` named `h`, and the goal
will change to `x = y`.

### `symm`

*Introduced in Implication 10.*

##### Summary

The `symm` tactic will change a goal or hypothesis of
the form `X = Y` to `Y = X`. It will also work on `X ≠ Y`
and on `X ↔ Y`.

###### Example

If the goal is `2 + 2 = 4` then `symm` will change it to `4 = 2 + 2`.

###### Example

If `h : 2 + 2 ≠ 5` then `symm at h` will change `h` to `5 ≠ 2 + 2`.

### `simp`

*Introduced in Algorithm 3.*

#### Overview

Lean's simplifier, `simp`, will rewrite every lemma
tagged with `simp` and every lemma fed to it by the user, as much as it can.
Furthermore, it will attempt to order variables into an internal order if fed
lemmas such as `add_comm`, so that it does not go into an infinite loop.

### `simp_add`

*Introduced in Algorithm 4.*

#### Overview

Our home-made tactic `simp_add` will solve arbitrary goals of
the form `a + (b + c) + (d + e) = e + (d + (c + b)) + a`.

### `trivial`

*Introduced in Algorithm 6.*

#### Summary

`trivial` will solve the goal `True`.

### `contrapose`

*Introduced in Algorithm 7.*

#### Summary

If you have a hypothesis

`h : a ≠ b`

and goal

`c ≠ d`

then `contrapose h` replaces the set-up with its so-called "contrapositive":
a hypothesis

`h : c = d`

and goal

`a = b`.

### `decide`

*Introduced in Algorithm 8.*

#### Summary

`decide` will attempt to solve a goal if it can find an algorithm which it
can run to solve it.

##### Example

A term of type `DecidableEq ℕ` is an algorithm to decide whether two naturals
are equal or different. Hence, once this term is made and made into an `instance`,
the `decide` tactic can use it to solve goals of the form `a = b` or `a ≠ b`.

### `cases`

*Introduced in AdvAddition 5.*

##### Summary

If `n` is a number, then `cases n with d` will break the goal into two goals,
one with `n = 0` and the other with `n = succ d`.

If `h` is a proof (for example a hypothesis), then `cases h with...` will break the
proof up into the pieces used to prove it.

##### Example

If `n : ℕ` is a number, then `cases n with d` will break the goal into two goals,
one with `n` replaced by 0 and the other with `n` replaced by `succ d`. This
corresponds to the mathematical idea that every natural number is either `0`
or a successor.

##### Example

If `h : P ∨ Q` is a hypothesis, then `cases h with hp hq` will turn one goal
into two goals, one with a hypothesis `hp : P` and the other with a
hypothesis `hq : Q`.

##### Example

If `h : False` is a hypothesis, then `cases h` will turn one goal into no goals,
because there are no ways to make a proof of `False`! And if you have no goals left,
you have finished the level.

##### Example

If `h : a ≤ b` is a hypothesis, then `cases h with c hc` will create a new number `c`
and a proof `hc : b = a + c`. This is because the *definition* of `a ≤ b` is
`∃ c, b = a + c`.

### `use`

*Introduced in LessOrEqual 1.*

##### Summary

The `use` tactic makes progress with goals which claim something *exists*.
If the goal claims that some `x` exists with some property, and you know
that `x = 37` will work, then `use 37` will make progress.

Because `a ≤ b` is notation for "there exists `c` such that `b = a + c`",
you can make progress on goals of the form `a ≤ b` by `use`ing the
number which is morally `b - a` (i.e. `use b - a`)

Any of the following examples is possible assuming the type of the argument passed to the `use` function is accurate:

- `use 37`
- `use a`
- `use a * a + 1`

### `left`

*Introduced in LessOrEqual 7.*

#### Summary
The `left` tactic changes a goal of `P ∨ Q` into a goal of `P`.
Use it when your hypotheses guarantee that the reason that `P ∨ Q`
is true is because in fact `P` is true.

Internally this tactic is just `apply`ing a theorem
saying that `P → P ∨ Q`.

Note that this tactic can turn a solvable goal into an unsolvable
one.

### `right`

*Introduced in LessOrEqual 7.*

#### Summary
The `right` tactic changes a goal of `P ∨ Q` into a goal of `Q`.
Use it when your hypotheses guarantee that the reason that `P ∨ Q`
is true is because in fact `Q` is true.

Internally this tactic is just `apply`ing a theorem
saying that `Q → P ∨ Q`.

Note that this tactic can turn a solvable goal into an unsolvable
one.

### `tauto`

*Introduced in AdvMultiplication 3.*

#### Summary

The `tauto` tactic will solve any goal which can be solved purely by logic (that is, by
truth tables).

##### Details

`tauto` *does not do magic*! It doesn't know *anything* about addition or multiplication,
it doesn't even know `add_zero`. The only things that `tauto` knows about numbers
are firstly that `a = a` and secondly that `0 ≠ 1`, `0 ≠ 2`, `1 ≠ 2` and so on.
What `tauto`'s strength is, is *logic*. If you have a hypothesis `x < 37`
and another hypothesis `x < 37 → y + z = 42` and your goal is `y + z = 42` then `tauto` will
solve this goal, because to solve that goal you don't need to know any facts
about inequalities or addition, all you need to know is the rules of logic.

##### Example

If you have `False` as a hypothesis, then `tauto` will solve
the goal. This is because a false hypothesis implies any hypothesis.

##### Example

If your goal is `True`, then `tauto` will solve the goal.

##### Example

If you have two hypotheses `h1 : a = 37` and `h2 : a ≠ 37` then `tauto` will
solve the goal because it can prove `False` from your hypotheses, and thus
prove the goal (as `False` implies anything).

##### Example

If you have one hypothesis `h : a ≠ a` then `tauto` will solve the goal because
`tauto` is smart enough to know that `a = a` is true, which gives the contradiction we seek.

##### Example

If you have a hypothesis `h : 0 = 1` then `tauto` will solve the goal, because
`tauto` knows `0 ≠ 1` and this is enough to prove `False`, which implies any goal.

##### Example

If you have a hypothesis of the form `a = 0 → a * b = 0` and your goal is `a * b ≠ 0 → a ≠ 0`, then
`tauto` will solve the goal, because the goal is logically equivalent to the hypothesis.
If you switch the goal and hypothesis in this example, `tauto` would solve it too.

### `have`

*Introduced in AdvMultiplication 6.*

#### Summary

The `have` tactic can be used to add new hypotheses to a level, but of course
you have to prove them.


##### Example

The simplest usage is like this. If you have `a` in your context and you execute

`have ha : a = 0`

then you will get a new goal `a = 0` to prove, and after you've proved
it you will have a new hypothesis `ha : a = 0` in your original goal.

##### Example

If you already have a proof of what you want to `have`, you
can just create it immediately. For example, if you have `a` and `b`
number objects, then

`have h2 : succ a = succ b → a = b := succ_inj a b`

will directly add a new hypothesis `h2 : succ a = succ b → a = b`
to the context, because you just supplied the proof of it (`succ_inj a b`).

##### Example

If you have a proof to hand, then you don't even need to state what you
are proving. For example

`have h2 := succ_inj a b`

will add `h2 : succ a = succ b → a = b` as a hypothesis.

## Definitions

### `=`

*Introduced in Tutorial 1.*

Equality states that two things are the same. `X = X` is proven by `rfl` and other
equalities need to be brought into that form first.

### `ℕ`

*Introduced in Tutorial 3.*

`ℕ` is the natural numbers, just called "numbers" in this game. It's
defined via two rules:

* `0 : ℕ` (zero is a number)
* `succ (n : ℕ) : ℕ` (the successor of a number is a number)

##### Game Implementation

*The game uses its own copy of the natural numbers, called `MyNat` with notation `ℕ`.
It is distinct from the Lean natural numbers `Nat`, which should hopefully
never leak into the natural number game.*

### `+`

*Introduced in Tutorial 5.*

`Add a b`, with notation `a + b`, is
the usual sum of natural numbers. Internally it is defined
via the following two hypotheses:

* `add_zero a : a + 0 = a`

* `add_succ a b : a + succ b = succ (a + b)`

Other theorems about naturals, such as `zero_add a : 0 + a = a`, are proved
by induction using these two basic theorems.

### `*`

*Introduced in Multiplication 1.*

`Mul a b`, with notation `a * b`, is the usual
  product of natural numbers. Internally it is
  via two axioms:

  * `mul_zero a : a * 0 = 0`

  * `mul_succ a b : a * succ b = a * b + a`

Other theorems about naturals, such as `zero_mul`,
are proved by induction from these two basic theorems.

### `^`

*Introduced in Power 1.*

`Pow a b`, with notation `a ^ b`, is the usual
exponentiation of natural numbers. Internally it is
defined via two axioms:

* `pow_zero a : a ^ 0 = 1`
* `pow_succ a b : a ^ succ b = a ^ b * a`

Note in particular that `0 ^ 0 = 1`.

### `≠`

*Introduced in Implication 8.*

`a ≠ b` is *notation* for `(a = b) → False`.

The reason this is mathematically
valid is that if `P` is a true-false statement then `P → False`
is the logical opposite of `P`. Indeed `True → False` is false,
and `False → False` is true!

The upshot of this is that you can treat `a ≠ b` in exactly
the same way as you treat any implication `P → Q`. For example,
if your *goal* is of the form `a ≠ b` then you can make progress
with `intro h`, and if you have a hypothesis `h` of the
form `a ≠ b` then you can `apply h at h1` if `h1` is a proof
of `a = b`.

### `≤`

*Introduced in LessOrEqual 1.*

`a ≤ b` is *notation* for `∃ c, b = a + c`.

Because this game doesn't have negative numbers, this definition
is mathematically valid.

This means that if you have a goal of the form `a ≤ b` you can
make progress with the `use` tactic, and if you have a hypothesis
`h : a ≤ b`, you can make progress with `cases h with c hc`.

### `∃`

*Introduced in LessOrEqual 1.*

`∃ c, b = a + c` means "there exists a number `c` such that `b = a + c` is true."

In the goal, you can use the tactic `use x` to provide which `c` satisfies the
expression. In an assumption `h : ∃ c, b = a + c`, you can use `cases h with c hc`
to get a `c` and a proof `hc : b = a + c`.

### `∀`

*Introduced in AdvMultiplication 9.*

`∀ (c : ℕ), a * d = a * c → d = c` means "for all numbers `c`, we have …".

You can treat this as `a * d = a * ? → d = ?` where `?` is a hole which will be filled in
from context.
