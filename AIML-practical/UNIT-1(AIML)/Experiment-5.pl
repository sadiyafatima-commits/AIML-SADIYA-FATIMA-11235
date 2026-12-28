% Student marks
marks(ali, 90).
marks(sara, 75).
marks(rahul, 35).
marks(sadiya, 85).

% Classification rules
result(X, topper) :-
    marks(X, M),
    M >= 85.

result(X, average) :-
    marks(X, M),
    M >= 40,
    M < 85.

result(X, failed) :-
    marks(X, M),
    M < 40.

% Query:
% ?- result(sadiya, X).
% ?- result(X, topper).