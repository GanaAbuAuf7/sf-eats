% SF Eats GUI back end. The web page loads sf_eats.pl first, so the knowledge
% base, the main rule and the ask/2 shell are exactly the same as in the text
% version. This file only changes how a question reaches the user.

% In the text version ask_user/3 prints a menu and reads a number. Here the page
% shows the menu, so asking stops and passes the question to the page.
:- abolish(ask_user/3).
ask_user(Q, Opts, _) :- throw(need(Q, Opts)).

% gui_next(Kind, Data): what the page should show next.
% Prolog runs the same recommend/1 rule as the text version. If it needs an
% answer it does not have yet, the page gets that question and its options.
gui_next(ask, [A, Q, Options]) :-
    catch((recommend(_) -> fail ; fail), need(Q, Opts), true), !,
    question(A, Q, _),
    findall([V, L], (member(V, Opts), nice(V, L)), Options).
gui_next(done, [P, Name, Where, Others, Details]) :-
    recommend(P), !,
    place(P, Name, Where),
    findall(N, (candidate(O), O \== P, place(O, N, _)), Others),
    details(P, Details).
gui_next(none, []).

% The page saves each answer the same way the text version does.
gui_answer(A, V) :- assertz(known(yes, A, V)).
gui_reset :- retractall(known(_, _, _)).

% Go back to just before question A was answered.
gui_back(A) :-
    findall(B-V, known(yes, B, V), Known),
    append(Keep, [A-_|_], Known), !,
    gui_reset,
    forall(member(B-V, Keep), assertz(known(yes, B, V))).
gui_back(_).

% What the page shows beside the question: the answers so far (skipped
% questions included) and how many places still fit.
gui_answers(List) :-
    findall([A, Short, L], (known(yes, A, V), short(A, Short), shown(V, L)), List).
gui_left(N) :- aggregate_all(count, candidate(_), N).

shown(any, 'Not needed') :- !.
shown(V, L) :- nice(V, L).

short(meal_time, 'Meal time').   short(dietary, 'Diet').   short(budget, 'Budget').
short(cuisine, 'Cuisine').   short(distance, 'Walk').   short(seating, 'Seating').
short(group_size, 'Group').   short(reservation, 'Booking').

% The facts about the recommended place, in plain words.
details(P, Rows) :-
    findall([Short, Text],
            ( member(A, [cuisine, budget, distance, dietary, meal_time, seating, reservation]),
              info(P, Pairs), member(A = Vs, Pairs), Vs \== [],
              findall(L, (member(V, Vs), fact_word(V, L)), Ls),
              atomic_list_concat(Ls, ', ', Text), fact_name(A, Short) ),
            Rows).

% Wording for facts about a place (the menus word some answers for the user).
fact_word(long, '20+ minutes') :- !.
fact_word(walk_in, 'Walk in, no booking') :- !.
fact_word(book_ahead, 'Book ahead') :- !.
fact_word(V, L) :- nice(V, L).
fact_name(dietary, 'Diet options') :- !.
fact_name(distance, 'Walk from res hall') :- !.
fact_name(A, S) :- short(A, S).
