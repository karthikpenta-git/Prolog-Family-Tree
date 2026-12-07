# Family Tree Program in Prolog

A simple Prolog family tree demonstrating facts, rules, logical inference, and recursion.

## Files
- `family_tree.pl` — family facts and relationship rules.

## Run
Install SWI-Prolog, open a terminal in this folder, and run:

```bash
swipl -s family_tree.pl
```

At the Prolog prompt, enter queries such as:

```prolog
?- child(Child, john).
?- sibling(robert, Who).
?- grandparent(john, david).
?- cousin(david, james).
?- ancestor(john, sophia).
?- descendant(Who, john).
```

Press `;` to request additional solutions, and `.` to finish a query.

## Expected results
- `child(Child, john).` returns `robert`, `linda`, and `susan`.
- `sibling(robert, Who).` returns `linda` and `susan`.
- `grandparent(john, david).` returns `true`.
- `cousin(david, james).` returns `true`.
- `ancestor(john, sophia).` returns `true`.
- `descendant(Who, john).` returns `robert`, `linda`, `susan`, and their descendants.

The exact order of solutions may vary.
