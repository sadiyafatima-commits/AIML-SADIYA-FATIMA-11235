% States and their values
value(a, 2).
value(b, 5).
value(c, 8).
value(d, 6).
value(e, 10).

% Neighbours
neighbor(a, b).
neighbor(b, c).
neighbor(c, d).
neighbor(c, e).

% Hill Climbing
hill_climb(Current, Best) :-
    value(Current, V),
    findall(X, neighbor(Current, X), Neighbors),
    best_neighbor(Neighbors, Next),
    value(Next, NV),
    NV > V,
    !,
    hill_climb(Next, Best).

hill_climb(Current, Current).

% Find best neighbour
best_neighbor([H|T], Best) :-
    best_helper(T, H, Best).

best_helper([], Best, Best).
best_helper([H|T], Current, Best) :-
    value(H, V1),
    value(Current, V2),
    (V1 > V2 -> New = H ; New = Current),
    best_helper(T, New, Best).

% Query:
% ?- hill_climb(a, X).