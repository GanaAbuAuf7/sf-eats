% SF Eats: we ask a few questions and suggest an affordable place to eat
% near our res hall (2550 Van Ness Ave). To run it, type start. in the query box.
:- dynamic known/3.

% Our places. Each one has a name and address, plus its details for every question.
% Example: info(teaspoon, [cuisine=[cafe], budget=[cheap], ...]).
place(fueling_station, 'The Fueling Station', '2436 Polk St').
place(za, 'ZA', 'Hyde St').
place(swensens, 'Swensen\'s Ice Cream', '1999 Hyde St, closed Mondays').
place(saint_frank, 'Saint Frank Coffee', '2340 Polk St').
place(union_larder, 'Union Larder', 'Russian Hill').
place(cheese_plus, 'Cheese Plus', 'Russian Hill').
place(swan, 'Swan Oyster Depot', '1517 Polk St, cash only').
place(grubstake, 'Grubstake Diner', '1525 Pine St').
place(cordon_bleu, 'Cordon Bleu', 'Polk St, cash only').
place(aicha, 'Aicha', 'Polk St, BYOB').
place(uni, 'UNI Pizzeria', '1234 Polk St').
place(hot_sauce, 'Hot Sauce and Panko', 'Nob Hill').
place(antons, 'Anton\'s Pizza & Burgers', 'Polk St').
place(ben_thai, 'Ben Thai Cafe', 'Polk Gulch').
place(reveille, 'Cafe Reveille', '1998 Polk St').
place(teaspoon, 'Teaspoon', '2125 Polk St').
place(original_joes, 'Original Joe\'s', '601 Union St, North Beach, book on OpenTable').
place(barbara, 'Barbara Pinseria', '431 Columbus Ave, North Beach, book on OpenTable').
place(macaroni, 'Caffe Macaroni', '59 Columbus Ave, dinner Wed-Sun, book on OpenTable').
place(greco, 'Caffe Greco', '423 Columbus Ave, North Beach, cash only').
place(haraz, 'Haraz Coffee House', '1452 Franklin St').

info(fueling_station, [cuisine=[cafe], budget=[cheap], distance=[short], dietary=[vegetarian], meal_time=[breakfast,lunch], seating=[counter,takeout], group_size=[solo,group], reservation=[walk_in]]).
info(za, [cuisine=[pizza], budget=[cheap], distance=[medium], dietary=[vegetarian], meal_time=[lunch,dinner], seating=[takeout,counter], group_size=[solo,group], reservation=[walk_in]]).
info(swensens, [cuisine=[dessert], budget=[cheap], distance=[medium], dietary=[vegetarian], meal_time=[lunch,dinner], seating=[takeout], group_size=[solo,group], reservation=[walk_in]]).
info(saint_frank, [cuisine=[cafe], budget=[cheap], distance=[medium], dietary=[vegetarian,vegan], meal_time=[breakfast], seating=[counter,takeout], group_size=[solo], reservation=[walk_in]]).
info(union_larder, [cuisine=[american], budget=[moderate], distance=[medium], dietary=[vegetarian], meal_time=[lunch,dinner], seating=[sit_down], group_size=[group], reservation=[walk_in]]).
info(cheese_plus, [cuisine=[cafe], budget=[moderate], distance=[medium], dietary=[vegetarian], meal_time=[lunch], seating=[takeout], group_size=[solo,group], reservation=[walk_in]]).
info(swan, [cuisine=[seafood], budget=[moderate], distance=[medium], dietary=[], meal_time=[lunch], seating=[counter], group_size=[solo,group], reservation=[walk_in]]).
info(grubstake, [cuisine=[american], budget=[cheap], distance=[medium], dietary=[], meal_time=[late_night], seating=[sit_down], group_size=[group], reservation=[walk_in]]).
info(cordon_bleu, [cuisine=[vietnamese], budget=[cheap], distance=[medium], dietary=[], meal_time=[lunch,dinner], seating=[takeout,counter], group_size=[solo], reservation=[walk_in]]).
info(aicha, [cuisine=[moroccan], budget=[moderate], distance=[medium], dietary=[vegetarian], meal_time=[dinner], seating=[sit_down], group_size=[group], reservation=[walk_in]]).
info(uni, [cuisine=[pizza], budget=[cheap], distance=[long], dietary=[vegetarian], meal_time=[lunch,dinner], seating=[sit_down,takeout], group_size=[group], reservation=[walk_in]]).
info(hot_sauce, [cuisine=[american], budget=[cheap], distance=[long], dietary=[], meal_time=[lunch,dinner], seating=[takeout,sit_down], group_size=[group], reservation=[walk_in]]).
info(antons, [cuisine=[american], budget=[cheap], distance=[medium], dietary=[vegetarian], meal_time=[lunch,dinner], seating=[sit_down,takeout], group_size=[group], reservation=[walk_in]]).
info(ben_thai, [cuisine=[thai], budget=[cheap], distance=[medium], dietary=[vegetarian], meal_time=[lunch,dinner], seating=[sit_down], group_size=[group], reservation=[walk_in]]).
info(reveille, [cuisine=[cafe], budget=[moderate], distance=[medium], dietary=[vegetarian], meal_time=[breakfast,lunch], seating=[sit_down,takeout], group_size=[solo,group], reservation=[walk_in]]).
info(teaspoon, [cuisine=[cafe], budget=[cheap], distance=[short], dietary=[vegetarian,vegan], meal_time=[lunch,dinner], seating=[counter,takeout], group_size=[solo,group], reservation=[walk_in]]).
info(original_joes, [cuisine=[italian], budget=[moderate], distance=[long], dietary=[vegetarian], meal_time=[lunch,dinner], seating=[sit_down,takeout], group_size=[solo,group], reservation=[book_ahead]]).
info(barbara, [cuisine=[italian], budget=[moderate], distance=[long], dietary=[vegetarian], meal_time=[lunch,dinner], seating=[sit_down,takeout], group_size=[solo,group], reservation=[book_ahead]]).
info(macaroni, [cuisine=[italian], budget=[moderate], distance=[long], dietary=[vegetarian], meal_time=[dinner], seating=[sit_down], group_size=[solo,group], reservation=[book_ahead]]).
info(greco, [cuisine=[cafe], budget=[cheap], distance=[long], dietary=[vegetarian], meal_time=[breakfast,lunch,dinner,late_night], seating=[sit_down,takeout], group_size=[solo,group], reservation=[walk_in]]).
info(haraz, [cuisine=[cafe], budget=[moderate], distance=[medium], dietary=[vegetarian,halal], meal_time=[breakfast,lunch,dinner,late_night], seating=[sit_down,takeout], group_size=[solo,group], reservation=[walk_in]]).

% Does place P have value V for question A?
has(P, A, V) :- info(P, Pairs), member(A=Values, Pairs), member(V, Values).

% The 8 askables, written like engine(X) :- ask(engine, X) in class.
meal_time(X) :- ask(meal_time, X).
dietary(X) :- ask(dietary, X).
budget(X) :- ask(budget, X).
cuisine(X) :- ask(cuisine, X).
distance(X) :- ask(distance, X).
seating(X) :- ask(seating, X).
group_size(X) :- ask(group_size, X).
reservation(X) :- ask(reservation, X).

% The main rule: check meal time, diet and budget first, then the preferences.
recommend(P) :-
    place(P, _, _),
    meal_time(M),   matches(P, meal_time, M),
    dietary(D),     matches(P, dietary, D),
    budget(B),      matches(P, budget, B),
    cuisine(C),     matches(P, cuisine, C),
    distance(W),    matches(P, distance, W),
    seating(S),     matches(P, seating, S),
    group_size(G),  matches(P, group_size, G),
    reservation(R), matches(P, reservation, R).

% Does place P fit the user's answer V?
% For budget, distance and booking, a bigger answer also allows smaller ones ($$ allows $).
rank(cheap, 1).    rank(moderate, 2).
rank(short, 1).    rank(medium, 2).    rank(long, 3).
rank(walk_in, 1).  rank(book_ahead, 2).
ordered(budget).   ordered(distance).  ordered(reservation).

matches(P, _, any) :- place(P, _, _).                 % skipped question: anything fits
matches(P, dietary, none) :- place(P, _, _).          % no diet limits: anything fits
matches(P, A, Max) :- ordered(A), has(P, A, V), rank(V, R), rank(Max, M), R =< M.
matches(P, A, V) :- \+ ordered(A), V \== none, V \== any, has(P, A, V).

% Asking the user (the ask/2 shell from class, with menus added).
ask(A, V) :- known(yes, A, V), !.                                 % we already know this answer
ask(A, V) :- \+ known(yes, A, _), menuask(A, X), assertz(known(yes, A, X)), V = X.

% Some questions don't matter after certain answers, so we skip them.
irrelevant(group_size) :- known(yes, seating, takeout).
irrelevant(reservation) :- known(yes, seating, takeout).
irrelevant(reservation) :- known(yes, seating, counter).

menuask(A, any) :- irrelevant(A), !.
menuask(A, any) :- question(A, _, All), possible(A, All, Opts), \+ worth_asking(A, Opts), !.
menuask(A, X) :- question(A, Q, All), possible(A, All, Opts), ask_user(Q, Opts, X).

% Places that still fit every answer so far.
candidate(P) :- place(P, _, _), forall(known(yes, A, V), matches(P, A, V)).

% Only show the answers that still leave at least one place.
possible(_, [], []).
possible(A, [V|T], [V|Rest]) :- candidate(P), matches(P, A, V), !, possible(A, T, Rest).
possible(A, [_|T], Rest) :- possible(A, T, Rest).

% Only ask if some answer would actually rule a place out.
worth_asking(A, Opts) :- member(V, Opts), candidate(P), \+ matches(P, A, V), !.

% The questions, and friendly labels for each answer.
question(meal_time, 'What time are you eating?', [breakfast, lunch, dinner, late_night]).
question(dietary, 'Do you have any dietary restrictions?', [none, vegetarian, vegan, halal]).
question(budget, 'What\'s your budget?', [cheap, moderate]).
question(cuisine, 'What are you in the mood for?', [cafe, pizza, dessert, american, seafood, vietnamese, thai, moroccan, italian]).
question(distance, 'How far are you happy to walk from the res hall?', [short, medium, long]).
question(seating, 'How do you want to eat?', [sit_down, takeout, counter]).
question(group_size, 'Are you eating alone or with friends?', [solo, group]).
question(reservation, 'Would you rather just walk in, or are you happy to book ahead?', [walk_in, book_ahead]).

nice(breakfast, 'Breakfast').   nice(lunch, 'Lunch').   nice(dinner, 'Dinner').   nice(late_night, 'Late night').
nice(none, 'No restrictions').  nice(vegetarian, 'Vegetarian').   nice(vegan, 'Vegan').   nice(halal, 'Halal').
nice(cheap, 'Cheap').           nice(moderate, 'A bit more').
nice(cafe, 'Cafe').   nice(pizza, 'Pizza').   nice(dessert, 'Dessert').   nice(american, 'American').
nice(seafood, 'Seafood').   nice(vietnamese, 'Vietnamese').   nice(thai, 'Thai').
nice(moroccan, 'Moroccan').   nice(italian, 'Italian').
nice(short, 'Under 10 minutes').   nice(medium, '10 to 20 minutes').   nice(long, '20+ minutes (North Beach is fine)').
nice(sit_down, 'Sit down').   nice(takeout, 'Takeout').   nice(counter, 'Quick counter spot').
nice(solo, 'Just me').   nice(group, 'With friends').
nice(walk_in, 'Just walk in').   nice(book_ahead, 'Happy to book ahead').

% Show the numbered menu and read the user's number.
ask_user(Q, Opts, X) :- nl, write(Q), nl, print_menu(Opts, 1), read_choice(Opts, X).

print_menu([], _).
print_menu([V|T], N) :- nice(V, L), format('  ~w. ~w~n', [N, L]), N1 is N + 1, print_menu(T, N1).

read_choice(Opts, X) :-
    length(Opts, Len), format('Enter a number (1-~w): ', [Len]), flush_output,
    read_line_to_string(user_input, S),
    check_choice(S, Opts, X).

check_choice(end_of_file, _, _) :- !, fail.
check_choice(S, Opts, X) :- number_string(N, S), integer(N), nth1(N, Opts, X), !.   % a valid number
check_choice(_, Opts, X) :-
    length(Opts, Len), format('Please type a number between 1 and ~w.~n', [Len]), read_choice(Opts, X).

% Start here: run the questions and print the suggestion.
start :-
    retractall(known(_, _, _)),
    format('~nHungry? Answer a few questions and I\'ll suggest a place near the res hall.~n'),
    recommend(P), !,
    place(P, Name, Where), format('~n>> Try ~w (~w).~n', [Name, Where]),
    findall(N, (candidate(O), O \== P, place(O, N, _)), Others),
    print_others(Others),
    format('~nType start. to search again.~n').
start :- format('~nSorry, nothing in our list fits those answers.~nType start. to search again.~n').

print_others([]).
print_others([N|T]) :- write('   Also a good fit: '), print_names([N|T]), write('.'), nl.
print_names([N]) :- write(N).
print_names([N, M|T]) :- write(N), write(', '), print_names([M|T]).
