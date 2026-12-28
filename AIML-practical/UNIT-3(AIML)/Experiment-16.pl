% Semantic Network
animal(dog).
animal(cat).

mammal(dog).
mammal(cat).

has_fur(dog).
has_fur(cat).

% Forward Chaining
warm_blooded(X) :-
    mammal(X).

can_be_pet(X) :-
    animal(X),
    has_fur(X).

% Backward Chaining
is_mammal(X) :-
    mammal(X).

is_animal(X) :-
    animal(X).

% Query:
% ?- warm_blooded(dog).
% ?- can_be_pet(cat).
% ?- is_mammal(dog).