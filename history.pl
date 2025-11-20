/* ====================================================
   history.pl  
   Responsible for saving and loading patient histories
   Works with: engine.pl
   Output file: patient_history.pl
   ==================================================== */

:- module(history, [
    save_patient_history/3,
    show_all_history/0
]).

:- dynamic patient_history/4.

/* ----------------------------------------------------
   Save patient diagnosis to patient_history.pl
---------------------------------------------------- */
save_patient_history(Name, Disease, Treatment) :-
    get_time(Timestamp),
    format_time(atom(Date), '%Y-%m-%d %H:%M:%S', Timestamp),
    ensure_history_file_exists,
    assertz(patient_history(Name, Disease, Treatment, Date)),
    open('patient_history.pl', append, Stream),
    format(Stream, "patient_history('~w', '~w', '~w', '~w').~n",
           [Name, Disease, Treatment, Date]),
    close(Stream),
    format("🩺 تم حفظ سجل المريض: ~w - التاريخ: ~w~n", [Name, Date]).

/* ----------------------------------------------------
   Show all saved history entries
---------------------------------------------------- */
show_all_history :-
    ensure_history_file_exists,
    consult('patient_history.pl'),
    forall(patient_history(Name, Disease, Treatment, Date),
        format("👤 الاسم: ~w | 💡 المرض: ~w | 💊 العلاج: ~w | 📅 التاريخ: ~w~n",
               [Name, Disease, Treatment, Date])).

/* ----------------------------------------------------
   Ensure patient_history.pl exists (auto-generate)
---------------------------------------------------- */
ensure_history_file_exists :-
    ( exists_file('patient_history.pl') ->
        true
    ; open('patient_history.pl', write, Stream),
      format(Stream, "/* ملف تلقائي لتخزين تاريخ المرضى */~n", []),
      format(Stream, ":- dynamic patient_history/4.~n~n", []),
      close(Stream),
      writeln('📁 تم إنشاء ملف patient_history.pl تلقائيًا.')
    ).
