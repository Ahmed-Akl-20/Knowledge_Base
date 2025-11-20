/* 
====================================================
TAREO glossary.pl  
Provides a glossary of common Batny (Internal Medicine & Digestive System)
medical terms in both Arabic (عامي) and English.

Author: Ahmed Ashraf 
====================================================
*/

:- module(glossary, [term_info/3, show_glossary/0]).

% term_info(TermID, English, Arabic Explanation)
% ----------------------------------------------

term_info(gastritis, "Gastritis", "التهاب في بطانة المعدة، بيحصل غالباً من الأكل الحراق أو البكتيريا").
term_info(ulcer, "Stomach Ulcer", "قرحة في المعدة بتسبب وجع جامد بعد الأكل أو على معدة فاضية").
term_info(ibs, "Irritable Bowel Syndrome", "القولون العصبي، بيخلي البطن تعور وتنفخ وممكن يبقى مرتبط بالتوتر").
term_info(hepatitis, "Hepatitis", "التهاب في الكبد، أحياناً سببه فيروسات زي A أو B أو C").
term_info(reflux, "Acid Reflux", "ارتجاع في المريء، بيخلي الأكل أو الحمض يطلع لفوق ويحرق فم المعدة").
term_info(appendicitis, "Appendicitis", "التهاب الزايدة الدودية، وجع حاد في جنب البطن اليمين وممكن يحتاج عملية").
term_info(gallstones, "Gallstones", "حصوات في المرارة، بتسبب ألم بعد الأكل خصوصاً الأكلات الدسمة").
term_info(diabetes, "Diabetes Mellitus", "السكر، مرض مزمن بيأثر على امتصاص الجسم للجلوكوز").
term_info(hypertension, "Hypertension", "ضغط الدم العالي، بيزود خطر الجلطات ومشاكل القلب").
term_info(anemia, "Anemia", "أنيميا، يعني نقص في كرات الدم الحمراء، بيخلي الشخص دايخ وتعبان على طول").
term_info(ascites, "Ascites", "تجمع سوائل في البطن، بيحصل غالباً مع أمراض الكبد").
term_info(pancreatitis, "Pancreatitis", "التهاب البنكرياس، وجع شديد في البطن ممكن يمتد للظهر").
term_info(gastroenteritis, "Gastroenteritis", "نزلة معوية، بتسبب إسهال وقيء وتقلصات").
term_info(cirrhosis, "Cirrhosis", "تليف الكبد، بيخلي الكبد ما يشتغلش كويس وبيظهر في مراحل متأخرة").
term_info(liver_failure, "Liver Failure", "فشل كبدي، بيحصل لما الكبد يبطل يشتغل تماماً").
term_info(hernia, "Abdominal Hernia", "فتق بطني، يعني جزء من الأمعاء طالع من مكانه الطبيعي").
term_info(peptic_ulcer, "Peptic Ulcer", "قرحة هضمية بتحصل في المعدة أو الإثنى عشر").
term_info(fatty_liver, "Fatty Liver", "دهون على الكبد، بتحصل من الأكل الدسم أو السمنة").
term_info(cholecystitis, "Cholecystitis", "التهاب في المرارة، بيخلي المريض يحس بألم في الجنب اليمين فوق").
term_info(gastric_bleeding, "Gastric Bleeding", "نزيف في المعدة، ممكن يسبب قيء دموي أو براز أسود").

% ----------------------------------------------------
% عرض كل المصطلحات في القاموس
% ----------------------------------------------------
show_glossary :-
    writeln("📘 قاموس مصطلحات الباطنة والهضم:"),
    forall(term_info(ID, En, Ar),
        format("- ~w (~w): ~w~n", [ID, En, Ar])).
