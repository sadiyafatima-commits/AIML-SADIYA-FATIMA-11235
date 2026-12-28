% City connections
road(delhi, agra).
road(agra, jaipur).
road(delhi, gurgaon).
road(gurgaon, jaipur).
road(jaipur, mumbai).

% Two-way roads
connected(X, Y) :- road(X, Y).
connected(X, Y) :- road(Y, X).

% Route finding
route(X, Y, [X,Y]) :-
    connected(X, Y).

route(X, Y, [X|T]) :-
    connected(X, Z),
    X \= Y,
    route(Z, Y, T).

% Query:
% ?- route(delhi, jaipur, X).