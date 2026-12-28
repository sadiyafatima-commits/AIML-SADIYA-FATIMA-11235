% Student interests
interest(sadiya, artificial_intelligence).
interest(sadiya, programming).
interest(ali, networking).

% Student skills
skill(sadiya, python).
skill(sadiya, mathematics).
skill(ali, networking).

% Courses
course(ai, artificial_intelligence).
course(machine_learning, mathematics).
course(web_development, programming).
course(cyber_security, networking).

% Recommendation rules
recommend(Student, Course) :-
    interest(Student, Subject),
    course(Course, Subject).

% Query:
% ?- recommend(sadiya, X).
% ?- recommend(ali, X).