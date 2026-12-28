% Jug capacities: 4 litres and 3 litres

% State: (Jug1, Jug2)

move((X,Y), (4,Y)) :- X < 4.
move((X,Y), (X,3)) :- Y < 3.

move((X,Y), (0,Y)) :- X > 0.
move((X,Y), (X,0)) :- Y > 0.

move((X,Y), (NX,NY)) :-
    X > 0,
    Y < 3,
    T is min(X, 3-Y),
    NX is X-T,
    NY is Y+T.

move((X,Y), (NX,NY)) :-
    Y > 0,
    X < 4,
    T is min(Y, 4-X),
    NX is X+T,
    NY is Y-T.

% Search
water_jug(State, Goal, _, [State]) :-
    State = Goal.

water_jug(State, Goal, Visited, [State|Path]) :-
    move(State, Next),
    \+ member(Next, Visited),
    water_jug(Next, Goal, [Next|Visited], Path).

% Query:
% ?- water_jug((0,0), (2,_), [(0,0)], Path).