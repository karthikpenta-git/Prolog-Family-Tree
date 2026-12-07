% Family Tree Program in Prolog
% Facts describe parent relationships and gender.
% Rules derive children, siblings, grandparents, cousins, ancestors, and descendants.

% ---------- Basic facts ----------
male(john).
male(robert).
male(david).
male(michael).
male(james).
male(peter).

female(mary).
female(linda).
female(susan).
female(emma).
female(olivia).
female(sophia).

% ---------- Parent facts ----------
% John and Mary are the parents of Robert, Linda, and Susan.
parent(john, robert).
parent(mary, robert).
parent(john, linda).
parent(mary, linda).
parent(john, susan).
parent(mary, susan).

% Robert and Emma are the parents of David and Olivia.
parent(robert, david).
parent(emma, david).
parent(robert, olivia).
parent(emma, olivia).

% Linda and Michael are the parents of James.
parent(linda, james).
parent(michael, james).

% Susan and Peter are the parents of Sophia.
parent(susan, sophia).
parent(peter, sophia).

% ---------- Derived relationship rules ----------

% A person is a child of another person when that person is their parent.
child(Child, Parent) :-
    parent(Parent, Child).

% Two different people are siblings if they share at least one parent.
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    dif(X, Y).

% X is a grandparent of Y if X is a parent of Y's parent.
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% First cousins have parents who are siblings.
cousin(X, Y) :-
    parent(PX, X),
    parent(PY, Y),
    sibling(PX, PY),
    dif(X, Y).

% Recursive ancestor rule: a parent is an ancestor, as is any
% ancestor of that parent.
ancestor(Ancestor, Person) :-
    parent(Ancestor, Person).
ancestor(Ancestor, Person) :-
    parent(Parent, Person),
    ancestor(Ancestor, Parent).

% Recursive descendant rule: a child is a descendant, as is any
% descendant of that child.
descendant(Descendant, Person) :-
    parent(Person, Descendant).
descendant(Descendant, Person) :-
    parent(Person, Child),
    descendant(Descendant, Child).

% ---------- Example queries ----------
% ?- child(Child, john).
% ?- sibling(robert, Who).
% ?- grandparent(john, david).
% ?- cousin(david, james).
% ?- ancestor(john, sophia).
% ?- descendant(Who, john).
