% Append
append_list([], L, L).
append_list([H|T], L, [H|R]) :-
    append_list(T, L, R).

% Reverse
reverse_list([], []).
reverse_list([H|T], R) :-
    reverse_list(T, RT),
    append_list(RT, [H], R).

% Member
member_list(X, [X|_]).
member_list(X, [_|T]) :-
    member_list(X, T).

% Length
list_length([], 0).
list_length([_|T], N) :-
    list_length(T, N1),
    N is N1 + 1.

% Query:
% ?- reverse_list([1,2,3], X).
% ?- member_list(2, [1,2,3]).
% ?- list_length([a,b,c], N).