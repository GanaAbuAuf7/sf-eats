% SF Eats web version. The page loads sf_eats.pl first, so the places, the rules
% and the ask/2 shell are the same as in the text version. Only the asking changes.
:- abolish(ask_user/3).

% Instead of printing the menu, we pass the question and its options to the page.
ask_user(Q, Opts, _) :- throw(need(Q, Opts)).

% What the page should show next: a question, the suggestion, or nothing found.
gui_next(ask, [A, Q, Options]) :-
    catch(once(recommend(_)), need(Q, Opts), true), nonvar(Q), !,
    question(A, Q, _),
    findall([V, L], (member(V, Opts), nice(V, L)), Options).
gui_next(done, [P, Name, Where, Others, Details]) :-
    recommend(P), !,
    place(P, Name, Where),
    findall(N, (candidate(O), O \== P, place(O, N, _)), Others),
    details(P, Details).
gui_next(none, []).

% Save an answer, start over, or go back to an earlier question.
gui_answer(A, V) :- assertz(known(yes, A, V)).
gui_reset :- retractall(known(_, _, _)).
gui_back(A) :-
    findall(B-V, known(yes, B, V), Known),
    append(Keep, [A-_|_], Known), !,
    gui_reset,
    forall(member(B-V, Keep), assertz(known(yes, B, V))).
gui_back(_).

% The answers so far and how many places still fit, for the side of the page.
gui_answers(List) :-
    findall([A, Short, L], (known(yes, A, V), short(A, Short), shown(V, L)), List).
gui_left(N) :- aggregate_all(count, candidate(_), N).

shown(any, 'Not needed') :- !.
shown(V, L) :- nice(V, L).

short(meal_time, 'Meal time').   short(dietary, 'Diet').   short(budget, 'Budget').
short(cuisine, 'Cuisine').   short(distance, 'Walk').   short(seating, 'Seating').
short(group_size, 'Group').   short(reservation, 'Booking').

% The details of the suggested place, in plain words.
details(P, Rows) :-
    findall([Short, Text],
            ( member(A, [cuisine, budget, distance, dietary, meal_time, seating, reservation]),
              info(P, Pairs), member(A = Vs, Pairs), Vs \== [],
              findall(L, (member(V, Vs), fact_word(V, L)), Ls),
              atomic_list_concat(Ls, ', ', Text), fact_name(A, Short) ),
            Rows).

fact_word(long, '20+ minutes') :- !.
fact_word(walk_in, 'Walk in, no booking') :- !.
fact_word(book_ahead, 'Book ahead') :- !.
fact_word(V, L) :- nice(V, L).
fact_name(dietary, 'Diet options') :- !.
fact_name(distance, 'Walk from res hall') :- !.
fact_name(A, S) :- short(A, S).
