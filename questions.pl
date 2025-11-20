/*
====================================================
questions.pl
TAREO Smart Question Base (with Importance Level)
By Ahmed Ashraf & MyTeam
====================================================
*/

%وظيفته إنه يخزن كل الأسئلة اللي هنسألها للمريض سواء أسئلة عامة أو خاصة بأمراض معينة، مع تحديد درجة أهمية كل سؤال.


% General Questions [0] 
% بنعرف منها تقييم اولى للحالة كدا 
% Format: question([0], SymptomAtom   اسم مختصر للحالة, medico, 'Arabic (colloquial) | English').
%============================================================================
% ====================================================
% General Questions [0] - BETA - GASTROENTEROLOGY FOCUSED
% أسئلة عامة مخصصة لطب الباطنة والجهاز الهضمي
% ====================================================

% 1. الشكوى الرئيسية
question([0], main_complaint, medico,
    'إيه الشكوى الأساسية اللي خلتك تتعامل معانا النهاردة؟ | What is your main complaint today?').

% 2. مدة الأعراض
question([0], symptom_duration, medico,
    'من إمتى والأعراض دي معاك؟ | How long have you had these symptoms?').

% 3. تطور الأعراض
question([0], symptom_progression, medico,
    'الأعراض بتزيد ولا بتقل ولا ثابتة؟ | Are symptoms getting worse, better, or staying the same?').

% 4. موقع الألم
question([0], pain_location, medico,
    'فين الألم بالظبط؟ أعلى البطن، أسفله، جهة الشمال، اليمين؟ | Where exactly is the pain? Upper abdomen, lower, left side, right side?').

% 5. طبيعة الألم
question([0], pain_character, medico,
    'الألم بيكون عام إزاي؟ حارق، مغص، ثقل، نابض؟ | How would you describe the pain? Burning, cramping, heaviness, throbbing?').

% 6. علاقة الأكل بالألم
question([0], pain_food_relation, medico,
    'الألم بيزيد بعد الأكل ولا على الريق؟ | Does pain increase after eating or on empty stomach?').

% 7. أنواع الأكل المؤثرة
question([0], food_triggers, medico,
    'هل في أكل معين بيزود الأعراض؟ دهني، حار، حامض، حلو؟ | Any specific foods that worsen symptoms? Fatty, spicy, acidic, sweet?').

% 8. الشهية
question([0], appetite_status, medico,
    'شهيتك عاملها إزاي؟ عادية، زايدة، قلت، معدومة؟ | How is your appetite? Normal, increased, decreased, absent?').

% 9. الغثيان والقيء
question([0], nausea_vomiting, medico,
    'في غثيان أو قيء؟ قد إيه في اليوم؟ وبلون إيه؟ | Any nausea or vomiting? How many times daily? What color?').

% 10. حرقة المعدة
question([0], heartburn, medico,
    'في حرقة في الصدر أو ارتجاع؟ وبيزيد أمتى؟ | Any heartburn or reflux? When does it increase?').

% 11. الانتفاخ والغازات
question([0], bloating_gas, medico,
    'في انتفاخ أو غازات؟ وبيزيد بعد أكل معين؟ | Any bloating or gas? Increases after specific foods?').

% 12. عسر الهضم
question([0], indigestion, medico,
    'بتحس بعسر هضم أو امتلاء بعد الأكل بسرعة؟ | Do you feel indigestion or fullness quickly after eating?').

% 13. البراز
question([0], bowel_movements, medico,
    'طبيعة البراز عاملة إزاي؟ صلب، سائل، دهني، بلون غريب؟ | How are your bowel movements? Hard, liquid, oily, unusual color?').

% 14. عدد مرات التبرز
question([0], bowel_frequency, medico,
    'بتتغوط كام مرة في اليوم؟ | How many times do you have bowel movements daily?').

% 15. الدم في البراز
question([0], blood_stool, medico,
    'هل لاحظت دم في البراز؟ أحمر فاتح، غامق، مختلط؟ | Any blood in stool? Bright red, dark, mixed?').

% 16. المخاط في البراز
question([0], mucus_stool, medico,
    'هل في مخاط في البراز؟ | Any mucus in stool?').

% 17. الحرارة
question([0], fever, medico,
    'في حرارة أو سخونية؟ | Any fever or elevated temperature?').

% 18. التعب العام
question([0], fatigue, medico,
    'حاسس بتعب أو إرهاق عام؟ | Do you feel general fatigue or tiredness?').

% 19. نقص الوزن
question([0], weight_loss, medico,
    'نقص وزنك في الفترة الأخيرة؟ قد إيه؟ | Have you lost weight recently? How much?').

% 20. الأدوية الحالية
question([0], current_medications, medico,
    'بتاخد أي أدوية دلوقتي؟ مسكنات، مضادات التهاب، أدوية معدة؟ | Are you taking any medications now? Painkillers, anti-inflammatories, stomach meds?').

% 21. الأمراض المزمنة
question([0], chronic_diseases, medico,
    'عندك أمراض مزمنة؟ سكر، ضغط، كبد، كلى؟ | Any chronic diseases? Diabetes, hypertension, liver, kidney?').

% 22. العمليات السابقة
question([0], previous_surgeries, medico,
    'عملت أي عمليات قبل كده؟ في البطن أو الجهاز الهضمي؟ | Any previous surgeries? Abdominal or gastrointestinal?').

% 23. الحساسيات
question([0], allergies, medico,
    'عندك حساسية من أي أدوية أو أكل؟ | Any allergies to medications or food?').

% 24. العادات الغذائية
question([0], dietary_habits, medico,
    'بتاكل إيه في اليوم؟ وجبات كام؟ وأكل بيتعمل إزاي؟ | What do you eat daily? How many meals? How is food prepared?').

% 25. التدخين والكحول
question([0], smoking_alcohol, medico,
    'بتدخن أو بتشرب كحول؟ قد إيه؟ | Do you smoke or drink alcohol? How much?').

% 26. التوتر والعصبية
question([0], stress_level, medico,
    'مضغوط أو متوتر الفترة دي؟ والعصبية بتأثر على بطنك؟ | Are you stressed or tense lately? Does stress affect your stomach?').

% 27. النوم
question([0], sleep_quality, medico,
    'بتنام كويس؟ والأعراض بتعطل نومك؟ | Do you sleep well? Do symptoms disrupt your sleep?').

% 28. التاريخ العائلي
question([0], family_history, medico,
    'حد في العيلة عنده أمراض باطنة أو جهاز هضمي؟ | Any family history of internal or digestive diseases?').

% 29. السفر الحديث
question([0], recent_travel, medico,
    'سافرت لأي مكان قريب؟ | Have you traveled anywhere recently?').

% 30. التعرض للعدوى
question([0], infection_exposure, medico,
    'اتعرضت لحد عنده أعراض معوية أو فيروس؟ | Exposed to anyone with intestinal symptoms or virus?').






% ====================================================
% Disease-specific questions
% Format: question([DiseaseID], SymptomAtom, ImportanceLevel  يحدد أهمية السؤال, medico, 'Arabic | English')
% ====================================================


% ====================================================
% Disease 1: Acute Appendicitis / التهاب الزائدة الدودية الحاد
% ====================================================
question([1], right_lower_abdominal_pain, high, medico, 'هل بتحس بألم في أسفل البطن جهة اليمين؟ / Do you have pain in the lower right abdomen?').
question([1], nausea_vomiting, medium, medico, 'هل عندك غثيان أو قيء؟ / Do you feel nauseous or vomiting?').
question([1], loss_appetite, medium, medico, 'هل فقدت شهيتك؟ / Have you lost your appetite?').
question([1], fever, medium, medico, 'هل عندك حرارة أو قشعريرة؟ / Do you have fever or chills?').



% ====================================================
% Disease 2: Peptic Ulcer     /   قرحة هضمية
% ====================================================
question([2], burning_epigastric_pain, high, medico, 'هل عندك ألم حارق في المعدة؟ / Do you have burning pain in your stomach?').
question([2], pain_hungry, medium, medico, 'هل الألم بيزيد عند الجوع؟ / Does the pain increase when hungry?').
question([2], nausea_bloating, medium, medico, 'هل عندك غثيان أو انتفاخ؟ / Do you feel nauseous or bloated?').
question([2], vomiting_blood, low, medico, 'هل حدث قيء دموي في الحالات الشديدة؟ / Do you have vomiting blood in severe cases?').




% =======================================
% Disease 3: Diabetes / مرض السكري
% =======================================

question([3], excessive_thirst, high, medico, 'هل تشعر بعطش شديد أو متكرر؟ / Do you often feel excessive thirst?').
question([3], frequent_urination, high, medico, 'هل تذهب إلى الحمام كثيرًا أكثر من المعتاد؟ / Do you urinate more frequently than usual?').
question([3], unexplained_weight_loss, medium, medico, 'هل فقدت وزنًا دون سبب واضح؟ / Have you lost weight without an obvious reason?').
question([3], fatigue, medium, medico, 'هل تشعر بتعب عام أو إرهاق؟ / Do you feel general fatigue or tiredness?').
question([3], blurred_vision, low, medico, 'هل تعاني من تشوش أو ضبابية في الرؤية؟ / Do you experience blurred vision?').
question([3], slow_healing_wounds, high, medico, 'هل تلاحظ أن جروحك تحتاج وقتًا طويلًا لتلتئم؟ / Do your wounds take longer to heal?').
question([3], family_history_diabetes, low, medico, 'هل يوجد في العائلة أشخاص مصابون بالسكري؟ / Is there a family history of diabetes?').

% =======================================
% Disease 4: Hypertension / ارتفاع ضغط الدم
% =======================================

question([4], high_blood_pressure, high, medico, 'هل تم قياس ضغط الدم لديك مؤخرًا وُوجد مرتفعًا؟ / Has your blood pressure been high recently?').
question([4], headache, high, medico, 'هل تعاني من صداع متكرر أو خلف الرأس؟ / Do you often have headaches, especially at the back of the head?').
question([4], dizziness, medium, medico, 'هل تشعر بالدوخة أو عدم الاتزان؟ / Do you feel dizzy or lightheaded?').
question([4], shortness_of_breath, medium, medico, 'هل تشعر بضيق في التنفس أحيانًا؟ / Do you sometimes experience shortness of breath?').
question([4], rapid_heartbeat, medium, medico, 'هل لاحظت تسارعًا في ضربات قلبك؟ / Have you noticed rapid heartbeats?').
question([4], stress, low, medico, 'هل تتعرض لضغوط أو توتر مستمر؟ / Are you under constant stress or tension?').
question([4], high_salt_intake, low, medico, 'هل تتناول أطعمة مالحة بكثرة؟ / Do you eat salty food frequently?').
question([4], family_history_hypertension, low, medico, 'هل يوجد في العائلة من يعاني من ضغط الدم المرتفع؟ / Is there a family history of hypertension?').


% =======================================
% Disease 5: Pneumonia / الالتهاب الرئوي
% =======================================

question([5], high_fever, high, medico, 'هل تعاني من حرارة مرتفعة؟ / Do you have a high fever?').
question([5], severe_cough, high, medico, 'هل تعاني من كحة شديدة أو مؤلمة؟ / Do you have a severe or painful cough?').
question([5], sputum_color, medium, medico, 'هل تُخرج بلغمًا أصفر أو أخضر؟ / Do you cough up yellow or green mucus?').
question([5], shortness_of_breath, high, medico, 'هل تواجه صعوبة في التنفس؟ / Do you have difficulty breathing?').
question([5], chest_pain, high, medico, 'هل تشعر بألم في الصدر أثناء التنفس أو الكحة؟ / Do you feel chest pain when breathing or coughing?').
question([5], chills_night_sweats, medium, medico, 'هل تشعر بالقشعريرة أو التعرق الليلي؟ / Do you have chills or night sweats?').
question([5], loss_appetite, medium, medico, 'هل فقدت شهيتك مؤخرًا؟ / Have you lost your appetite recently?').
question([5], fatigue, low, medico, 'هل تشعر بإرهاق مستمر؟ / Do you feel persistent fatigue?').



% =======================================
% Disease 6: Anemia / الأنيميا
% =======================================

question([6], fatigue, high, medico, 'هل تشعر بتعب شديد حتى مع مجهود بسيط؟ / Do you feel exhausted even with minimal effort?').
question([6], dizziness, high, medico, 'هل تعاني من دوخة أو شعور بالإغماء؟ / Do you experience dizziness or fainting?').
question([6], pallor, high, medico, 'هل لاحظت شحوبًا في وجهك أو شفاهك؟ / Have you noticed paleness in your face or lips?').
question([6], palpitations, medium, medico, 'هل تشعر بخفقان في القلب؟ / Do you feel heart palpitations?').
question([6], shortness_of_breath_on_activity, medium, medico, 'هل تشعر بضيق في التنفس أثناء الحركة؟ / Do you feel shortness of breath during activity?').
question([6], poor_nutrition, medium, medico, 'هل تتبع نظامًا غذائيًا فقيرًا بالحديد أو الفيتامينات؟ / Do you follow a diet low in iron or vitamins?').
question([6], heavy_menstrual_period, low, medico, 'هل الدورة الشهرية لديك غزيرة أو طويلة؟ / Is your menstrual period heavy or prolonged?').
question([6], family_history_anemia, low, medico, 'هل هناك تاريخ عائلي للأنيميا؟ / Is there a family history of anemia?').


% =======================================
% Disease 7: Irritable Bowel Syndrome (IBS) / القولون العصبي
% =======================================

question([7], abdominal_cramps, high, medico, 'هل بتحس بمغص أو ألم في بطنك؟ / Do you feel abdominal cramps or pain?').
question([7], bloating, medium, medico, 'هل بتحس بانتفاخ أو غازات كتير؟ / Do you feel bloated or have excessive gas?').
question([7], diarrhea_or_constipation, high, medico, 'هل بيجيلك إسهال أو إمساك متكرر؟ / Do you have frequent diarrhea or constipation?').
question([7], anxiety, medium, medico, 'هل بتتوتر أو بتقلق كتير؟ / Do you often feel anxious or stressed?').
question([7], pain_relief_after_bowel, medium, medico, 'هل بتحس إن المغص بيخف بعد الحمام؟ / Does your pain improve after bowel movement?').
question([7], disturbed_sleep, low, medico, 'هل نومك مضطرب؟ / Is your sleep disturbed?').
question([7], food_triggers, low, medico, 'هل في أكل معين بيزود الأعراض؟ / Do certain foods make symptoms worse?').
question([7], family_history_ibs, low, medico, 'هل حد في العيلة عنده قولون عصبي؟ / Any family history of IBS?').


% =======================================
% Disease 8: Hepatitis    /   التهاب الكبد
% =======================================

question([8], jaundice, high, medico, 'هل عندك اصفرار في الجلد أو العينين؟ / Do you have jaundice (yellowing of skin and eyes)?').
question([8], fatigue, medium, medico, 'هل تشعر بتعب عام؟ / Do you feel fatigued?').
question([8], loss_appetite, medium, medico, 'هل فقدت شهيتك؟ / Have you lost your appetite?').
question([8], upper_right_abdominal_pain, medium, medico, 'هل عندك ألم في الجزء العلوي الأيمن من البطن؟ / Do you have upper right abdominal pain?').
question([8], dark_urine, medium, medico, 'هل البول غامق اللون؟ / Is your urine dark in color?').



% =======================================
% Disease 9: Bronchitis / التهاب الشعب الهوائية
% =======================================

question([9], persistent_cough, high, medico, 'هل تعاني من كحة مستمرة؟ / Do you have a persistent cough?').
question([9], sputum, high, medico, 'هل تُخرج بلغمًا أثناء الكحة؟ / Do you produce mucus when coughing?').
question([9], wheezing, medium, medico, 'هل تسمع صفيرًا أثناء التنفس؟ / Do you hear wheezing sounds while breathing?').
question([9], shortness_of_breath, high, medico, 'هل تشعر بضيق في التنفس؟ / Do you experience shortness of breath?').
question([9], smoking, medium, medico, 'هل أنت مدخن أو تتعرض للتدخين؟ / Do you smoke or get exposed to smoke?').
question([9], fever, low, medico, 'هل لديك حرارة أو حمى؟ / Do you have fever or chills?').
question([9], fatigue, low, medico, 'هل تشعر بإرهاق عام؟ / Do you feel general fatigue?').
question([9], thick_mucus, medium, medico, 'هل البلغم لونه غامق أو كثيف؟ / Is your sputum thick or dark in color?').


% =======================================
% Disease 10: Angina Pectoris    /   ذبحة صدرية
% =======================================

question([10], chest_pain, high, medico, 'هل عندك ألم في الصدر؟ / Do you have chest pain?').
question([10], radiating_pain, medium, medico, 'هل الألم بيشع لليد أو الفك؟ / Does the pain radiate to arm or jaw?').
question([10], exertion_triggered_pain, medium, medico, 'هل الألم بيزيد مع المجهود؟ / Does pain increase with exertion?').
question([10], shortness_of_breath_on_exertion, medium, medico, 'هل تواجه صعوبة في التنفس أثناء المجهود؟ / Do you experience shortness of breath during exertion?').



% ====================================================
% Disease-specific questions
% Format: question([DiseaseID], SymptomAtom, ImportanceLevel, medico, 'Arabic | English')
% ====================================================

% ====================================================
% Disease 11: GERD | ارتجاع المرئ
% ====================================================
question([11], heartburn, high, medico, 'هل عندك حرقة في الصدر؟ / Do you have heartburn?').
question([11], sour_taste_mouth, medium, medico, 'هل بتحس بطعم حامض في حلقك؟ / Do you have sour taste in mouth?').
question([11], difficulty_swallowing, medium, medico, 'هل عندك صعوبة في البلع؟ / Do you have difficulty swallowing?').
question([11], regurgitation, medium, medico, 'هل بيحصل ارتجاع للأكل؟ / Do you have food regurgitation?').
question([11], chronic_cough, low, medico, 'هل عندك كحة مستمرة؟ / Do you have chronic cough?').
question([11], chest_pain, low, medico, 'هل عندك وجع في الصدر؟ / Do you have chest pain?').

% ====================================================
% Disease 12: Gallstones | حصوات المرارة
% ====================================================
question([12], severe_upper_abdominal_pain, high, medico, 'هل عندك وجع جامد في الجنب الأيمن؟ / Do you have severe right upper abdominal pain?').
question([12], back_pain_shoulders, medium, medico, 'هل عندك وجع بين الاكتاف؟ / Do you have back pain between shoulders?').
question([12], nausea_vomiting, medium, medico, 'هل عندك غثيان أو تقيؤ؟ / Do you have nausea or vomiting?').
question([12], jaundice, low, medico, 'هل عندك صفرا في العين؟ / Do you have jaundice?').
question([12], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').

% ====================================================
% Disease 13: Cholecystitis | التهاب المرارة
% ====================================================
question([13], severe_abdominal_pain, high, medico, 'هل عندك وجع شديد في البطن؟ / Do you have severe abdominal pain?').
question([13], fever, high, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').
question([13], nausea_vomiting, medium, medico, 'هل عندك غثيان وتقيؤ؟ / Do you have nausea and vomiting?').
question([13], abdominal_tenderness, medium, medico, 'هل عندك وجع لما بتضغط على البطن؟ / Do you have abdominal tenderness?').
question([13], loss_appetite, low, medico, 'هل فقدت شهيتك؟ / Have you lost appetite?').

% ====================================================
% Disease 14: Pancreatitis | التهاب البنكرياس
% ====================================================
question([14], severe_upper_abdominal_pain, high, medico, 'هل عندك وجع شديد في اعلى البطن؟ / Do you have severe upper abdominal pain?').
question([14], pain_radiating_back, high, medico, 'هل الوجع بيطلع في ظهرك؟ / Does pain radiate to back?').
question([14], nausea_vomiting, medium, medico, 'هل عندك غثيان وتقيؤ؟ / Do you have nausea and vomiting?').
question([14], fever, medium, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').
question([14], rapid_pulse, low, medico, 'هل النبض سريع؟ / Do you have rapid pulse?').

% ====================================================
% Disease 15: Cirrhosis | تليف الكبد
% ====================================================
question([15], fatigue, high, medico, 'هل عندك تعب وإرهاق؟ / Do you have fatigue?').
question([15], easy_bruising, medium, medico, 'هل بتحصللك كدمات بسهولة؟ / Do you bruise easily?').
question([15], jaundice, high, medico, 'هل عندك صفرا؟ / Do you have jaundice?').
question([15], swollen_abdomen, medium, medico, 'هل عندك بطمنة؟ / Do you have swollen abdomen?').
question([15], itchy_skin, low, medico, 'هل عندك حكة في الجلد؟ / Do you have itchy skin?').
question([15], weight_loss, low, medico, 'هل نقص وزنك؟ / Have you lost weight?').

% ====================================================
% Disease 16: NAFLD | الكبد الدهني
% ====================================================
question([16], fatigue, medium, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([16], abdominal_pain_cramps, medium, medico, 'هل عندك وجع في الجنب الأيمن؟ / Do you have right upper abdominal pain?').
question([16], usually_asymptomatic, high, medico, 'هل مفيش أعراض عندك؟ / Do you have no symptoms?').

% ====================================================
% Disease 17: Celiac Disease | حساسية القمح
% ====================================================
question([17], diarrhea, high, medico, 'هل عندك إسهال؟ / Do you have diarrhea?').
question([17], abdominal_bloating, high, medico, 'هل عندك انتفاخ في البطن؟ / Do you have abdominal bloating?').
question([17], fatigue, medium, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([17], weight_loss, medium, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([17], anemia, low, medico, 'هل عندك أنيميا؟ / Do you have anemia?').
question([17], gas, low, medico, 'هل عندك غازات؟ / Do you have gas?').

% ====================================================
% Disease 18: Crohn''s Disease | مرض كرون
% ====================================================
question([18], persistent_diarrhea, high, medico, 'هل عندك إسهال مستمر؟ / Do you have persistent diarrhea?').
question([18], abdominal_pain_cramps, high, medico, 'هل عندك وجع وتقلصات في البطن？ / Do you have abdominal pain and cramping?').
question([18], blood_stool, medium, medico, 'هل في دم في البراز؟ / Do you have blood in stool?').
question([18], fatigue, medium, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([18], weight_loss, low, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([18], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').

% ====================================================
% Disease 19: Ulcerative Colitis | التهاب القولون التقرحي
% ====================================================
question([19], bloody_diarrhea, high, medico, 'هل عندك إسهال دموي？ / Do you have bloody diarrhea?').
question([19], abdominal_pain_cramps, high, medico, 'هل عندك وجع في البطن？ / Do you have abdominal pain?').
question([19], urgent_bowel_movement, medium, medico, 'هل عندك طراش مفاجئ؟ / Do you have urgent bowel movements?').
question([19], weight_loss, medium, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([19], fatigue, low, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([19], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').

% ====================================================
% Disease 20: Gastroenteritis | برد في المعدة
% ====================================================
question([20], watery_diarrhea, high, medico, 'هل عندك إسهال مائي？ / Do you have watery diarrhea?').
question([20], abdominal_pain_cramps, high, medico, 'هل عندك تقلصات في البطن？ / Do you have abdominal cramps?').
question([20], nausea_vomiting, high, medico, 'هل عندك غثيان وتقيؤ？ / Do you have nausea and vomiting?').
question([20], low_grade_fever, medium, medico, 'هل عندك ارتفاع طفيف في درجة الحرارة？ / Do you have low-grade fever?').
question([20], headache, low, medico, 'هل عندك وجع راس？ / Do you have headache?').

% ====================================================
% Disease 21: Gastritis | التهاب المعدة
% ====================================================
question([21], abdominal_pain_cramps, high, medico, 'هل عندك وجع في اعلى البطن？ / Do you have upper abdominal pain?').
question([21], nausea_vomiting, medium, medico, 'هل عندك غثيان？ / Do you have nausea?').
question([21], indigestion, medium, medico, 'هل عندك عسر هضم？ / Do you have indigestion?').
question([21], feeling_fullness, low, medico, 'هل بتحس بالامتلاء بعد الأكل？ / Do you feel full after eating?').
question([21], loss_appetite, low, medico, 'هل فقدت شهيتك؟ / Have you lost appetite?').

% ====================================================
% Disease 22: Hemorrhoids | بواسير
% ====================================================
question([22], rectal_bleeding, high, medico, 'هل في نزيف من الشرج؟ / Do you have rectal bleeding?').
question([22], itching_anus, high, medico, 'هل عندك حكة حول الشرج？ / Do you have itching around anus?').
question([22], pain, medium, medico, 'هل عندك وجع？ / Do you have pain?').
question([22], swelling, medium, medico, 'هل عندك تورم حول الشرج？ / Do you have swelling around anus?').
question([22], lump_near_anus, low, medico, 'هل في حبة قرب الشرج？ / Do you have lump near anus?').

% ====================================================
% Disease 23: Anal Fissure | شرخ شرجي
% ====================================================
question([23], pain_bowel_movements, high, medico, 'هل عندك وجع وقت التبرز？ / Do you have pain during bowel movements?').
question([23], bright_red_blood, high, medico, 'هل في دم احمر فاتح？ / Do you have bright red blood?').
question([23], itching, medium, medico, 'هل عندك حكة？ / Do you have itching?').
question([23], visible_tear, low, medico, 'هل في جرح مرئي？ / Do you have visible tear?').

% ====================================================
% Disease 24: Peritonitis | التهاب الصفاق
% ====================================================
question([24], severe_abdominal_pain, high, medico, 'هل عندك وجع شديد في البطن？ / Do you have severe abdominal pain?').
question([24], fever, high, medico, 'هل عندك درجة حرارة？ / Do you have fever?').
question([24], abdominal_tenderness, medium, medico, 'هل عندك وجع لما بتضغط على البطن？ / Do you have abdominal tenderness?').
question([24], nausea_vomiting, medium, medico, 'هل عندك غثيان وتقيؤ？ / Do you have nausea and vomiting?').
question([24], swollen_abdomen, low, medico, 'هل بطنك منتفخ？ / Do you have swollen abdomen?').

% ====================================================
% Disease 25: Intestinal Obstruction | انسداد امعاء
% ====================================================
question([25], abdominal_pain_cramps, high, medico, 'هل عندك تقلصات في البطن？ / Do you have abdominal cramping?').
question([25], cannot_pass_stool, high, medico, 'هل مش بتقدر تبرز؟ / Can you not pass stool?').
question([25], cannot_pass_gas, high, medico, 'هل مش بتقدر تفي؟ / Can you not pass gas?').
question([25], nausea_vomiting, medium, medico, 'هل عندك غثيان وتقيؤ？ / Do you have nausea and vomiting?').
question([25], bloating, low, medico, 'هل عندك انتفاخ？ / Do you have bloating?').

% ====================================================
% Disease 26: H. pylori Infection | جرثومة المعدة
% ====================================================
question([26], abdominal_pain_cramps, high, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([26], bloating, high, medico, 'هل عندك انتفاخ؟ / Do you have bloating?').
question([26], nausea_vomiting, medium, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([26], frequent_burping, medium, medico, 'هل عندك تجشؤ كتير؟ / Do you have frequent burping?').
question([26], loss_appetite, low, medico, 'هل فقدت شهيتك؟ / Have you lost appetite?').
question([26], weight_loss, low, medico, 'هل نقص وزنك؟ / Have you lost weight?').

% ====================================================
% Disease 27: Chronic Kidney Disease | فشل كلوي مزمن
% ====================================================
question([27], fatigue, high, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([27], swollen_feet, high, medico, 'هل عندك تورم في الرجلين؟ / Do you have swollen feet?').
question([27], shortness_breath, medium, medico, 'هل عندك ضيق تنفس؟ / Do you have shortness of breath?').
question([27], nausea_vomiting, medium, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([27], poor_appetite, low, medico, 'هل عندك ضعف شهية؟ / Do you have poor appetite?').
question([27], muscle_cramps, low, medico, 'هل عندك تقلصات عضلية؟ / Do you have muscle cramps?').

% ====================================================
% Disease 28: Kidney Stones | حصوات الكلى
% ====================================================
question([28], severe_flank_pain, high, medico, 'هل عندك وجع شديد في الجنب؟ / Do you have severe flank pain?').
question([28], pain_radiating_groin, high, medico, 'هل الوجع بيوصل للاربية؟ / Does pain radiate to groin?').
question([28], blood_urine, medium, medico, 'هل في دم في البول؟ / Do you have blood in urine?').
question([28], nausea_vomiting, medium, medico, 'هل عندك غثيان وتقيؤ؟ / Do you have nausea and vomiting?').
question([28], urinary_urgency, low, medico, 'هل عندك حاجة مفاجئة للتبول؟ / Do you have urinary urgency?').

% ====================================================
% Disease 29: Hyperthyroidism | زيادة نشاط الغدة الدرقية
% ====================================================
question([29], weight_loss, high, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([29], rapid_pulse, high, medico, 'هل عندك نبض سريع؟ / Do you have rapid heartbeat?').
question([29], nervousness, medium, medico, 'هل عندك عصبية؟ / Do you have nervousness?').
question([29], increased_sweating, medium, medico, 'هل عندك عرق كتير؟ / Do you have increased sweating?').
question([29], tremors, low, medico, 'هل عندك رعشة؟ / Do you have tremors?').
question([29], heat_intolerance, low, medico, 'هل ما بتقدرش الحر؟ / Do you have heat intolerance?').

% ====================================================
% Disease 30: Hypothyroidism | خمول الغدة الدرقية
% ====================================================
question([30], fatigue, high, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([30], weight_gain, high, medico, 'هل زاد وزنك؟ / Have you gained weight?').
question([30], feeling_cold, medium, medico, 'هل بتحس بالبرد؟ / Do you feel cold?').
question([30], constipation, medium, medico, 'هل عندك امساك؟ / Do you have constipation?').
question([30], dry_skin, low, medico, 'هل عندك جلد جاف؟ / Do you have dry skin?').
question([30], depression, low, medico, 'هل عندك اكتئاب؟ / Do you have depression?').

% ====================================================
% Disease 31: Diabetes Mellitus | مرض السكر
% ====================================================
question([31], frequent_urination, high, medico, 'هل بتتبول كتير؟ / Do you urinate frequently?').
question([31], excessive_thirst, high, medico, 'هل عندك عطش شديد؟ / Do you have excessive thirst?').
question([31], extreme_hunger, medium, medico, 'هل عندك جوع شديد؟ / Do you have extreme hunger?').
question([31], unexplained_weight_loss, medium, medico, 'هل نقص وزنك بدون سبب؟ / Do you have unexplained weight loss?').
question([31], fatigue, low, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([31], blurred_vision, low, medico, 'هل عندك زغللة في العين؟ / Do you have blurred vision?').

% ====================================================
% Disease 32: Hypertension | ضغط دم عالي
% ====================================================
question([32], headache, high, medico, 'هل عندك صداع؟ / Do you have headaches?').
question([32], dizziness, high, medico, 'هل عندك دوخة؟ / Do you have dizziness?').
question([32], blurred_vision, medium, medico, 'هل عندك زغللة؟ / Do you have blurred vision?').
question([32], chest_pain, medium, medico, 'هل عندك وجع في الصدر؟ / Do you have chest pain?').
question([32], shortness_breath, low, medico, 'هل عندك ضيق تنفس؟ / Do you have shortness of breath?').
question([32], usually_asymptomatic, high, medico, 'هل مفيش أعراض عندك؟ / Do you have no symptoms?').

% ====================================================
% Disease 33: Pneumonia | الالتهاب الرئوي
% ====================================================
question([33], cough_with_sputum, high, medico, 'هل عندك كحة بلغم؟ / Do you have cough with phlegm?').
question([33], fever, high, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').
question([33], chills, medium, medico, 'هل عندك رعشة؟ / Do you have chills?').
question([33], shortness_breath, high, medico, 'هل عندك ضيق تنفس؟ / Do you have shortness of breath?').
question([33], chest_pain, medium, medico, 'هل عندك وجع في الصدر؟ / Do you have chest pain?').
question([33], fatigue, low, medico, 'هل عندك تعب؟ / Do you have fatigue?').

% ====================================================
% Disease 34: Anemia | انيميا
% ====================================================
question([34], fatigue, high, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([34], weakness, high, medico, 'هل عندك ضعف؟ / Do you have weakness?').
question([34], pallor, medium, medico, 'هل عندك شحوب؟ / Do you have pale skin?').
question([34], shortness_breath, medium, medico, 'هل عندك ضيق تنفس؟ / Do you have shortness of breath?').
question([34], dizziness, low, medico, 'هل عندك دوخة؟ / Do you have dizziness?').
question([34], headache, low, medico, 'هل عندك صداع؟ / Do you have headache?').

% ====================================================
% Disease 35: Irritable Bowel Syndrome | القولون العصبي
% ====================================================
question([35], abdominal_pain_cramps, high, medico, 'هل عندك تقلصات في البطن؟ / Do you have abdominal cramps?').
question([35], bloating, high, medico, 'هل عندك انتفاخ؟ / Do you have bloating?').
question([35], gas, medium, medico, 'هل عندك غازات؟ / Do you have gas?').
question([35], diarrhea, medium, medico, 'هل عندك اسهال؟ / Do you have diarrhea?').
question([35], constipation, medium, medico, 'هل عندك امساك؟ / Do you have constipation?').
question([35], mucus_stool, low, medico, 'هل في مخاط في البراز؟ / Do you have mucus in stool?').

% ====================================================
% Disease 36: Hepatitis | التهاب الكبد
% ====================================================
question([36], fatigue, high, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([36], jaundice, high, medico, 'هل عندك صفرا؟ / Do you have jaundice?').
question([36], abdominal_pain_cramps, medium, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([36], loss_appetite, medium, medico, 'هل فقدت شهيتك؟ / Have you lost appetite?').
question([36], nausea_vomiting, low, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([36], dark_urine, low, medico, 'هل بولك غامق؟ / Do you have dark urine?').

% ====================================================
% Disease 37: Bronchitis | التهاب الشعب
% ====================================================
question([37], persistent_cough, high, medico, 'هل عندك كحة مستمرة؟ / Do you have persistent cough?').
question([37], production_mucus, high, medico, 'هل عندك بلغم؟ / Do you produce mucus?').
question([37], shortness_breath, medium, medico, 'هل عندك ضيق تنفس؟ / Do you have shortness of breath?').
question([37], fatigue, low, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([37], chest_discomfort, low, medico, 'هل عندك انزعاج في الصدر؟ / Do you have chest discomfort?').
question([37], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').

% ====================================================
% Disease 38: Angina Pectoris | ذبحة صدرية
% ====================================================
question([38], chest_pain, high, medico, 'هل عندك وجع في الصدر؟ / Do you have chest pain?').
question([38], pain_radiating_arm, medium, medico, 'هل الوجع بيوصل للذراع؟ / Does pain radiate to arm?').
question([38], shortness_breath, medium, medico, 'هل عندك ضيق تنفس؟ / Do you have shortness of breath?').
question([38], sweating, low, medico, 'هل عندك عرق؟ / Do you have sweating?').
question([38], nausea_vomiting, low, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([38], fatigue, low, medico, 'هل عندك تعب؟ / Do you have fatigue?').

% ====================================================
% Disease 39: Diverticulitis | التهاب الرتج
% ====================================================
question([39], left_lower_abdominal_pain, high, medico, 'هل عندك وجع في اسفل البطن جهة الشمال؟ / Do you have left lower abdominal pain?').
question([39], fever, high, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').
question([39], nausea_vomiting, medium, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([39], constipation, medium, medico, 'هل عندك امساك؟ / Do you have constipation?').
question([39], diarrhea, low, medico, 'هل عندك اسهال؟ / Do you have diarrhea?').

% ====================================================
% Disease 40: Gout | النقرس
% ====================================================
question([40], severe_joint_pain, high, medico, 'هل عندك وجع شديد في المفصل؟ / Do you have severe joint pain?').
question([40], swelling, high, medico, 'هل عندك تورم؟ / Do you have swelling?').
question([40], redness, medium, medico, 'هل عندك احمرار؟ / Do you have redness?').
question([40], warmth, medium, medico, 'هل عندك سخونة؟ / Do you have warmth?').
question([40], tenderness, low, medico, 'هل عندك الم عند اللمس؟ / Do you have tenderness?').

% ====================================================
% Disease 41: Osteoporosis | هشاشة العظام
% ====================================================
question([41], back_pain, high, medico, 'هل عندك وجع في الظهر؟ / Do you have back pain?').
question([41], bone_fractures, high, medico, 'هل عندك كسور في العظام؟ / Do you have bone fractures?').
question([41], loss_height, medium, medico, 'هل نقص طولك؟ / Have you lost height?').
question([41], stooped_posture, medium, medico, 'هل عندك انحناء في القامة؟ / Do you have stooped posture?').
question([41], usually_asymptomatic, high, medico, 'هل مفيش أعراض عندك؟ / Do you have no symptoms?').

% ====================================================
% Disease 42: Rheumatoid Arthritis | الروماتويد
% ====================================================
question([42], joint_pain, high, medico, 'هل عندك وجع في المفاصل؟ / Do you have joint pain?').
question([42], joint_swelling, high, medico, 'هل عندك تورم في المفاصل؟ / Do you have joint swelling?').
question([42], joint_stiffness, medium, medico, 'هل عندك تيبس في المفاصل؟ / Do you have joint stiffness?').
question([42], fatigue, medium, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([42], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').
question([42], weight_loss, low, medico, 'هل نقص وزنك؟ / Have you lost weight?').


% ====================================================
% Disease 43: Thyroiditis | التهاب الغدة الدرقية
% ====================================================
question([43], neck_pain, high, medico, 'هل عندك وجع في الرقبة؟ / Do you have neck pain?').
question([43], fatigue, high, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([43], weight_gain, medium, medico, 'هل زاد وزنك؟ / Have you gained weight?').
question([43], depression, medium, medico, 'هل عندك اكتئاب؟ / Do you have depression?').
question([43], muscle_aches, low, medico, 'هل عندك وجع في العضلات؟ / Do you have muscle aches?').
question([43], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').

% ====================================================
% Disease 44: Goiter | تضخم الغدة الدرقية
% ====================================================
question([44], swelling_neck, high, medico, 'هل عندك تورم في الرقبة؟ / Do you have swelling in neck?').
question([44], tight_feeling_throat, high, medico, 'هل بتحس بالضغط في حلقك؟ / Do you have tight feeling in throat?').
question([44], difficulty_swallowing, medium, medico, 'هل عندك صعوبة بلع؟ / Do you have difficulty swallowing?').
question([44], cough, low, medico, 'هل عندك كحة؟ / Do you have cough?').
question([44], hoarseness, low, medico, 'هل عندك بحة صوت؟ / Do you have hoarseness?').
question([44], difficulty_breathing, low, medico, 'هل عندك صعوبة تنفس؟ / Do you have difficulty breathing?').

% ====================================================
% Disease 45: Cushing Syndrome | متلازمة كوشينج
% ====================================================
question([45], weight_gain, high, medico, 'هل زاد وزنك؟ / Have you gained weight?').
question([45], moon_face, high, medico, 'هل وجهك بقا قمري؟ / Do you have moon face?').
question([45], buffalo_hump, medium, medico, 'هل عندك سنام زي الجمل؟ / Do you have buffalo hump?').
question([45], thin_skin, medium, medico, 'هل جلدك بقا رقيق؟ / Do you have thin skin?').
question([45], easy_bruising, low, medico, 'هل بتحصللك كدمات بسهولة؟ / Do you bruise easily?').
question([45], muscle_weakness, low, medico, 'هل عندك ضعف عضلي؟ / Do you have muscle weakness?').

% ====================================================
% Disease 46: Addison Disease | مرض اديسون
% ====================================================
question([46], fatigue, high, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([46], weight_loss, high, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([46], low_blood_pressure, medium, medico, 'هل ضغطك منخفض؟ / Do you have low blood pressure?').
question([46], darkening_skin, medium, medico, 'هل جلدك اسمر؟ / Do you have darkening skin?').
question([46], salt_craving, low, medico, 'هل عندك رغبة في الملح؟ / Do you have salt craving?').
question([46], dizziness, low, medico, 'هل عندك دوخة؟ / Do you have dizziness?').

% ====================================================
% Disease 47: Metabolic Syndrome | المتلازمة الايضية
% ====================================================
question([47], large_waist_circumference, high, medico, 'هل عندك كرش كبير؟ / Do you have large waist?').
question([47], high_blood_pressure, high, medico, 'هل ضغطك عالي؟ / Do you have high blood pressure?').
question([47], high_blood_sugar, high, medico, 'هل سكرك عالي؟ / Do you have high blood sugar?').
question([47], high_triglycerides, medium, medico, 'هل عندك دهون عالية؟ / Do you have high triglycerides?').
question([47], low_hdl_cholesterol, medium, medico, 'هل الكوليسترول النافع منخفض؟ / Do you have low HDL cholesterol?').

% ====================================================
% Disease 48: Dyslipidemia | ارتفاع الدهون
% ====================================================
question([48], usually_asymptomatic, high, medico, 'هل مفيش أعراض عندك؟ / Do you have no symptoms?').
question([48], xanthomas, medium, medico, 'هل عندك تكتلات دهنية في الجلد؟ / Do you have xanthomas?').
question([48], corneal_arcus, low, medico, 'هل في حلقة بيضاء حول قرنية العين؟ / Do you have corneal arcus?').

% ====================================================
% Disease 49: Acute Kidney Injury | فشل كلوي حاد
% ====================================================
question([49], decreased_urine_output, high, medico, 'هل كمية بولك قلت؟ / Do you have decreased urine output?').
question([49], swollen_feet, high, medico, 'هل عندك تورم في الرجلين؟ / Do you have swollen feet?').
question([49], fatigue, medium, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([49], shortness_breath, medium, medico, 'هل عندك ضيق تنفس؟ / Do you have shortness of breath?').
question([49], confusion, low, medico, 'هل عندك تشوش؟ / Do you have confusion?').
question([49], nausea_vomiting, low, medico, 'هل عندك غثيان؟ / Do you have nausea?').

% ====================================================
% Disease 50: Glomerulonephritis | التهاب كبيبات الكلى
% ====================================================
question([50], pink_cola_urine, high, medico, 'هل بولك وردي أو بني؟ / Do you have pink or cola-colored urine?').
question([50], foamy_urine, high, medico, 'هل بولك رغوي؟ / Do you have foamy urine?').
question([50], high_blood_pressure, medium, medico, 'هل ضغطك عالي؟ / Do you have high blood pressure?').
question([50], swelling_face, medium, medico, 'هل عندك تورم في الوجه؟ / Do you have swelling in face?').
question([50], swollen_feet, low, medico, 'هل عندك تورم في الرجلين؟ / Do you have swollen feet?').
question([50], fatigue, low, medico, 'هل عندك تعب؟ / Do you have fatigue?').

% ====================================================
% Disease 51: Nephrotic Syndrome | المتلازمة الكلوية
% ====================================================
question([51], severe_swelling, high, medico, 'هل عندك تورم شديد؟ / Do you have severe swelling?').
question([51], foamy_urine, high, medico, 'هل بولك رغوي؟ / Do you have foamy urine?').
question([51], weight_gain, medium, medico, 'هل زاد وزنك؟ / Have you gained weight?').
question([51], fatigue, low, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([51], loss_appetite, low, medico, 'هل فقدت شهيتك؟ / Have you lost appetite?').

% ====================================================
% Disease 52: Pyelonephritis | التهاب حوض الكلى
% ====================================================
question([52], fever, high, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').
question([52], flank_pain, high, medico, 'هل عندك وجع في الجنب؟ / Do you have flank pain?').
question([52], chills, medium, medico, 'هل عندك رعشة؟ / Do you have chills?').
question([52], painful_urination, medium, medico, 'هل عندك وجع عند التبول؟ / Do you have painful urination?').
question([52], nausea_vomiting, low, medico, 'هل عندك غثيان؟ / Do you have nausea?').

% ====================================================
% Disease 53: Polycystic Kidney Disease | تكيسات الكلى
% ====================================================
question([53], high_blood_pressure, high, medico, 'هل ضغطك عالي؟ / Do you have high blood pressure?').
question([53], back_side_pain, high, medico, 'هل عندك وجع في الظهر أو الجنب؟ / Do you have back or side pain?').
question([53], blood_urine, medium, medico, 'هل في دم في البول؟ / Do you have blood in urine?').
question([53], headache, low, medico, 'هل عندك صداع؟ / Do you have headache?').
question([53], kidney_stones, low, medico, 'هل عندك حصوات كلوية؟ / Do you have kidney stones?').

% ====================================================
% Disease 54: Renal Artery Stenosis | ضيق الشريان الكلوي
% ====================================================
question([54], high_blood_pressure, high, medico, 'هل ضغطك عالي؟ / Do you have high blood pressure?').
question([54], decreased_urine_output, medium, medico, 'هل وظيفة كليتك نقصت؟ / Do you have decreased kidney function?').
question([54], fluid_retention, low, medico, 'هل عندك احتباس سوائل؟ / Do you have fluid retention?').
question([54], no_specific_symptoms, high, medico, 'هل مفيش أعراض محددة؟ / Do you have no specific symptoms?').

% ====================================================
% Disease 55: Alcoholic Liver Disease | مرض كبد كحولي
% ====================================================
question([55], abdominal_pain_cramps, high, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([55], nausea_vomiting, high, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([55], fatigue, medium, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([55], jaundice, medium, medico, 'هل عندك صفرا؟ / Do you have jaundice?').
question([55], swelling, low, medico, 'هل عندك تورم؟ / Do you have swelling?').
question([55], weight_loss, low, medico, 'هل نقص وزنك؟ / Have you lost weight?').

% ====================================================
% Disease 56: Primary Biliary Cholangitis | تليف القنوات المرارية
% ====================================================
question([56], fatigue, high, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([56], itching, high, medico, 'هل عندك حكة؟ / Do you have itching?').
question([56], jaundice, medium, medico, 'هل عندك صفرا؟ / Do you have jaundice?').
question([56], dry_eyes_mouth, medium, medico, 'هل عندك عيون وفم جاف؟ / Do you have dry eyes and mouth?').
question([56], abdominal_pain_cramps, low, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').

% ====================================================
% Disease 57: Primary Sclerosing Cholangitis | تصلب القنوات المرارية
% ====================================================
question([57], fatigue, high, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([57], itching, high, medico, 'هل عندك حكة؟ / Do you have itching?').
question([57], jaundice, medium, medico, 'هل عندك صفرا؟ / Do you have jaundice?').
question([57], abdominal_pain_cramps, medium, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([57], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').

% ====================================================
% Disease 58: Cholangitis | التهاب القنوات المرارية
% ====================================================
question([58], abdominal_pain_cramps, high, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([58], fever, high, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').
question([58], jaundice, medium, medico, 'هل عندك صفرا؟ / Do you have jaundice?').
question([58], chills, medium, medico, 'هل عندك رعشة؟ / Do you have chills?').
question([58], low_blood_pressure, low, medico, 'هل ضغطك منخفض؟ / Do you have low blood pressure?').

% ====================================================
% Disease 59: Diverticulosis | رتج القولون
% ====================================================
question([59], usually_asymptomatic, high, medico, 'هل مفيش أعراض عندك؟ / Do you have no symptoms?').
question([59], mild_cramping, medium, medico, 'هل عندك تقلصات خفيفة؟ / Do you have mild cramping?').
question([59], bloating, low, medico, 'هل عندك انتفاخ؟ / Do you have bloating?').
question([59], constipation, low, medico, 'هل عندك امساك؟ / Do you have constipation?').

% ====================================================
% Disease 60: Inflammatory Bowel Disease | مرض التهاب الأمعاء
% ====================================================
question([60], diarrhea, high, medico, 'هل عندك اسهال؟ / Do you have diarrhea?').
question([60], abdominal_pain_cramps, high, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([60], fatigue, medium, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([60], weight_loss, medium, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([60], blood_stool, low, medico, 'هل في دم في البراز؟ / Do you have blood in stool?').
question([60], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').

% ====================================================
% Disease 61: Dyspepsia | عسر هضم
% ====================================================
question([61], abdominal_pain_cramps, high, medico, 'هل عندك وجع في اعلى البطن؟ / Do you have upper abdominal pain?').
question([61], bloating, high, medico, 'هل عندك انتفاخ؟ / Do you have bloating?').
question([61], belching, medium, medico, 'هل عندك تجشؤ؟ / Do you have belching?').
question([61], nausea_vomiting, medium, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([61], feeling_fullness, low, medico, 'هل بتحس بالشبع بسرعة؟ / Do you feel full quickly?').

% ====================================================
% Disease 62: Gastric Cancer | سرطان المعدة
% ====================================================
question([62], poor_appetite, high, medico, 'هل عندك ضعف شهية؟ / Do you have poor appetite?').
question([62], weight_loss, high, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([62], abdominal_pain_cramps, medium, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([62], vague_discomfort_abdomen, medium, medico, 'هل عندك انزعاج مبهم في البطن؟ / Do you have vague abdominal discomfort?').
question([62], nausea_vomiting, low, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([62], difficulty_swallowing, low, medico, 'هل عندك صعوبة بلع؟ / Do you have difficulty swallowing?').

% ====================================================
% Disease 63: Colorectal Cancer | سرطان القولون
% ====================================================
question([63], change_bowel_habits, high, medico, 'هل اتغيرت عادة التبرز عندك؟ / Do you have change in bowel habits?').
question([63], blood_stool, high, medico, 'هل في دم في البراز؟ / Do you have blood in stool?').
question([63], abdominal_discomfort, medium, medico, 'هل عندك انزعاج في البطن؟ / Do you have abdominal discomfort?').
question([63], weakness, low, medico, 'هل عندك ضعف؟ / Do you have weakness?').
question([63], weight_loss, low, medico, 'هل نقص وزنك؟ / Have you lost weight?').

% ====================================================
% Disease 64: Esophageal Cancer | سرطان المري
% ====================================================
question([64], difficulty_swallowing, high, medico, 'هل عندك صعوبة بلع؟ / Do you have difficulty swallowing?').
question([64], weight_loss, high, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([64], chest_pain, medium, medico, 'هل عندك وجع في الصدر؟ / Do you have chest pain?').
question([64], worsening_indigestion, medium, medico, 'هل عندك عسر هضم متزايد؟ / Do you have worsening indigestion?').
question([64], cough, low, medico, 'هل عندك كحة؟ / Do you have cough?').
question([64], hoarseness, low, medico, 'هل عندك بحة صوت؟ / Do you have hoarseness?').

% ====================================================
% Disease 65: Pancreatic Cancer | سرطان البنكرياس
% ====================================================
question([65], abdominal_pain_cramps, high, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([65], jaundice, high, medico, 'هل عندك صفرا؟ / Do you have jaundice?').
question([65], weight_loss, high, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([65], loss_appetite, medium, medico, 'هل فقدت شهيتك؟ / Have you lost appetite?').
question([65], nausea_vomiting, low, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([65], diabetes_onset, low, medico, 'هل ظهر عندك سكر؟ / Do you have diabetes onset?').

% ====================================================
% Disease 66: Liver Cancer | سرطان الكبد
% ====================================================
question([66], weight_loss, high, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([66], loss_appetite, high, medico, 'هل فقدت شهيتك؟ / Have you lost appetite?').
question([66], abdominal_pain_cramps, medium, medico, 'هل عندك وجع في اعلى البطن؟ / Do you have upper abdominal pain?').
question([66], nausea_vomiting, medium, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([66], swelling, low, medico, 'هل عندك تورم؟ / Do you have swelling?').
question([66], jaundice, low, medico, 'هل عندك صفرا؟ / Do you have jaundice?').

% ====================================================
% Disease 67: Anal Fistula | ناسور شرجي
% ====================================================
question([67], pain, high, medico, 'هل عندك وجع؟ / Do you have pain?').
question([67], swelling, high, medico, 'هل عندك تورم حول الشرج؟ / Do you have swelling around anus?').
question([67], redness, medium, medico, 'هل عندك احمرار؟ / Do you have redness?').
question([67], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').
question([67], pus_drainage, low, medico, 'هل في صديد؟ / Do you have pus drainage?').

% ====================================================
% Disease 68: Perianal Abscess | خراج شرجي
% ====================================================
question([68], pain, high, medico, 'هل عندك وجع؟ / Do you have pain?').
question([68], swelling, high, medico, 'هل عندك تورم؟ / Do you have swelling?').
question([68], redness, medium, medico, 'هل عندك احمرار؟ / Do you have redness?').
question([68], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').
question([68], pus_drainage, low, medico, 'هل في صديد؟ / Do you have pus drainage?').

% ====================================================
% Disease 69: Intestinal Ischemia | نقص تروية الأمعاء
% ====================================================
question([69], severe_abdominal_pain, high, medico, 'هل عندك وجع شديد في البطن؟ / Do you have severe abdominal pain?').
question([69], bloody_diarrhea, high, medico, 'هل عندك اسهال دموي؟ / Do you have bloody diarrhea?').
question([69], urgent_bowel_movement, medium, medico, 'هل عندك طراش مفاجئ؟ / Do you have urgent bowel movement?').
question([69], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').
question([69], nausea_vomiting, low, medico, 'هل عندك غثيان؟ / Do you have nausea?').

% ====================================================
% Disease 70: Mesenteric Ischemia | نقص تروية المساريقا
% ====================================================
question([70], severe_abdominal_pain, high, medico, 'هل عندك وجع شديد في البطن؟ / Do you have severe abdominal pain?').
question([70], bloody_diarrhea, high, medico, 'هل عندك اسهال دموي؟ / Do you have bloody diarrhea?').
question([70], bloating, medium, medico, 'هل عندك انتفاخ؟ / Do you have bloating?').
question([70], rapid_pulse, low, medico, 'هل عندك نبض سريع؟ / Do you have rapid heart rate?').
question([70], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').

% ====================================================
% Disease 71: C. difficile Infection | عدوى المطثية العسيرة
% ====================================================
question([71], watery_diarrhea, high, medico, 'هل عندك اسهال مائي؟ / Do you have watery diarrhea?').
question([71], abdominal_pain_cramps, high, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([71], fever, medium, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').
question([71], loss_appetite, low, medico, 'هل فقدت شهيتك؟ / Have you lost appetite?').
question([71], nausea_vomiting, low, medico, 'هل عندك غثيان؟ / Do you have nausea?').

% ====================================================
% Disease 72: Ascariasis | داء الاسكاريس
% ====================================================
question([72], abdominal_pain_cramps, high, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([72], nausea_vomiting, high, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([72], diarrhea, medium, medico, 'هل عندك اسهال؟ / Do you have diarrhea?').
question([72], weight_loss, low, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([72], worms_stool, low, medico, 'هل في ديدان في البراز؟ / Do you have worms in stool?').

% ====================================================
% Disease 73: Giardiasis | داء الجيارديا
% ====================================================
question([73], diarrhea, high, medico, 'هل عندك اسهال؟ / Do you have diarrhea?').
question([73], abdominal_pain_cramps, high, medico, 'هل عندك تقلصات في البطن؟ / Do you have abdominal cramps?').
question([73], gas, medium, medico, 'هل عندك غازات؟ / Do you have gas?').
question([73], nausea_vomiting, low, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([73], dehydration, low, medico, 'هل عندك جفاف؟ / Do you have dehydration?').

% ====================================================
% Disease 74: Amebiasis | داء الاميبات
% ====================================================
question([74], abdominal_pain_cramps, high, medico, 'هل عندك تقلصات في البطن؟ / Do you have abdominal cramps?').
question([74], diarrhea, high, medico, 'هل عندك اسهال؟ / Do you have diarrhea?').
question([74], fatigue, medium, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([74], gas, low, medico, 'هل عندك غازات؟ / Do you have gas?').
question([74], weight_loss, low, medico, 'هل نقص وزنك؟ / Have you lost weight?').

% ====================================================
% Disease 75: Tropical Sprue | الاسهال الاستوائي
% ====================================================
question([75], diarrhea, high, medico, 'هل عندك اسهال؟ / Do you have diarrhea?').
question([75], fatigue, high, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([75], weight_loss, medium, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([75], abdominal_pain_cramps, medium, medico, 'هل عندك تقلصات في البطن؟ / Do you have abdominal cramps?').
question([75], nutrient_deficiencies, low, medico, 'هل عندك نقص فيتامينات؟ / Do you have nutrient deficiencies?').

% ====================================================
% Disease 76: Whipple Disease | داء ويبل
% ====================================================
question([76], diarrhea, high, medico, 'هل عندك اسهال؟ / Do you have diarrhea?').
question([76], weight_loss, high, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([76], abdominal_pain_cramps, medium, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([76], joint_pain, medium, medico, 'هل عندك وجع في المفاصل؟ / Do you have joint pain?').
question([76], fatigue, low, medico, 'هل عندك تعب؟ / Do you have fatigue?').

% ====================================================
% Disease 77: Short Bowel Syndrome | قصر الامعاء
% ====================================================
question([77], diarrhea, high, medico, 'هل عندك اسهال؟ / Do you have diarrhea?').
question([77], fatigue, high, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([77], weight_loss, medium, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([77], malnutrition, medium, medico, 'هل عندك سوء تغذية؟ / Do you have malnutrition?').
question([77], swelling, low, medico, 'هل عندك تورم؟ / Do you have swelling?').

% ====================================================
% Disease 78: Carcinoid Syndrome | المتلازمة السرطانية
% ====================================================
question([78], flushing, high, medico, 'هل عندك احمرار الوجه؟ / Do you have flushing?').
question([78], diarrhea, high, medico, 'هل عندك اسهال؟ / Do you have diarrhea?').
question([78], wheezing, medium, medico, 'هل عندك صفير؟ / Do you have wheezing?').
question([78], abdominal_pain_cramps, medium, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([78], heart_palpitations, low, medico, 'هل عندك خفقان قلب؟ / Do you have heart palpitations?').

% ====================================================
% Disease 79: Zollinger-Ellison Syndrome | متلازمة زولنجر إليسون
% ====================================================
question([79], abdominal_pain_cramps, high, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([79], diarrhea, high, medico, 'هل عندك اسهال؟ / Do you have diarrhea?').
question([79], heartburn, medium, medico, 'هل عندك حرقة؟ / Do you have heartburn?').
question([79], nausea_vomiting, medium, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([79], weight_loss, low, medico, 'هل نقص وزنك؟ / Have you lost weight?').

% ====================================================
% Disease 80: Esophageal Varices | دوالي المري
% ====================================================
question([80], vomiting_blood, high, medico, 'هل عندك تقيؤ دم؟ / Do you have vomiting blood?').
question([80], black_stools, high, medico, 'هل عندك براز اسود؟ / Do you have black stools?').
question([80], lightheadedness, medium, medico, 'هل عندك دوخة؟ / Do you have lightheadedness?').
question([80], loss_consciousness, low, medico, 'هل فقدت وعي؟ / Do you have loss of consciousness?').
question([80], usually_asymptomatic, high, medico, 'هل مفيش أعراض عندك؟ / Do you have no symptoms?').

% ====================================================
% Disease 81: Esophageal Stricture | تضيق المري
% ====================================================
question([81], difficulty_swallowing, high, medico, 'هل عندك صعوبة بلع؟ / Do you have difficulty swallowing?').
question([81], pain, medium, medico, 'هل عندك وجع عند البلع؟ / Do you have pain with swallowing?').
question([81], weight_loss, medium, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([81], regurgitation, low, medico, 'هل عندك ارتجاع؟ / Do you have regurgitation?').
question([81], drooling, low, medico, 'هل عندك سيلان لعاب؟ / Do you have drooling?').

% ====================================================
% Disease 82: Achalasia | تعذر الارتخاء المريئي
% ====================================================
question([82], difficulty_swallowing, high, medico, 'هل عندك صعوبة بلع؟ / Do you have difficulty swallowing?').
question([82], regurgitation, high, medico, 'هل عندك ارتجاع؟ / Do you have regurgitation?').
question([82], chest_pain, medium, medico, 'هل عندك وجع في الصدر؟ / Do you have chest pain?').
question([82], weight_loss, low, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([82], cough, low, medico, 'هل عندك كحة؟ / Do you have cough?').

% ====================================================
% Disease 83: Hiatal Hernia | فتق الحجاب الحاجز
% ====================================================
question([83], heartburn, high, medico, 'هل عندك حرقة؟ / Do you have heartburn?').
question([83], chest_pain, high, medico, 'هل عندك وجع في الصدر؟ / Do you have chest pain?').
question([83], difficulty_swallowing, medium, medico, 'هل عندك صعوبة بلع؟ / Do you have difficulty swallowing?').
question([83], belching, low, medico, 'هل عندك تجشؤ؟ / Do you have belching?').
question([83], nausea_vomiting, low, medico, 'هل عندك غثيان؟ / Do you have nausea?').

% ====================================================
% Disease 84: Mallory-Weiss Tear | تمزق مالوري فايس
% ====================================================
question([84], vomiting_blood, high, medico, 'هل عندك تقيؤ دم؟ / Do you have vomiting blood?').
question([84], black_stools, high, medico, 'هل عندك براز اسود؟ / Do you have black stools?').
question([84], abdominal_pain_cramps, low, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').
question([84], lightheadedness, low, medico, 'هل عندك دوخة؟ / Do you have lightheadedness?').
question([84], weakness, low, medico, 'هل عندك ضعف؟ / Do you have weakness?').

% ====================================================
% Disease 85: Peptic Ulcer Disease | قرحة هضمية
% ====================================================
question([85], burning_epigastric_pain, high, medico, 'هل عندك وجع حارق في المعدة؟ / Do you have burning stomach pain?').
question([85], feeling_fullness, medium, medico, 'هل بتحس بالامتلاء؟ / Do you have feeling of fullness?').
question([85], bloating, medium, medico, 'هل عندك انتفاخ؟ / Do you have bloating?').
question([85], belching, low, medico, 'هل عندك تجشؤ؟ / Do you have belching?').
question([85], heartburn, low, medico, 'هل عندك حرقة؟ / Do you have heartburn?').

% ====================================================
% Disease 86: Gastric Volvulus | انفتال المعدة
% ====================================================
question([86], severe_abdominal_pain, high, medico, 'هل عندك وجع شديد في البطن؟ / Do you have severe abdominal pain?').
question([86], nausea_vomiting, high, medico, 'هل عندك تقيؤ؟ / Do you have vomiting?').
question([86], difficulty_swallowing, medium, medico, 'هل عندك صعوبة بلع؟ / Do you have difficulty swallowing?').
question([86], abdominal_distension, medium, medico, 'هل عندك انتفاخ البطن؟ / Do you have abdominal distension?').
question([86], chest_pain, low, medico, 'هل عندك وجع في الصدر؟ / Do you have chest pain?').

% ====================================================
% Disease 87: Intussusception | انغلاف الأمعاء
% ====================================================
question([87], severe_abdominal_pain, high, medico, 'هل عندك وجع شديد في البطن؟ / Do you have severe abdominal pain?').
question([87], nausea_vomiting, high, medico, 'هل عندك تقيؤ؟ / Do you have vomiting?').
question([87], currant_jelly_stools, medium, medico, 'هل عندك براز يشبه مربى الكشمش؟ / Do you have currant jelly stools?').
question([87], lethargy, low, medico, 'هل عندك خمول؟ / Do you have lethargy?').
question([87], fever, low, medico, 'هل عندك درجة حرارة؟ / Do you have fever?').

% ====================================================
% Disease 88: Diabetes Insipidus | البول السكري الكاذب
% ====================================================
question([88], excessive_thirst, high, medico, 'هل عندك عطش شديد؟ / Do you have extreme thirst?').
question([88], large_amounts_urine, high, medico, 'هل بولك بكميات كبيرة؟ / Do you have large amounts of urine?').
question([88], dehydration, medium, medico, 'هل عندك جفاف؟ / Do you have dehydration?').
question([88], weakness, low, medico, 'هل عندك ضعف؟ / Do you have weakness?').
question([88], fatigue, low, medico, 'هل عندك تعب؟ / Do you have fatigue?').

% ====================================================
% Disease 89: SIADH | متلازمة الهرمون المضاد لإدرار البول
% ====================================================
question([89], nausea_vomiting, high, medico, 'هل عندك غثيان؟ / Do you have nausea?').
question([89], headache, high, medico, 'هل عندك صداع؟ / Do you have headache?').
question([89], confusion, medium, medico, 'هل عندك تشوش؟ / Do you have confusion?').
question([89], seizures, medium, medico, 'هل عندك تشنجات؟ / Do you have seizures?').
question([89], muscle_cramps, low, medico, 'هل عندك تقلصات عضلية؟ / Do you have muscle cramps?').

% ====================================================
% Disease 90: Thyroid Cancer | سرطان الغدة الدرقية
% ====================================================
question([90], lump_neck, high, medico, 'هل عندك حبة في الرقبة؟ / Do you have lump in neck?').
question([90], swelling_neck, high, medico, 'هل عندك تورم في الرقبة؟ / Do you have swelling in neck?').
question([90], hoarseness, medium, medico, 'هل عندك بحة صوت؟ / Do you have hoarseness?').
question([90], difficulty_swallowing, medium, medico, 'هل عندك صعوبة بلع؟ / Do you have difficulty swallowing?').
question([90], neck_pain, low, medico, 'هل عندك وجع في الرقبة؟ / Do you have neck pain?').

% ====================================================
% Disease 91: Graves Disease | مرض جريفز
% ====================================================
question([91], anxiety, high, medico, 'هل عندك قلق؟ / Do you have anxiety?').
question([91], tremors, high, medico, 'هل عندك رعشة؟ / Do you have tremors?').
question([91], weight_loss, medium, medico, 'هل نقص وزنك؟ / Have you lost weight?').
question([91], goiter, medium, medico, 'هل عندك تضخم الغدة؟ / Do you have goiter?').
question([91], bulging_eyes, low, medico, 'هل عندك جحوظ العينين؟ / Do you have bulging eyes?').

% ====================================================
% Disease 92: Hashimoto Thyroiditis | هاشيموتو
% ====================================================
question([92], fatigue, high, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([92], weight_gain, high, medico, 'هل زاد وزنك؟ / Have you gained weight?').
question([92], feeling_cold, medium, medico, 'هل بتحس بالبرد؟ / Do you feel cold?').
question([92], depression, medium, medico, 'هل عندك اكتئاب؟ / Do you have depression?').
question([92], constipation, low, medico, 'هل عندك امساك؟ / Do you have constipation?').

% ====================================================
% Disease 93: Primary Hyperaldosteronism | زيادة الالدوستيرون
% ====================================================
question([93], high_blood_pressure, high, medico, 'هل ضغطك عالي؟ / Do you have high blood pressure?').
question([93], low_potassium, high, medico, 'هل عندك بوتاسيوم منخفض؟ / Do you have low potassium?').
question([93], headache, medium, medico, 'هل عندك صداع؟ / Do you have headache?').
question([93], muscle_weakness, medium, medico, 'هل عندك ضعف عضلي؟ / Do you have muscle weakness?').
question([93], excessive_thirst, low, medico, 'هل عندك عطش شديد؟ / Do you have excessive thirst?').

% ====================================================
% Disease 94: Pheochromocytoma | ورم القواتم
% ====================================================
question([94], high_blood_pressure, high, medico, 'هل ضغطك عالي؟ / Do you have high blood pressure?').
question([94], headache, high, medico, 'هل عندك صداع؟ / Do you have headache?').
question([94], sweating, medium, medico, 'هل عندك عرق؟ / Do you have sweating?').
question([94], rapid_pulse, medium, medico, 'هل عندك نبض سريع؟ / Do you have rapid heartbeat?').
question([94], anxiety, low, medico, 'هل عندك قلق؟ / Do you have anxiety?').

% ====================================================
% Disease 95: Hypercholesterolemia | ارتفاع الكوليسترول
% ====================================================
question([95], usually_asymptomatic, high, medico, 'هل مفيش أعراض عندك؟ / Do you have no symptoms?').
question([95], xanthomas, medium, medico, 'هل عندك تكتلات دهنية؟ / Do you have xanthomas?').
question([95], corneal_arcus, low, medico, 'هل في حلقة بيضاء في العين؟ / Do you have corneal arcus?').

% ====================================================
% Disease 96: Hypertriglyceridemia | ارتفاع الدهون الثلاثية
% ====================================================
question([96], usually_asymptomatic, high, medico, 'هل مفيش أعراض عندك؟ / Do you have no symptoms?').
question([96], pancreatitis, medium, medico, 'هل عندك التهاب بنكرياس؟ / Do you have pancreatitis?').
question([96], xanthomas, low, medico, 'هل عندك تكتلات دهنية؟ / Do you have xanthomas?').

% ====================================================
% Disease 97: Osteomalacia | لين العظام
% ====================================================
question([97], bone_pain, high, medico, 'هل عندك وجع في العظام؟ / Do you have bone pain?').
question([97], muscle_weakness, high, medico, 'هل عندك ضعف عضلي؟ / Do you have muscle weakness?').
question([97], difficulty_walking, medium, medico, 'هل عندك صعوبة مشي؟ / Do you have difficulty walking?').
question([97], bone_fractures, low, medico, 'هل عندك كسور عظام؟ / Do you have bone fractures?').

% ====================================================
% Disease 98: Rickets | الكساح
% ====================================================
question([98], delayed_growth, high, medico, 'هل عندك تأخر نمو؟ / Do you have delayed growth?').
question([98], pain_spine, high, medico, 'هل عندك وجع في العمود الفقري؟ / Do you have pain in spine?').
question([98], pain_legs, medium, medico, 'هل عندك وجع في الرجلين؟ / Do you have pain in legs?').
question([98], muscle_weakness, medium, medico, 'هل عندك ضعف عضلي؟ / Do you have muscle weakness?').
question([98], bowed_legs, low, medico, 'هل عندك تقوس الرجلين؟ / Do you have bowed legs?').

% ====================================================
% Disease 99: Hyperparathyroidism | زيادة هرمون الجار درقية
% ====================================================
question([99], bone_pain, high, medico, 'هل عندك وجع في العظام؟ / Do you have bone pain?').
question([99], kidney_stones, high, medico, 'هل عندك حصوات كلوية؟ / Do you have kidney stones?').
question([99], fatigue, medium, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([99], depression, medium, medico, 'هل عندك اكتئاب؟ / Do you have depression?').
question([99], abdominal_pain_cramps, low, medico, 'هل عندك وجع في البطن؟ / Do you have abdominal pain?').

% ====================================================
% Disease 100: Hypoparathyroidism | نقص هرمون الجار درقية
% ====================================================
question([100], muscle_cramps, high, medico, 'هل عندك تقلصات عضلية؟ / Do you have muscle cramps?').
question([100], tingling_fingers, high, medico, 'هل عندك تنميل في الأصابع؟ / Do you have tingling in fingers?').
question([100], fatigue, medium, medico, 'هل عندك تعب؟ / Do you have fatigue?').
question([100], anxiety, medium, medico, 'هل عندك قلق؟ / Do you have anxiety?').
question([100], seizures, low, medico, 'هل عندك تشنجات؟ / Do you have seizures?').






% ====================================================
% Critical Alerts    وظيفتها حماية المريض من تجاهل أعراض حرجة ممكن تكون خطيرة جدًا.
% ====================================================
check_critical(yes, severe_abdominal_pain) :-
    write(' تنبيه عاجل: ألم شديد مفاجئ في البطن قد يشير إلى التهاب الزائدة الدودية أو انسداد الأمعاء أو التهاب البنكرياس! راجع الطوارئ فوراً! / EMERGENCY: Sudden severe abdominal pain may indicate appendicitis, intestinal obstruction, or pancreatitis! Visit ER immediately!'), nl.

check_critical(yes, vomiting_blood) :-
    write(' تنبيه عاجل: قيء دموي قد يشير إلى نزيف في المعدة أو دوالي المريء! راجع الطوارئ فوراً! / EMERGENCY: Vomiting blood may indicate stomach bleeding or esophageal varices! Visit ER immediately!'), nl.

check_critical(yes, black_stools) :-
    write(' تنبيه عاجل: براز أسود قد يشير إلى نزيف في الجهاز الهضمي العلوي! راجع الطوارئ فوراً! / EMERGENCY: Black stools may indicate upper GI bleeding! Visit ER immediately!'), nl.

check_critical(yes, severe_swelling) :-
    write(' تنبيه عاجل: تورم شديد مفاجئ في البطن قد يشير إلى التهاب الصفاق أو انسداد معوي! راجع الطوارئ فوراً! / EMERGENCY: Sudden severe abdominal swelling may indicate peritonitis or intestinal obstruction! Visit ER immediately!'), nl.

check_critical(yes, high_fever_with_abdominal_pain) :-
    write(' تنبيه عاجل: حرارة عالية مع ألم في البطن قد تشير إلى التهاب حاد في البطن! راجع الطوارئ فوراً! / EMERGENCY: High fever with abdominal pain may indicate acute abdominal infection! Visit ER immediately!'), nl.

check_critical(yes, jaundice_with_pain) :-
    write(' تنبيه عاجل: صفراء مع ألم في البطن قد تشير إلى التهاب حاد في الكبد أو المرارة! راجع الطوارئ فوراً! / EMERGENCY: Jaundice with abdominal pain may indicate acute liver or gallbladder inflammation! Visit ER immediately!'), nl.

check_critical(yes, cannot_pass_stool_gas) :-
    write(' تنبيه عاجل: عدم القدرة على التبرز أو إخراج غازات قد يشير إلى انسداد معوي كامل! راجع الطوارئ فوراً! / EMERGENCY: Inability to pass stool or gas may indicate complete intestinal obstruction! Visit ER immediately!'), nl.

% ====================================================
% Disease Suggestion (keeps original simple logic — maps symptom atoms to disease numeric IDs)   ده هيقترحلى ايه هو المرض 
% لو  عندى قايمة اعراض من المريض الكود ده يلاقي كل الأمراض المحتملة اللي مرتبطة بالاعراض دى مع درجات التطابق
% ====================================================
% ====================================================
suggest_disease_with_score(SymptomList, DiseaseNum-Score) :-
    findall(DN,
        (member(Symptom, SymptomList),
         question([DN], Symptom, _, medico, _)),
        DiseaseNums),
    count_occurrences(DiseaseNums, DiseaseCounts),
    member(DiseaseNum-Count, DiseaseCounts),
    length(SymptomList, TotalSymptoms),
    Score is (Count / TotalSymptoms) * 100.

% مساعد لحساب تكرار الأمراض
count_occurrences(List, Counts) :-
    sort(List, Sorted),
    count_occurrences(Sorted, List, Counts).

count_occurrences([], _, []).
count_occurrences([H|T], List, [H-Count|Rest]) :-
    count_occurrences(H, List, Count),
    count_occurrences(T, List, Rest).

count_occurrences(Element, List, Count) :-
    include(==(Element), List, Filtered),
    length(Filtered, Count).

% ====================================================
% Emergency Check Function
% فحص الطوارئ للأعراض الحرجة
% ====================================================
check_emergency_symptoms(SymptomList) :-
    findall(Alert, 
        (member(Symptom, SymptomList),
         check_critical(yes, Symptom)),
        Alerts),
    (Alerts = [] -> 
        write(' لا توجد أعراض طارئة خطيرة / No critical emergency symptoms detected') ;
        write(' تم اكتشاف أعراض طارئة! راجع النصائح أعلاه / Emergency symptoms detected! Review alerts above')
    ).



% ====================================================
% Follow-up Questions   أسئلة متابعة لتفصيل الحالة أكثر
% ====================================================

% ========================
% أعراض البطن العامة
% ========================
follow_up(abdominal_pain_cramps, 'الألم بيكون في مكان واحد ولا بيتحرك؟ وبيشع لأي مكان؟ / Is pain in one spot or moving? Does it radiate anywhere?').
follow_up(abdominal_pain_cramps, 'الألم بيكون على الريق ولا بعد الأكل؟ / Is pain on empty stomach or after eating?').
follow_up(abdominal_pain_cramps, 'الألم بيكون بعد أكل دهني ولا في أي وقت؟ / Does pain occur after fatty meals or anytime?').
follow_up(abdominal_pain_cramps, 'الألم بيكون حاد ولا مفاجئ؟ وبيشع للظهر؟ / Is pain sharp or sudden? Does it radiate to back?').
follow_up(abdominal_pain_cramps, 'الألم بيقل بعد التبرز ولا مبيتغيرش؟ / Does pain decrease after bowel movement or unchanged?').
follow_up(abdominal_pain_cramps, 'الألم بيمنعك من الحركة أو بيخليك تتقلب في السرير؟ / Does pain prevent movement or make you writhe in bed?').

follow_up(bloating, 'الانتفاخ بيزيد خلال اليوم ولا ثابت؟ وبيسوء بعد أكل معين؟ / Does bloating increase during the day or constant? Worse after specific foods?').
follow_up(bloating, 'الانتفاخ بيكون مع صوت في البطن ولا لا؟ / Is bloating with stomach noises or not?').
follow_up(bloating, 'الانتفاخ بيقل بعد إخراج الغازات ولا لا؟ / Does bloating decrease after passing gas or not?').

% ========================
% الغثيان والقيء
% ========================
follow_up(nausea_vomiting, 'القيء بيخفف الألم ولا مبيأثرش؟ وبلون إيه؟ / Does vomiting relieve the pain or not? What color?').
follow_up(nausea_vomiting, 'الغثيان بيكون مستمر ولا بيجي بعد الأكل مباشرة؟ / Is nausea constant or occurs right after eating?').
follow_up(nausea_vomiting, 'القيء بيكون متكرر ولا مش بيخفف الغثيان؟ / Is vomiting frequent or doesn''t relieve nausea?').
follow_up(vomiting_blood, 'القيء الدموي بيكون مختلط بالطعام ولا دم نقي؟ / Is bloody vomiting mixed with food or pure blood?').

% ========================
% حرقة المعدة والارتجاع
% ========================
follow_up(heartburn, 'الحرقة بتزيد لما تنام مسطح ولا لما تنحني؟ / Does heartburn increase when lying flat or bending over?').
follow_up(heartburn, 'الحرقة بتزيد مع القهوة أو الشوكولاتة أو الأكل الحار؟ / Does heartburn increase with coffee, chocolate, or spicy food?').

% ========================
% عادات الأمعاء والبراز
% ========================
follow_up(diarrhea, 'الإسهال بيكون مصحوب برغبة ملحة ولا تقدر تتحكم فيه؟ / Is diarrhea with urgent need or can you control it?').
follow_up(diarrhea, 'البراز بيكون دهني أو يطفو في الماء؟ / Is stool oily or floating in water?').
follow_up(diarrhea, 'عدد مرات الإسهال كام في اليوم؟ / How many times diarrhea per day?').

follow_up(constipation, 'الإمساك بيكون مع شعور بعدم اكتمال التفريغ ولا لا؟ / Is constipation with feeling of incomplete emptying?').
follow_up(constipation, 'من قد إيه مابتبرزش؟ / How long since last bowel movement?').

follow_up(blood_stool, 'الدم بيكون على ورق التواليت ولا مختلط مع البراز نفسه؟ / Is blood on toilet paper or mixed with stool itself?').

% ========================
% الشهية والوزن
% ========================
follow_up(loss_appetite, 'فقدان الشهية كامل ولا تقبل على أنواع معينة من الأكل؟ / Complete loss of appetite or selective food aversion?').

follow_up(weight_loss, 'نقص الوزن مع شهية عادية ولا مع فقدان شهية؟ / Weight loss with normal appetite or loss of appetite?').
follow_up(weight_loss, 'نقص الوزن مع أكل طبيعي ولا مع قلة أكل؟ / Weight loss with normal eating or reduced intake?').
follow_up(unexplained_weight_loss, 'هل فقدت الوزن فجأة أو تدريجيًا؟ / Was the weight loss sudden or gradual?').

% ========================
% أعراض جهازية عامة
% ========================
follow_up(fatigue, 'هل التعب مستمر طوال اليوم أم بعد مجهود فقط؟ / Is the fatigue constant or only after exertion?').
follow_up(fatigue, 'التعب بيكون مصحوب بشحوب في الوجه أو دوخة؟ / Is fatigue accompanied by paleness or dizziness?').
follow_up(fatigue, 'التعب بيكون مع دوخة عند الوقوف المفاجئ؟ / Is fatigue with dizziness when standing up suddenly?').

follow_up(fever, 'الحرارة بتكون مع رعشة أو عرق؟ / Is fever with chills or sweating?').

follow_up(jaundice, 'الصفرا في العين ولا الجلد؟ ومستمرة ولا متقطعة؟ / Jaundice in eyes or skin? Constant or intermittent?').
follow_up(jaundice, 'البول بقى غامق ولا البراز فاتح اللون؟ / Is urine dark or stool light-colored?').

% ========================
% أعراض بولية (مرتبطة بأمراض الكلى والكبد)
% ========================
follow_up(frequent_urination, 'هل تلاحظ أي دم أو رائحة غريبة في البول؟ / Do you notice blood or unusual odor in your urine?').
follow_up(painful_urination, 'هل الألم أثناء التبول مستمر أم مؤقت؟ / Is the painful urination constant or temporary?').
follow_up(excessive_thirst, 'هل تشرب سوائل كفاية؟ / Are you drinking enough fluids?').

% ========================
% أعراض أخرى مهمة
% ========================
follow_up(blurred_vision, 'هل الرؤية الضبابية مستمرة أم مؤقتة؟ / Is the blurred vision constant or temporary?').
follow_up(slow_healing_wounds, 'هل الجروح تظهر في مناطق معينة أم في جميع أنحاء الجسم؟ / Do the wounds appear in specific areas or all over the body?').
follow_up(headache, 'هل الصداع مستمر أم متقطع؟ / Is the headache constant or occasional?').
follow_up(shortness_of_breath, 'هل ضيق التنفس يزداد مع مجهود بسيط؟ / Does shortness of breath increase with mild exertion?').

% ====================================================
% End of questions.pl
% ====================================================


