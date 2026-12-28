% Winning combinations
win([X,X,X,_,_,_,_,_,_], X).
win([_,_,_,X,X,X,_,_,_], X).
win([_,_,_,_,_,_,X,X,X], X).

win([X,_,_,X,_,_,X,_,_], X).
win([_,X,_,_,X,_,_,X,_], X).
win([_,_,X,_,_,X,_,_,X], X).

win([X,_,_,_,X,_,_,_,X], X).
win([_,_,X,_,X,_,X,_,_], X).

% Check winner
winner(Board, X) :-
    win(Board, X).

% Empty positions
empty(Board, Position) :-
    nth1(Position, Board, e).

% Make a move
make_move(Board, Position, Player, NewBoard) :-
    empty(Board, Position),
    replace(Board, Position, Player, NewBoard).

replace([_|T], 1, X, [X|T]).
replace([H|T], N, X, [H|R]) :-
    N > 1,
    N1 is N - 1,
    replace(T, N1, X, R).

% Query:
% ?- winner([x,x,x,e,o,e,o,e,e], x).
% ?- make_move([e,e,e,e,e,e,e,e,e], 1, x, B).