% Bayesian probability example

% P(Disease)
prior(0.01).

% P(Positive Test | Disease)
sensitivity(0.90).

% P(Positive Test | No Disease)
false_positive(0.05).

% Bayes Theorem
bayes(Result) :-
    prior(PD),
    sensitivity(S),
    false_positive(F),
    P is (S * PD) /
         ((S * PD) + (F * (1-PD))),
    Result is P * 100.

% Query:
% ?- bayes(X).