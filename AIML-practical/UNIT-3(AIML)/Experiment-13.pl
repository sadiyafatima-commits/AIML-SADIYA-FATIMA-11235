% Symptoms
symptom(sadiya, fever).
symptom(sadiya, cough).
symptom(sadiya, fatigue).

symptom(ali, fever).
symptom(ali, headache).

% Diagnosis rules
disease(X, flu) :-
    symptom(X, fever),
    symptom(X, cough),
    symptom(X, fatigue).

disease(X, common_cold) :-
    symptom(X, cough),
    symptom(X, sneezing).

disease(X, viral_infection) :-
    symptom(X, fever),
    symptom(X, headache).

% Query:
% ?- disease(sadiya, X).
% ?- disease(ali, X).