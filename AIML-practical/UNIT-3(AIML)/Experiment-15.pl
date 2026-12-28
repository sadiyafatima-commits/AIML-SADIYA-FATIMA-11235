% Knowledge Base

human(socrates).

mortal(X) :-
    human(X).

% Resolution-based query
prove_mortal(X) :-
    human(X),
    mortal(X).

% Another example

parent(john, mary).
parent(mary, sam).

ancestor(X, Y) :-
    parent(X, Y).

ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

% Query:
% ?- prove_mortal(socrates).
% ?- ancestor(john, sam).