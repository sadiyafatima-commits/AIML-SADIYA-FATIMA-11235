% Faculty
faculty(teacher1, computer_science).
faculty(teacher2, mathematics).
faculty(teacher3, physics).

% Subjects
subject(ai, teacher1).
subject(math, teacher2).
subject(physics, teacher3).

% Classrooms
classroom(room101, ai).
classroom(room102, math).
classroom(room103, physics).

% Timetable
timetable(monday, 9, ai).
timetable(tuesday, 10, math).
timetable(wednesday, 11, physics).

% Rules
faculty_subject(F, S) :-
    faculty(F, _),
    subject(S, F).

class_location(S, R) :-
    classroom(R, S).

% Query:
% ?- faculty_subject(teacher1, X).
% ?- class_location(ai, X).