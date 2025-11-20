/*
====================================================
explanation.pl  -- TAREO Smart Explanation Module
By Ahmed Ashraf & MyTeam
Purpose: bilingual (Arabic colloquial + English) deep explanations
Exports: explain/2, explain_auto/0, explainQuestion/2
====================================================
*/
%بيخلى الموديل يفسّر للمريض سبب التشخيص ويعرضله منطقه في التفكير. 

/*
شرح معنى كل سؤال بيتسأله للمريض (عشان المريض يفهم ليه الدكتور بيسأله).
→ وده بيتعمل من خلال explainQuestion/2.

شرح نتيجة التشخيص نفسها بعد ما النظام يستنتجها.
→ وده بيتعمل من خلال explain/2 و explain_auto/0.

تحليل الأعراض اللي ظهرت أو اختفت، والمقارنة بين التشخيصات المحتملة.
→ بيحسب نقاط (Scores) لكل مرض، ويقول ليه مرض معين هو المرجّح.
*/

:- module(explanation, [
    explainQuestion/2,      % مسؤول عن شرح كل سؤال بيتسأله المريض علشان يفهم ليه الموديل بيسأله السؤال ده 
    explain/2,              % شرح نتيجة التشخيص نفسها بعد ما النظام يستنتجها
    explain_auto/0,         % شرح نتيجة التشخيص نفسها بعد ما النظام يستنتجها
    present_symptom/2,
    present_measure/2
]).

:- dynamic present_symptom/2.    % present_symptom(SymAtom, CF).  CF in 0..1 (or 0..100)
:- dynamic present_measure/2.    % present_measure(TestName, Value).

% allow linking to symptom_label/2 from knowledge.pl
:- multifile symptom_label/2.

% ----------------------------
% Simple explainQuestion facts (bilingual: arabic colloquial | English)
% Add or extend as needed for more symptom atoms used in knowledge.pl
% بتشرح السؤال اللي بيتسأله المريض لما النظام يستفسر عن عرض معين

% ----------------------------


explainQuestion(pain_location,
  'موقع الوجع بيساعد الدكتور يحدد العضو المصاب — قلّي الوجع فوق؟ تحت؟ شمال ولا يمين؟ | The location of pain helps localize the affected organ — tell me where it hurts (upper/lower, left/right).').

explainQuestion(diarrhea,
  'الإسهال ممكن يكون بسبب عدوى أو حساسية أو مشكلة في الأمعاء — بنسأل عشان نعرف لو محتاج سوائل أو مضاد حيوي. | Diarrhea can be due to infection, allergy or bowel issues — we ask to decide on fluids, tests or antibiotics.').

explainQuestion(vomiting,
  'القيء قد يؤدي لجفاف أو يكون علامة على تسمم أو التهاب — الدكتور يسأل عن وقت البداية ووجود دم أو ألم مصاحب. | Vomiting may cause dehydration or indicate poisoning/infection — ask about onset, blood, and other pain.').

explainQuestion(fever,
  'الحرارة عادة بتدل على عدوى أو التهاب — لازم نعرف مدتها واذا كانت عالية جداً. | Fever usually indicates infection/inflammation — need duration and degree.').

explainQuestion(jaundice,
  'الاصفرار في العين أو الجلد ممكن يدل على مشكلة في الكبد أو المرارة — يحتاج تحليل وظائف كبد. | Jaundice suggests liver or biliary disease — requires liver function tests.').

explainQuestion(bloating,
  'الانتفاخ ممكن يكون غازات او احتباس سوائل او انسداد جزئي — الدكتور هيسأل عن علاقته بالأكل. | Bloating may be gas, fluid, or partial obstruction — relation to meals is asked.').

explainQuestion(weight_loss,
  'لو الوزن نزل من غير سبب ده ممكن يدل على مشكلة مزمنة ولازم استقصاء. | Unexplained weight loss may indicate chronic disease and needs investigation.').

explainQuestion(nausea,
  'الغثيان علامة عامة — بنسأل لو هو صاحبه قيء وهل في ألم. | Nausea is general — ask if accompanied by vomiting or pain.').

explainQuestion(blood_in_stool,
  'وجود دم في البراز مهم جدًا — ممكن يدل على نزيف معوي أو قرحة أو ورم — يلزم فحص عاجل. | Blood in stool is critical — may indicate GI bleed, ulcer or tumor — urgent tests required.').

explainQuestion(chest_pain,
  'ألم الصدر مهم جدًا — ممكن يكون قلبي أو رئوي أو هضمي — الدكتور يسأل عن الإشعاع والتنفس. | Chest pain is critical — could be cardiac, pulmonary or GI — ask about radiation and breathing.').

% Add more explainQuestion entries when you add new symptom atoms in knowledge.pl

% ----------------------------
% Helper: collect present symptoms as a list of atoms
% ----------------------------
get_present_symptom_atoms(Atoms) :-
    findall(S, (present_symptom(S, CF), number(CF), CF > 0), Raw),
    sort(Raw, Atoms).

% ----------------------------
% Helper: try to map various forms of rule symptom to canonical atom
% (supports atoms, quoted strings, and matching symptom_label text)
% ----------------------------
match_symptom_atom(RuleSym, Atom) :-
    (   atom(RuleSym),
        symptom_label(RuleSym, _)    % exact atom mapping exists
    ->  Atom = RuleSym
    ;   % if RuleSym is an atom that contains spaces (string-like), try to match label contains substring
        atom(RuleSym),
        atom_string(RuleSym, RStr),
        symptom_label(Cand, Label),
        sub_string(Label, _, _, _, RStr)
    ->  Atom = Cand
    ;   % if RuleSym is a string (in some Prolog dumps), try same matching
        string(RuleSym),
        symptom_label(Cand2, Label2),
        sub_string(Label2, _, _, _, RuleSym)
    ->  Atom = Cand2
    ;   % fallback: return RuleSym as-is
        Atom = RuleSym
    ).

% ----------------------------
% compute_or_estimate_score(+DiseaseInternalID, +PresentSymAtoms, -Score)
% Uses compute_score/3 from knowledge.pl if available; otherwise estimates
% by summing weight * symptom_certainty (CF normalized to 0..1)
% ----------------------------
compute_or_estimate_score(Disease, PresentAtoms, Score) :-
    (   current_predicate(compute_score/3) ->
        catch(compute_score(Disease, PresentAtoms, Score), _, fail)
    ;   fail
    ), !.

compute_or_estimate_score(Disease, PresentAtoms, Score) :-
    (   disease(Disease, _, _, diagnostic_rules(Rules), _, _) ->
        findall(Contrib,
            ( member((has_symptom(RS), W), Rules),
              match_symptom_atom(RS, Atom),
              (   member(Atom, PresentAtoms) -> present_symptom(Atom, CF) ; CF = 0 ),
              number(CF),
              (CF > 1 -> CFNorm is CF / 100 ; CFNorm is CF),
              Contrib is W * CFNorm
            ),
            Contribs),
        ( Contribs = [] -> Score = 0 ; sum_list(Contribs, Score) )
    ;   Score = 0
    ).

% ----------------------------
% collect_missing_key_symptoms(+Disease, +PresentAtoms, -MissingList)
% Return list of symptom atoms with their weight that are NOT present and have significant weight
% ----------------------------
collect_missing_key_symptoms(Disease, PresentAtoms, Missing) :-
    ( disease(Disease, _, _, diagnostic_rules(Rules), _, _) ->
        findall(Sym-Weight,
            ( member((has_symptom(RS), Weight), Rules),
              match_symptom_atom(RS, Sym),
              \+ member(Sym, PresentAtoms),
              Weight > 0.15
            ),
            Missing0),
        sort(Missing0, Missing)
    ; Missing = []
    ).

% ----------------------------
% explain(+DiagnosisInternalID, +DiagCF)
% Prints bilingual explanation + evidence + reasons for excluding main competing diagnoses
% ----------------------------
explain(Diagnosis, DiagCF) :-
    get_present_symptom_atoms(PresentAtoms),
    % compute scores for all diseases
    findall(D-Score,
        ( disease(D, _, _, _, _, _),
          compute_or_estimate_score(D, PresentAtoms, Score)
        ),
        Pairs),
    sort(2, @>=, Pairs, SortedPairs),   % sort by Score desc
    % print header
    format('~n--- BatnyCare Explanation / توضيح BatnyCare ---~n', []),
    ( disease(Diagnosis, name(EName,AName), _, _, _, _) ->
        format('Diagnosis / التشخيص: ~w  |  ~w~n', [EName, AName])
    ;   format('Diagnosis / التشخيص: ~w~n', [Diagnosis])
    ),
    format('Confidence / مستوى التأكد: ~w~n~n', [DiagCF]),
    % show supporting symptoms (those present and used)
    ( PresentAtoms \= [] ->
        format('Supporting evidence (symptoms) / الأدلة من الأعراض:~n', []),
        show_supporting_symptoms(PresentAtoms)
    ;   format('No symptom data recorded / لا توجد بيانات أعراض مسجلة.~n', [])
    ),
    nl,
    % show computed scores for top competitors
    format('Other candidate diagnoses (scores) / تشخيصات أخرى محتملة (الدرجات):~n', []),
    print_top_candidates(SortedPairs, Diagnosis),
    nl,
    % Explain why others were excluded (missing key symptoms)
    format('Why some diagnoses were excluded / لماذا تم استبعاد بعض التشخيصات:~n', []),
    explain_exclusions(SortedPairs, Diagnosis, PresentAtoms),
    nl,
    % show measures if any
    ( findall(Test-Val, present_measure(Test, Val), Measures), Measures \= [] ->
        format('Recorded tests / الفحوصات المسجلة:~n', []),
        showExams(Measures)
    ;   true
    ),
    nl,
    format('Notes / ملاحظات: هذا شرح آلي ويجب تأكيده بزيارة طبية وفحوصات عند الحاجة. | This is an automated explanation and should be confirmed by a physician and tests when required.~n', []).

% ----------------------------
% show_supporting_symptoms(+PresentAtoms)
% For each present symptom, show label (if available) and the CF
% ----------------------------
show_supporting_symptoms([]) :- !.
show_supporting_symptoms([Sym | Rest]) :-
    ( present_symptom(Sym, CF) -> true ; CF = 'unknown' ),
    ( symptom_label(Sym, Label) ->
        format('  --> ~w    (certainty: ~w)~n', [Label, CF])
    ;   format('  --> ~w    (certainty: ~w)~n', [Sym, CF])
    ),
    show_supporting_symptoms(Rest).

% ----------------------------
% print_top_candidates(+SortedPairs, +PrimaryDiagnosis)
% Print up to top 6 candidates with their scores, highlighting the chosen diagnosis
% ----------------------------
print_top_candidates(_, _) :- fail.   % placeholder to avoid unused warning (actual printing below)

print_top_candidates(SortedPairs, Primary) :-
    take_n(SortedPairs, 6, Top6),
    ( Top6 = [] -> format('  (no candidates)~n', []) ; true ),
    print_candidates_list(Top6, Primary).

print_candidates_list([], _).
print_candidates_list([D-S | Rest], Primary) :-
    ( D == Primary ->
        Prefix = '* '
    ; Prefix = '  '
    ),
    ( disease(D, name(E,A), _, _, _, _) ->
        format('~w~w  |  ~w : score = ~w~n', [Prefix, E, A, S])
    ;   format('~w~w : score = ~w~n', [Prefix, D, S])
    ),
    print_candidates_list(Rest, Primary).

% ----------------------------
% explain_exclusions(+SortedPairs, +PrimaryDiagnosis, +PresentAtoms)
% For other top candidates, list missing key symptoms that lowered their score
% ----------------------------
explain_exclusions(Pairs, Primary, PresentAtoms) :-
    findall(D-S, (member(D-S, Pairs), D \= Primary), Others),
    take_n(Others, 6, TopOthers),
    ( TopOthers = [] -> format('  No other candidates to compare. / لا توجد تشخيصات أخرى للمقارنة.~n', []) ; explain_each_exclusion(TopOthers, PresentAtoms) ).

explain_each_exclusion([], _).
explain_each_exclusion([D-S | Rest], PresentAtoms) :-
    ( disease(D, name(EName,AName), _, _, _, _) ->
        format('Diagnosis candidate: ~w  |  ~w  (score: ~w)~n', [EName, AName, S])
    ;   format('Diagnosis candidate: ~w  (score: ~w)~n', [D, S])
    ),
    collect_missing_key_symptoms(D, PresentAtoms, Missing),
    ( Missing = [] ->
        format('  -> Main reason: lack of matching high-weight symptoms or low reported certainty. | السبب الرئيسي: عدم وجود أعراض مهمة متطابقة أو ثقة منخفضة في الأعراض المسجلة.~n', [])
    ;   format('  -> Missing key symptoms that reduce confidence:~n', []),
        show_missing(Missing)
    ),
    nl,
    explain_each_exclusion(Rest, PresentAtoms).

show_missing([]).
show_missing([Sym-W | Rest]) :-
    ( symptom_label(Sym, Label) ->
        format('     --> ~w   (expected weight: ~w)~n', [Label, W])
    ;   format('     --> ~w   (expected weight: ~w)~n', [Sym, W])
    ),
    show_missing(Rest).

% helper: take first N elements
take_n(_, 0, []) :- !.
take_n([], _, []) :- !.
take_n([H|T], N, [H|T2]) :-
    N > 0,
    N1 is N - 1,
    take_n(T, N1, T2).

% showExams(+ListOfTest-Value)
showExams([]) :- !.
showExams([Test-Value | Rest]) :-
    format('  --> ~w : ~w~n', [Test, Value]),
    showExams(Rest).

% ----------------------------
% explain_auto/0
% Convenience: compute the top-scoring disease automatically and call explain/2
% ----------------------------
explain_auto :-
    get_present_symptom_atoms(PresentAtoms),
    findall(D-S,
        ( disease(D, _, _, _, _, _),
          compute_or_estimate_score(D, PresentAtoms, S)
        ),
        Pairs),
    ( Pairs = [] ->
        format('No diseases defined in knowledge base or no scoring possible. / لا توجد أمراض معرفة أو لا يمكن حساب الدرجات.~n', [])
    ; sort(2, @>=, Pairs, Sorted),
      Sorted = [BestD-BestS | _],
      explanation:explain(BestD, BestS)
    ).


% ====================================================
% End of explanation.pl
% ====================================================
