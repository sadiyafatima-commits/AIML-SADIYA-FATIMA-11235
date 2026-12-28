% Age information
age(sadiya, 20).
age(ali, 16).
age(rahul, 25).

% Driving eligibility
driving_eligible(X) :-
    age(X, A),
    A >= 18.

% Voting eligibility
voting_eligible(X) :-
    age(X, A),
    A >= 18.

% Employment eligibility
employment_eligible(X) :-
    age(X, A),
    A >= 18.

% Query:
% ?- driving_eligible(sadiya).
% ?- voting_eligible(ali).
% ?- employment_eligible(rahul).