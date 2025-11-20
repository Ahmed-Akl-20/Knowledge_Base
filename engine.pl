/*
TAREO engine.pl  
Loads: knowledge.pl, questions.pl, explanations.pl, file_utils.pl, history.pl
Usage:
?- [engine].
?- start.
====================================================
*/

:- set_prolog_flag(verbose, silent).

% ----------------------------------------------------
% Load required files (must be in same folder)
% ----------------------------------------------------
:- catch((consult('knowledge.pl')), E, (format('Error consulting knowledge.pl: ~w~n', [E]), fail)).
:- catch((consult('questions.pl')), E2, (format('Error consulting questions.pl: ~w~n', [E2]), fail)).
:- catch((consult('explanations.pl')), E3, (format('Warning: explanations.pl مش متحمل أو فيه مشكلة: ~w~n', [E3]), true)).
:- catch((consult('file_utils.pl')), E4, (format('Warning: file_utils.pl مش متحمل أو فيه مشكلة: ~w~n', [E4]), true)).
:- catch((consult('history.pl')), E5, (format('Warning: history.pl مش متحمل أو فيه مشكلة: ~w~n', [E5]), true)).

% ----------------------------------------------------
% Session facts
% ----------------------------------------------------
:- dynamic session_answered/2.
:- dynamic session_certainty/2.
:- dynamic session_measure/2.

% ----------------------------------------------------
% Start interactive session
% ----------------------------------------------------
start :-
    writeln('--- نظام بطني كير بدأ يشتغل ---'),
    writeln('جاوب بـ نعم / لا (أو y / n)'),
    nl,
    clear_session,
    writeln('اسم المريض؟'),
    read_line_to_string(user_input, Name),
    normalize_space(string(PatientName), Name),
    ask_general_questions,
    nl,
    ask_disease_questions,
    nl,
    diagnose(PatientName),
    learn_from_user_auto,
    writeln('تم تحديث قاعدة المعرفة بالكامل.').

% ----------------------------------------------------
% Clear session data
% ----------------------------------------------------
clear_session :-
    retractall(session_answered(_, _)),
    retractall(session_certainty(_, _)),
    retractall(session_measure(_, _)),
    ( current_predicate(explanation:present_symptom/2) ->
        catch(retractall(explanation:present_symptom(_, _)), _, true)
    ; true ),
    ( current_predicate(explanation:present_measure/2) ->
        catch(retractall(explanation:present_measure(_, _)), _, true)
    ; true ).

% ----------------------------------------------------
% Ask general questions
% ----------------------------------------------------
ask_general_questions :-
    findall((Sym,Text), question([0], Sym, _, medico, Text), Qs),
    ( Qs = [] -> writeln('مافيش أسئلة عامة.') ; ask_pairs(Qs) ).

% ----------------------------------------------------
% Ask disease-specific questions
% ----------------------------------------------------
ask_disease_questions :-
    findall(Sym, question([_], Sym, _, medico, _), SymsRaw),
    sort(SymsRaw, Syms),
    ( Syms = [] -> writeln('مافيش أسئلة أمراض.') ; ask_atoms(Syms) ).

% ----------------------------------------------------
% Question helpers
% ----------------------------------------------------
ask_pairs([]).
ask_pairs([(Sym,Text)|Rest]) :-
    ask_one(Sym, Text),
    ask_pairs(Rest).

ask_atoms([]).
ask_atoms([Sym|Rest]) :-
    ( question([_], Sym, _, medico, Text) -> true ; atom_string(Sym, Text) ),
    ask_one(Sym, Text),
    ask_atoms(Rest).

ask_one(Sym, Text) :-
    format('س: ~w~n', [Text]),
    prompt_yesno(Ans),
    ( Ans == yes ->
        prompt_certainty(CF),
        assertz(session_answered(Sym, yes)),
        assertz(session_certainty(Sym, CF)),
        ( \+ fact_exists(Sym, CF) -> append_fact(Sym, CF) ; true )
    ; assertz(session_answered(Sym, no))
    ).

% ----------------------------------------------------
% Input handling
% ----------------------------------------------------
prompt_yesno(Ans) :-
    read_line_to_string(user_input, Raw),
    normalize_space(string(S), Raw),
    string_lower(S, SL),
    ( SL = "" -> prompt_yesno(Ans)
    ; (member(SL, ["y","yes","ن","نعم","1","true"]) -> Ans = yes ; Ans = no)
    ).

prompt_certainty(CF) :-
    writeln('دخل درجة التأكد (من 0 لـ100) أو دوس Enter لو متأكد تمام.'),
    read_line_to_string(user_input, Raw),
    normalize_space(string(S), Raw),
    ( S == "" -> CF = 1.0
    ; catch(number_string(N, S), _, fail) ->
        ( N =< 0 -> CF = 0.0 ; (N > 1 -> CF is N / 100 ; CF is N) )
    ; CF = 1.0 ).

% ----------------------------------------------------
% Perform diagnosis
% ----------------------------------------------------
diagnose(PatientName) :-
    ( current_predicate(explanation:explain_auto/0) ->
        explanation:explain_auto,
        ( current_predicate(explanation:final_diagnosis/1),
          explanation:final_diagnosis(Disease) ->
            writeln('💡 التشخيص المبدئي:'), writeln(Disease)
        ; writeln('ماقدرناش نحدد التشخيص بدقة.') ),
        ( current_predicate(explanation:final_treatment/1),
          explanation:final_treatment(Treatment) ->
            writeln('💊 العلاج المقترح:'), writeln(Treatment)
        ; writeln('مافيش علاج محدد دلوقتي.') ),
        % حفظ الجلسة في التاريخ
        ( current_predicate(history:save_patient_history/3) ->
            catch(history:save_patient_history(PatientName, Disease, Treatment), _, true)
        ; writeln('⚠️ ماقدرناش نحفظ التاريخ (history.pl مش متحمل).') )
    ; writeln('⚠️ ملف الشرح (explanations.pl) مش متحمل.')
    ).

% ----------------------------------------------------
% Add measures manually
% ----------------------------------------------------
add_measure(Test, Value) :-
    assertz(session_measure(Test, Value)),
    ( current_predicate(explanation:present_measure/2) ->
        catch(assertz(explanation:present_measure(Test, Value)), _, true)
    ; catch(assertz(present_measure(Test, Value)), _, true) ),
    format('تم تسجيل القيمة ~w = ~w~n', [Test, Value]).

% ----------------------------------------------------
% Auto-learn new info (symptoms, diseases, questions)
% ----------------------------------------------------
learn_from_user_auto :-
    writeln('هل فيه أعراض جديدة المريض قالها ومش في النظام؟'),
    read_line_to_string(user_input, S1),
    string_lower(S1, L1),
    ( sub_string(L1, 0, _, _, "y") ; sub_string(L1, 0, _, _, "نعم") ) ->
        writeln('اكتب اسم العرض الجديد:'),
        read(NewSymptom),
        save_new_fact(symptom, NewSymptom),
        writeln('تم حفظ العرض الجديد.')
    ; true ),

    writeln('هل واجهت مرض جديد مش موجود في النظام؟'),
    read_line_to_string(user_input, S2),
    string_lower(S2, L2),
    ( sub_string(L2, 0, _, _, "y") ; sub_string(L2, 0, _, _, "نعم") ) ->
        writeln('اكتب اسم المرض الجديد:'),
        read(NewDisease),
        save_new_fact(disease, NewDisease),
        writeln('تم حفظ المرض الجديد.')
    ; true ),

    writeln('هل تحب تضيف سؤال جديد للنظام؟'),
    read_line_to_string(user_input, S3),
    string_lower(S3, L3),
    ( sub_string(L3, 0, _, _, "y") ; sub_string(L3, 0, _, _, "نعم") ) ->
        writeln('اكتب نص السؤال الجديد:'),
        read(NewQuestionText),
        writeln('اربط السؤال ده بعرض معين (اكتب اسم العرض):'),
        read(Symptom),
        save_new_question(Symptom, NewQuestionText),
        writeln('تم حفظ السؤال الجديد.')
    ; true ),

    writeln('تم تحديث قاعدة المعرفة والأسئلة بنجاح.').
