# Natural Number Game exercises for VS Code

One file per world. Each level is a comment with the game's introduction, then a statement
to prove. Replace the `sorry` with your proof. The game's hints and solutions are left out.

## Getting started

Open the repository folder (the one with `lakefile.lean`) in VS Code, not this folder on its own,
then open `Tutorial.lean`. The game must have been built once. On a fresh clone, run:

```
lake exe cache get Game
lake build
```

Put the cursor inside a proof to see the goal in the Lean Infoview. A level is finished when it has no
error and no "declaration uses `sorry`" warning.

## Order

1. `Tutorial`
2. `Addition`
3. `Implication` or `Multiplication`
4. After `Implication`: `Algorithm`, then `AdvAddition`, then `LessOrEqual`
5. After `Implication` and `Multiplication`: `Power`
6. After `LessOrEqual` and `Multiplication`: `AdvMultiplication`

## Inventory

* Each level's comment lists the tactics, theorems and definitions it unlocks.
* [Inventory.md](Inventory.md) has every theorem statement and the game's tactic documentation.
  Open its preview beside your proof (Cmd+K, then V).
* In a `.lean` file, hover over a theorem name to see its statement, or write `#check add_comm`.

Nothing stops you from using a tactic or theorem before it is unlocked, so that part is on your honour.
For example, automation such as `simp` can make some levels trivial.

## Good to know

* `rw`, `rfl`, `induction`, `cases` and `use` are the game's own versions. For example, `rw` does not try `rfl`
  afterwards, so you still have to finish with `rfl`.
* Within a file, later levels can use earlier ones even if those are still `sorry`.
* Each world imports earlier worlds from the game itself, not from your files. You can do the worlds in
  any order, and an unfinished proof never breaks another file. "Go to Definition" on a theorem from
  an earlier world therefore opens the game's solution.
* Some introductions mention parts of the browser game, such as the "Start" button or the theorem tabs.
  The tabs are the headings in `Inventory.md`.
