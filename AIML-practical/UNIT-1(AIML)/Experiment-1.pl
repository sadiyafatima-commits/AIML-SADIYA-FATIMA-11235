% Student-Course Database

student(101, sadiya).
student(102, ali).
student(103, sara).

course(cse, artificial_intelligence).
course(cse, machine_learning).
course(it, python).

enrolled(101, artificial_intelligence).
enrolled(101, machine_learning).
enrolled(102, python).

% Rules
student_course(X, Y) :-
    student(X, _),
    enrolled(X, Y).

% Query:
% ?- student_course(101, X).