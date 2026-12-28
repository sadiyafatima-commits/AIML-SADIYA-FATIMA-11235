% Initial arrangement
on(a, table).
on(b, a).
on(c, table).

% Clear blocks
clear(b).
clear(c).

% Rules
can_move(X, table) :-
    clear(X).

can_move(X, Y) :-
    clear(X),
    clear(Y),
    X \= Y.

% Move block
move(X, table) :-
    can_move(X, table).

move(X, Y) :-
    can_move(X, Y).

% Query:
% ?- can_move(b, table).
% ?- can_move(c, a).