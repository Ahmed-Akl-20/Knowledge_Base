/* 
====================================================
TAREO uncertainty.pl  
Handles reasoning under uncertainty (درجة التأكد من الأعراض والتشخيص)
Compatible with BatnyCare internal medicine & digestive system project.

Author: Ahmed Ashraf 
====================================================
*/

:- module(uncertainty, [
    combine_certainty/3,
    adjust_certainty/3,
    show_certainty_level/1
]).

% ----------------------------------------------------
% combine_certainty(CF1, CF2, CFout)
% بتجمع درجتين تأكد (زي لما عرضين بيدعموا نفس المرض)
% ----------------------------------------------------
combine_certainty(CF1, CF2, CFout) :-
    CFout is CF1 + CF2 * (1 - CF1).

% ----------------------------------------------------
% adjust_certainty(BaseCF, Weight, AdjustedCF)
% بتعدل درجة التأكد على حسب قوة أو ضعف العرض
% ----------------------------------------------------
adjust_certainty(BaseCF, Weight, AdjustedCF) :-
    AdjustedCF is BaseCF * Weight.

% ----------------------------------------------------
% show_certainty_level(CF)
% بتعرض وصف بشري بسيط لدرجة التأكد
% ----------------------------------------------------
show_certainty_level(CF) :-
    ( CF >= 0.85 ->
        writeln("✅ متأكد بنسبة كبيرة جداً (احتمال شبه مؤكد).")
    ; CF >= 0.6 ->
        writeln("🙂 في احتمال كبير بس محتاج تأكيد أكتر.")
    ; CF >= 0.3 ->
        writeln("🤔 احتمال ضعيف شوية، خليك متابع.")
    ; writeln("⚠️ احتمال ضعيف جداً أو شبه منعدم.")
    ).

% ----------------------------------------------------
% مثال استخدام:
% ?- combine_certainty(0.7, 0.5, CFout).
% ?- adjust_certainty(0.8, 0.9, CFadj).
% ?- show_certainty_level(0.75).
% ----------------------------------------------------
