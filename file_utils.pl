/* 
====================================================
Author: Ahmed Ashraf 
Description: File utilities for BatnyCare system
Purpose: Handle dynamic saving, updating, and loading of knowledge facts
====================================================
*/

:- module(file_utils, [
    append_fact/2,
    read_facts/1,
    overwrite_facts/1,
    fact_exists/2,
    save_new_fact/2,
    save_new_question/2,
    update_or_add_fact/2
]).

:- use_module(library(readutil)).

% ----------------------------------------------------
% Append a new fact to the knowledge base file
% ----------------------------------------------------
append_fact(Fact, Value) :-
    update_or_add_fact(Fact, Value).

% ----------------------------------------------------
% Update if exists, otherwise add new
% ----------------------------------------------------
update_or_add_fact(Fact, Value) :-
    exists_file('knowledge.pl'),
    read_facts(Facts),
    ( member(fact(Fact, OldValue), Facts) ->
        ( Value > OldValue ->
            select(fact(Fact, OldValue), Facts, fact(Fact, Value), NewFacts),
            overwrite_facts(NewFacts),
            format('Updated fact ~w: ~w -> ~w~n', [Fact, OldValue, Value])
        ; format('Fact ~w already exists with higher or equal value (~w). Skipped.~n', [Fact, OldValue])
        )
    ; open('knowledge.pl', append, Stream),
      format(Stream, 'fact(~w, ~w).~n', [Fact, Value]),
      close(Stream),
      format('Added new fact to knowledge base: ~w = ~w~n', [Fact, Value])
    ).

% ----------------------------------------------------
% Read all facts currently stored in the knowledge base
% ----------------------------------------------------
read_facts(Facts) :-
    setup_call_cleanup(
        open('knowledge.pl', read, Stream),
        read_stream_to_codes(Stream, Codes),
        close(Stream)
    ),
    atom_codes(Atom, Codes),
    atomic_list_concat(Lines, '.', Atom),
    findall(F, (
        member(Line, Lines),
        sub_atom(Line, 0, _, _, 'fact('),
        atom_concat(Line, '.', L),
        term_to_atom(F, L)
    ), Facts).

% ----------------------------------------------------
% Overwrite the knowledge base with a new set of facts
% ----------------------------------------------------
overwrite_facts(Facts) :-
    open('knowledge.pl', write, Stream),
    forall(member(fact(S, V), Facts),
           format(Stream, 'fact(~w, ~w).~n', [S, V])),
    close(Stream),
    writeln('Knowledge base overwritten successfully.').

% ----------------------------------------------------
% Check if a fact already exists
% ----------------------------------------------------
fact_exists(Fact, Value) :-
    exists_file('knowledge.pl'),
    read_facts(Facts),
    member(fact(Fact, Value), Facts).

% ----------------------------------------------------
% Save a new symptom or disease dynamically
% ----------------------------------------------------
save_new_fact(Type, Name) :-
    open('knowledge.pl', append, Stream),
    format(Stream, 'fact(~w(~q), 1.0).~n', [Type, Name]),
    close(Stream),
    format('Saved new ~w: ~w~n', [Type, Name]).

% ----------------------------------------------------
% Save a new question related to a symptom dynamically
% ----------------------------------------------------
save_new_question(Symptom, QuestionText) :-
    open('questions.pl', append, Stream),
    format(Stream, 'question([_], ~q, _, medico, "~w").~n', [Symptom, QuestionText]),
    close(Stream),
    format('Saved new question for symptom: ~w -> "~w"~n', [Symptom, QuestionText]).
