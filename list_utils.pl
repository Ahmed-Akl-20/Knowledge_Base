/* ====================================================
   Author: Ahmed Ashraf
   Description: Utility predicates for list operations 
   Project: TAREO (Internal Medicine Expert System)
   ==================================================== */

:- module(list_utils, [
    difference/3,
    extract_sublist_until/3,
    insert_sorted/3,
    sort_diagnoses/2,
    list_contains/2
]).

/* ----------------------------------------------------
   difference(+List1, +List2, -Result)
   Result = elements in List1 not in List2
---------------------------------------------------- */
difference(L, [], L).
difference(L1, [H|T], R) :-
    select(H, L1, L3), !,
    difference(L3, T, R).
difference(L1, [_|T], R) :-
    difference(L1, T, R).

/* ----------------------------------------------------
   extract_sublist_until(+List, +Item, -Result)
   Take sublist until reaching Item (inclusive)
---------------------------------------------------- */
extract_sublist_until([], _, []) :- !.
extract_sublist_until([Item|_], Item, [Item]) :- !.
extract_sublist_until([X|Rest], Item, [X|Out]) :-
    extract_sublist_until(Rest, Item, Out).

/* ----------------------------------------------------
   insert_sorted(+Pair, +List, -NewList)
   Insert (Diagnosis-CF) keeping descending CF order
---------------------------------------------------- */
insert_sorted(Diag-CF, [], [Diag-CF]) :- !.
insert_sorted(Diag-CF, [D2-CF2|Rest], [Diag-CF, D2-CF2|Rest]) :-
    CF > CF2, !.
insert_sorted(Diag-CF, [D2-CF2|Rest], [D2-CF2|NewRest]) :-
    insert_sorted(Diag-CF, Rest, NewRest).

/* ----------------------------------------------------
   sort_diagnoses(+List, -Sorted)
   Sort a list of Diagnosis-CF pairs by descending CF
---------------------------------------------------- */
sort_diagnoses([], []).
sort_diagnoses([Diag-CF|Rest], Sorted) :-
    partition(Rest, CF, Left, Right),
    sort_diagnoses(Left, LSorted),
    sort_diagnoses(Right, RSorted),
    append(LSorted, [Diag-CF|RSorted], Sorted).

partition([], _, [], []).
partition([D-CFD|Rest], CF, [D-CFD|L], R) :-
    CFD > CF, !, partition(Rest, CF, L, R).
partition([D-CFD|Rest], CF, L, [D-CFD|R]) :-
    partition(Rest, CF, L, R).

/* ----------------------------------------------------
   list_contains(+List, +Element)
   True if Element is a member of List
---------------------------------------------------- */
list_contains(E, [E|_]) :- !.
list_contains(E, [_|Rest]) :-
    list_contains(E, Rest).
