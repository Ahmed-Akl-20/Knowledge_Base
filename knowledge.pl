/*
====================================================
knowledge.pl
TAREO Knowledge Base
By Ahmed Ashraf & MyTeam
====================================================
*/
/*
% Disease Template:
% disease(IDAtom, name(English, Arabic),
 الاعراضsymptoms([HumanReadableList]),
  قواعد التشخيصdiagnostic_rules([ (has_symptom(SymAtom), Weight), ... ]),
  قائمة العلاجات الممكنة  treatment([...] ), notes('...')).

% =====================================================
*/


% Map numeric DiseaseID (used in questions.pl) to internal disease ID atom
% disease_num(Number, InternalIDAtom).


% --------------------
% symptom labels (canonical atoms -> 'Arabic | English')
% symptom_label(atom, 'Arabic | English').   قاموس للاعراض




symptom_label(right_lower_abdominal_pain, 'ألم في أسفل البطن جهة اليمين | Right lower abdominal pain').
symptom_label(nausea_vomiting, 'غثيان أو قيء | Nausea or vomiting').
symptom_label(loss_appetite, 'فقدان الشهية | Loss of appetite').
symptom_label(fever, 'حمى / ارتفاع في درجة الحرارة | Fever').
symptom_label(burning_epigastric_pain, 'ألم حارق في فُم المعدة | Burning epigastric pain').
symptom_label(pain_hungry, 'يزداد الألم عند الجوع | Pain increases when hungry').
symptom_label(nausea_bloating, 'غثيان أو انتفاخ | Nausea or bloating').
symptom_label(vomiting_blood, 'قيء دموي | Vomiting blood').
symptom_label(excessive_thirst, 'عطش شديد | Excessive thirst').
symptom_label(frequent_urination, 'كثرة التبول | Frequent urination').
symptom_label(headache, 'صداع | Headache').
symptom_label(dizziness, 'دوخة | Dizziness').
symptom_label(cough_with_sputum, 'كحة مصحوبة ببلغم | Cough with sputum').
symptom_label(abdominal_pain_cramps, 'ألم أو تقلصات في البطن | Abdominal pain or cramps').
symptom_label(jaundice, 'اصفرار الجلد والعينين | Jaundice').
symptom_label(chest_pain, 'ألم في الصدر | Chest pain').
symptom_label(heartburn, 'حرقة في الصدر | Heartburn').
symptom_label(sour_taste_mouth, 'طعم حامض في الحلق | Sour taste in mouth').
symptom_label(difficulty_swallowing, 'صعوبة في البلع | Difficulty swallowing').
symptom_label(regurgitation, 'ارتجاع الاكل | Regurgitation').
symptom_label(chronic_cough, 'كحة مستمرة | Chronic cough').
symptom_label(severe_upper_abdominal_pain, 'وجع شديد في اعلى البطن | Severe upper abdominal pain').
symptom_label(back_pain_shoulders, 'وجع بين الاكتاف | Back pain between shoulders').
symptom_label(abdominal_tenderness, 'الم عند لمس البطن | Abdominal tenderness').
symptom_label(pain_radiating_back, 'وجع بيطلع في الظهر | Pain radiating to back').
symptom_label(rapid_pulse, 'نبض سريع | Rapid pulse').
symptom_label(fatigue, 'تعب وإرهاق | Fatigue').
symptom_label(easy_bruising, 'كدمات بسهولة | Easy bruising').
symptom_label(swollen_abdomen, 'بطمنة | Swollen abdomen').
symptom_label(itchy_skin, 'حكة في الجلد | Itchy skin').
symptom_label(weight_loss, 'نقص في الوزن | Weight loss').
symptom_label(usually_asymptomatic, 'غالبا مفيش أعراض | Usually no symptoms').
symptom_label(diarrhea, 'اسهال | Diarrhea').
symptom_label(abdominal_bloating, 'انتفاخ في البطن | Abdominal bloating').
symptom_label(anemia, 'انيميا | Anemia').
symptom_label(gas, 'غازات | Gas').
symptom_label(persistent_diarrhea, 'اسهال مستمر | Persistent diarrhea').
symptom_label(blood_stool, 'دم في البراز | Blood in stool').
symptom_label(urgent_bowel_movement, 'طراش مفاجئ | Urgent bowel movement').
symptom_label(bloody_diarrhea, 'اسهال دموي | Bloody diarrhea').
symptom_label(watery_diarrhea, 'اسهال مائي | Watery diarrhea').
symptom_label(low_grade_fever, 'ارتفاع طفيف في درجة الحرارة | Low-grade fever').
symptom_label(indigestion, 'عسر هضم | Indigestion').
symptom_label(feeling_fullness, 'احساس بالامتلاء | Feeling of fullness').
symptom_label(rectal_bleeding, 'نزيف من الشرج | Rectal bleeding').
symptom_label(itching_anus, 'حكة حول الشرج | Itching around anus').
symptom_label(lump_near_anus, 'حبة قرب الشرج | Lump near anus').
symptom_label(pain_bowel_movements, 'وجع وقت التبرز | Pain during bowel movements').
symptom_label(bright_red_blood, 'دم احمر فاتح | Bright red blood').
symptom_label(visible_tear, 'جرح مرئي | Visible tear').
symptom_label(cannot_pass_gas, 'مش بقدر أفسي | Cannot pass gas').
symptom_label(cannot_pass_stool, 'مش بقدر أتبرز | Cannot pass stool').
symptom_label(frequent_burping, 'تجشؤ كتير | Frequent burping').
symptom_label(swollen_feet, 'تورم في الرجلين | Swollen feet').
symptom_label(shortness_breath, 'ضيق تنفس | Shortness of breath').
symptom_label(poor_appetite, 'ضعف شهية | Poor appetite').
symptom_label(muscle_cramps, 'تقلصات عضلية | Muscle cramps').
symptom_label(severe_flank_pain, 'وجع شديد في الجنب | Severe flank pain').
symptom_label(pain_radiating_groin, 'وجع بيوصل للاربية | Pain radiating to groin').
symptom_label(blood_urine, 'دم في البول | Blood in urine').
symptom_label(urinary_urgency, 'حاجة مفاجئة للتبول | Urinary urgency').
symptom_label(nervousness, 'عصبية | Nervousness').
symptom_label(increased_sweating, 'عرق كتير | Increased sweating').
symptom_label(tremors, 'رعشة | Tremors').
symptom_label(heat_intolerance, 'ما بقدرش الحر | Heat intolerance').
symptom_label(weight_gain, 'زيادة وزن | Weight gain').
symptom_label(feeling_cold, 'احساس بالبرد | Feeling cold').
symptom_label(constipation, 'امساك | Constipation').
symptom_label(dry_skin, 'جلد جاف | Dry skin').
symptom_label(depression, 'اكتئاب | Depression').
symptom_label(blurred_vision, 'زغللة في العين | Blurred vision').
symptom_label(extreme_hunger, 'جوع شديد | Extreme hunger').
symptom_label(unexplained_weight_loss, 'نقص وزن بدون سبب | Unexplained weight loss').
symptom_label(chills, 'رعشة | Chills').
symptom_label(production_mucus, 'بلغم | Production of mucus').
symptom_label(chest_discomfort, 'انزعاج في الصدر | Chest discomfort').
symptom_label(pain_radiating_arm, 'وجع بيوصل للذراع | Pain radiating to arm').
symptom_label(sweating, 'عرق | Sweating').
symptom_label(left_lower_abdominal_pain, 'وجع في اسفل البطن جهة الشمال | Left lower abdominal pain').
symptom_label(severe_joint_pain, 'وجع شديد في المفصل | Severe joint pain').
symptom_label(swelling, 'تورم | Swelling').
symptom_label(redness, 'احمرار | Redness').
symptom_label(warmth, 'سخونة | Warmth').
symptom_label(back_pain, 'وجع في الظهر | Back pain').
symptom_label(loss_height, 'نقص في الطول | Loss of height').
symptom_label(stooped_posture, 'انحناء في القامة | Stooped posture').
symptom_label(bone_fractures, 'كسور في العظام | Bone fractures').
symptom_label(joint_pain, 'وجع في المفاصل | Joint pain').
symptom_label(joint_swelling, 'تورم في المفاصل | Joint swelling').
symptom_label(joint_stiffness, 'تيبس في المفاصل | Joint stiffness').
symptom_label(neck_pain, 'وجع في الرقبة | Neck pain').
symptom_label(swelling_neck, 'تورم في الرقبة | Swelling in neck').
symptom_label(tight_feeling_throat, 'احساس بالضغط في الحلق | Tight feeling in throat').
symptom_label(hoarseness, 'بحة في الصوت | Hoarseness').
symptom_label(difficulty_breathing, 'صعوبة تنفس | Difficulty breathing').
symptom_label(moon_face, 'وجه قمري | Moon face').
symptom_label(buffalo_hump, 'سنام الجمل | Buffalo hump').
symptom_label(thin_skin, 'جلد رقيق | Thin skin').
symptom_label(muscle_weakness, 'ضعف عضلي | Muscle weakness').
symptom_label(low_blood_pressure, 'ضغط دم منخفض | Low blood pressure').
symptom_label(darkening_skin, 'اسمرار الجلد | Darkening of skin').
symptom_label(salt_craving, 'رغبة في الملح | Salt craving').
symptom_label(large_waist_circumference, 'كرش كبير | Large waist circumference').
symptom_label(high_blood_pressure, 'ضغط دم عالي | High blood pressure').
symptom_label(high_blood_sugar, 'سكر عالي | High blood sugar').
symptom_label(high_triglycerides, 'دهون عالية | High triglycerides').
symptom_label(low_hdl_cholesterol, 'كوليسترول نافع منخفض | Low HDL cholesterol').
symptom_label(xanthomas, 'تكتلات دهنية في الجلد | Xanthomas').
symptom_label(corneal_arcus, 'حلقة بيضاء حول القرنية | Corneal arcus').
symptom_label(decreased_urine_output, 'نقص في كمية البول | Decreased urine output').
symptom_label(confusion, 'تشوش | Confusion').
symptom_label(pink_cola_urine, 'بول وردي او بني | Pink or cola-colored urine').
symptom_label(foamy_urine, 'بول رغوي | Foamy urine').
symptom_label(swelling_face, 'تورم في الوجه | Swelling in face').
symptom_label(severe_swelling, 'تورم شديد | Severe swelling').
symptom_label(flank_pain, 'وجع في الجنب | Flank pain').
symptom_label(painful_urination, 'وجع عند التبول | Painful urination').
symptom_label(back_side_pain, 'وجع في الظهر او الجنب | Back or side pain').
symptom_label(dark_urine, 'بول غامق | Dark urine').
symptom_label(fluid_retention, 'احتباس سوائل | Fluid retention').
symptom_label(no_specific_symptoms, 'مفيش أعراض محددة | No specific symptoms').
symptom_label(pus_drainage, 'صديد | Pus drainage').
symptom_label(currant_jelly_stools, 'براز يشبه مربى الكشمش | Currant jelly stools').
symptom_label(lethargy, 'خمول | Lethargy').
symptom_label(large_amounts_urine, 'بول بكميات كبيرة | Large amounts of urine').
symptom_label(dehydration, 'جفاف | Dehydration').
symptom_label(seizures, 'تشنجات | Seizures').
symptom_label(lump_neck, 'حبة في الرقبة | Lump in neck').
symptom_label(anxiety, 'قلق | Anxiety').
symptom_label(bulging_eyes, 'جحوظ العينين | Bulging eyes').
symptom_label(low_potassium, 'بوتاسيوم منخفض | Low potassium').
symptom_label(excessive_thirst, 'عطش شديد | Excessive thirst').
symptom_label(pancreatitis, 'التهاب بنكرياس | Pancreatitis').
symptom_label(bone_pain, 'وجع في العظام | Bone pain').
symptom_label(difficulty_walking, 'صعوبة مشي | Difficulty walking').
symptom_label(delayed_growth, 'تأخر نمو | Delayed growth').
symptom_label(pain_spine, 'وجع في العمود الفقري | Pain in spine').
symptom_label(pain_legs, 'وجع في الرجلين | Pain in legs').
symptom_label(bowed_legs, 'تقوس الرجلين | Bowed legs').
symptom_label(tingling_fingers, 'تنميل في الأصابع | Tingling in fingers').
symptom_label(enlarged_hands, 'ايدين كبيرين | Enlarged hands').
symptom_label(enlarged_feet, 'رجلين كبيرين | Enlarged feet').
symptom_label(coarse_facial_features, 'ملامح وجه خشنة | Coarse facial features').
symptom_label(deep_voice, 'صوت غليظ | Deep voice').
symptom_label(snoring, 'شخير | Snoring').
symptom_label(excessive_growth, 'نمو مفرط | Excessive growth').
symptom_label(delayed_puberty, 'تأخر بلوغ | Delayed puberty').
symptom_label(short_stature, 'قصر قامة | Short stature').
symptom_label(short_limbs, 'أطراف قصيرة | Short limbs').
symptom_label(delayed_development, 'تأخر نمو | Delayed development').
symptom_label(joint_problems, 'مشاكل مفاصل | Joint problems').
symptom_label(back_problems, 'مشاكل ظهر | Back problems').
symptom_label(irregular_periods, 'دورة شهرية غير منتظمة | Irregular periods').
symptom_label(milky_breast_discharge, 'افرازات لبنية من الصدر | Milky breast discharge').
symptom_label(infertility, 'عقم | Infertility').
symptom_label(vision_problems, 'مشاكل نظر | Vision problems').
symptom_label(butterfly_rash, 'طفح فراشة على الوجه | Butterfly rash').
symptom_label(skin_rash, 'طفح جلدي | Skin rash').
symptom_label(numbness_hands, 'تنميل في الايدين | Numbness in hands').
symptom_label(loss_sex_drive, 'فقدان الرغبة الجنسية | Loss of sex drive').
symptom_label(skin_darkening, 'اسمرار الجلد | Skin darkening').
symptom_label(personality_changes, 'تغييرات شخصية | Personality changes').
symptom_label(wheezing, 'صفير | Wheezing').
symptom_label(frequent_lung_infections, 'عدوى رئوية متكررة | Frequent lung infections').
symptom_label(abdominal_distension, 'انتفاخ البطن | Abdominal distension').
symptom_label(drooling, 'سيلان لعاب | Drooling').
symptom_label(weakness, 'ضعف | Weakness').
symptom_label(lightheadedness, 'دوخة | Lightheadedness').
symptom_label(loss_consciousness, 'فقدان وعي | Loss of consciousness').
symptom_label(black_stools, 'براز اسود | Black stools').
symptom_label(belching, 'تجشؤ | Belching').
symptom_label(worms_stool, 'ديدان في البراز | Worms in stool').
symptom_label(malnutrition, 'سوء تغذية | Malnutrition').
symptom_label(flushing, 'احمرار الوجه | Flushing').
symptom_label(heart_palpitations, 'خفقان قلب | Heart palpitations').
symptom_label(dry_eyes_mouth, 'عيون وفم جاف | Dry eyes and mouth').
symptom_label(change_bowel_habits, 'تغيير في عادة التبرز | Change in bowel habits').
symptom_label(vague_discomfort_abdomen, 'انزعاج مبهم في البطن | Vague discomfort in abdomen').
symptom_label(worsening_indigestion, 'عسر هضم متزايد | Worsening indigestion').
symptom_label(diabetes_onset, 'ظهور سكر | Diabetes onset').
symptom_label(mucus_stool, 'مخاط في البراز | Mucus in stool').

% -----------------------------------------------------------------

% Mapping numeric IDs to internal disease atoms (so questions.pl can keep numeric IDs)
disease_num(1, d001).
disease_num(2, d002).
disease_num(3, d003).
disease_num(4, d004).
disease_num(5, d005).
disease_num(6, d006).
disease_num(7, d007).
disease_num(8, d008).
disease_num(9, d009).
disease_num(10, d010).
disease_num(10, d011).
disease_num(10, d012).
disease_num(10, d013).
disease_num(10, d014).
disease_num(10, d015).
disease_num(10, d016).
disease_num(10, d017).
disease_num(10, d018).
disease_num(10, d019).
disease_num(10, d020).
disease_num(10, d021).
disease_num(10, d022).
disease_num(10, d023).
disease_num(10, d024).
disease_num(10, d025).
disease_num(10, d026).
disease_num(10, d027).
disease_num(10, d028).
disease_num(10, d029).
disease_num(10, d030).
disease_num(10, d031).
disease_num(10, d032).
disease_num(10, d033).
disease_num(10, d034).
disease_num(10, d035).
disease_num(10, d036).
disease_num(10, d037).
disease_num(10, d038).
disease_num(10, d039).
disease_num(10, d040).
disease_num(41, d041).
disease_num(42, d042).
disease_num(43, d043).
disease_num(44, d044).
disease_num(45, d045).
disease_num(46, d046).
disease_num(47, d047).
disease_num(48, d048).
disease_num(49, d049).
disease_num(50, d050).
disease_num(51, d051).
disease_num(52, d052).
disease_num(53, d053).
disease_num(54, d054).
disease_num(55, d055).
disease_num(56, d056).
disease_num(57, d057).
disease_num(58, d058).
disease_num(59, d059).
disease_num(60, d060).
disease_num(61, d061).
disease_num(62, d062).
disease_num(63, d063).
disease_num(64, d064).
disease_num(65, d065).
disease_num(66, d066).
disease_num(67, d067).
disease_num(68, d068).
disease_num(69, d069).
disease_num(70, d070).
disease_num(71, d071).
disease_num(72, d072).
disease_num(73, d073).
disease_num(74, d074).
disease_num(75, d075).
disease_num(76, d076).
disease_num(77, d077).
disease_num(78, d078).
disease_num(79, d079).
disease_num(80, d080).
disease_num(81, d081).
disease_num(82, d082).
disease_num(83, d083).
disease_num(84, d084).
disease_num(85, d085).
disease_num(86, d086).
disease_num(87, d087).
disease_num(88, d088).
disease_num(89, d089).
disease_num(90, d090).
disease_num(91, d091).
disease_num(92, d092).
disease_num(93, d093).
disease_num(94, d094).
disease_num(95, d095).
disease_num(96, d096).
disease_num(97, d097).
disease_num(98, d098).
disease_num(99, d099).
disease_num(100, d100).
disease_num(101, d101).
disease_num(102, d102).
disease_num(103, d103).
disease_num(104, d104).
disease_num(105, d105).
disease_num(106, d106).
disease_num(107, d107).
disease_num(108, d108).
disease_num(109, d109).
disease_num(110, d110).




% =====================================================
% 1. Acute Appendicitis | التهاب الزائدة الدودية
% =====================================================
disease(
    d001,
    name('Acute Appendicitis', 'التهاب الزائدة الدودية'),
    %الاعراض 
    symptoms([
        'Right lower abdominal pain | ألم في أسفل البطن جهة اليمين',
        'Loss of appetite | فقدان الشهية',
        'Nausea or vomiting | غثيان أو قيء',
        'Fever | ارتفاع في درجة الحرارة'
    ]),
    %قواعد التشخيص 
    diagnostic_rules([
        (has_symptom('Right lower abdominal pain'), 0.4),
        (has_symptom('Nausea or vomiting'), 0.2),
        (has_symptom('Loss of appetite'), 0.2),
        (has_symptom('Fever'), 0.2)
    ]),
    %قائمة العلاجات الممكنة 
    treatment([
        'Surgical removal of appendix (Appendectomy) | استئصال الزائدة الدودية جراحياً',
        'IV fluids | محاليل وريدية',
        'Pre-operative antibiotics | مضادات حيوية قبل العملية'
    ]),
    % ملاحظات إضافية عن المرض، ممكن تستخدم في الشرح للمريض
    notes('Pain usually starts around the umbilicus then shifts to the right lower quadrant. | يبدأ الألم حول السرة ثم ينتقل إلى الجهة اليمنى السفلى من البطن.')
).



% =====================================================
% 2. Peptic Ulcer | قرحة المعدة
% =====================================================
disease(
    d002,
    name('Peptic Ulcer', 'قرحة المعدة'),
    symptoms([
        'Burning epigastric pain | ألم حارق في فُم المعدة',
        'Pain increases when hungry | يزداد الألم عند الجوع',
        'Nausea or bloating | غثيان أو انتفاخ',
        'Vomiting blood (in severe cases) | قيء دموي (في الحالات الشديدة)'
    ]),
    diagnostic_rules([
        (has_symptom('Burning epigastric pain'), 0.5),
        (has_symptom('Pain increases when hungry'), 0.3),
        (has_symptom('Nausea or bloating'), 0.1),
        (has_symptom('Vomiting blood (in severe cases)'), 0.1)
    ]),
    treatment([
        'Proton pump inhibitors (Omeprazole) | مثبطات مضخة البروتون (أوميبرازول)',
        'Avoid spicy food and caffeine | تجنب الأطعمة الحارة والكافيين',
        'Eradicate H. pylori infection if present | علاج عدوى الملوية البوابية إن وُجدت'
    ]),
    notes('Pain usually relieved by eating or taking antacids. | عادة يخف الألم بعد الأكل أو تناول مضادات الحموضة.')
).




% ====================================================
% 3. Diabetes Mellitus | مرض السكر
% ====================================================
disease(
    d003,
    name('Diabetes Mellitus', 'مرض السكر'),
    symptoms([
        'Increased thirst | العطش الزائد',
        'Frequent urination | كثرة التبول',
        'Unexplained weight loss | فقدان وزن غير مبرر',
        'Fatigue | تعب وإرهاق',
        'Blurred vision | تشوش في الرؤية'
    ]),
    diagnostic_rules([
        (has_symptom('Increased thirst'), 0.3),
        (has_symptom('Frequent urination'), 0.3),
        (has_symptom('Unexplained weight loss'), 0.2),
        (has_symptom('Fatigue'), 0.1),
        (has_symptom('Blurred vision'), 0.1)
    ]),
    treatment([
        'Diet and exercise control | تنظيم النظام الغذائي وممارسة الرياضة',
        'Oral hypoglycemic agents (e.g. Metformin) | أدوية خافضة للسكر عن طريق الفم (مثل الميتفورمين)',
        'Insulin therapy if needed | علاج بالأنسولين عند الحاجة'
    ]),
    notes('Diagnosis confirmed by fasting blood glucose ≥126 mg/dL or HbA1c ≥6.5%. | يتم تأكيد التشخيص عندما يكون سكر الدم الصائم ≥126 مجم/ديسيلتر أو HbA1c ≥6.5%.')
).




% ====================================================
% 4. Hypertension | ارتفاع ضغط الدم
% ====================================================
disease(
    d004,
    name('Hypertension', 'ارتفاع ضغط الدم'),
    symptoms([
        'Headache (especially in the morning) | صداع (خصوصاً في الصباح)',
        'Dizziness | دوخة',
        'Blurred vision | تشوش في الرؤية',
        'Nosebleeds (in severe cases) | نزيف الأنف (في الحالات الشديدة)'
    ]),
    diagnostic_rules([
        (has_symptom('Headache (especially in the morning)'), 0.3),
        (has_symptom('Dizziness'), 0.2),
        (has_symptom('Blurred vision'), 0.3),
        (has_symptom('Nosebleeds (in severe cases)'), 0.2)
    ]),
    treatment([
        'Lifestyle modification (low salt, exercise, no smoking) | تعديل نمط الحياة (تقليل الملح، ممارسة الرياضة، التوقف عن التدخين)',
        'Antihypertensive medications (ACE inhibitors, beta-blockers, etc.) | أدوية خافضة للضغط (مثبطات ACE، حاصرات بيتا، إلخ)'
    ]),
    notes('Diagnosis: blood pressure consistently >140/90 mmHg on multiple readings. | التشخيص: ضغط الدم أكثر من 140/90 ملم زئبق في قراءات متعددة.')
).




% ====================================================
% 5. Pneumonia | الالتهاب الرئوي
% ====================================================
disease(
    d005,
    name('Pneumonia', 'الالتهاب الرئوي'),
    symptoms([
        'Cough with sputum | كحة مصحوبة ببلغم',
        'Fever and chills | حرارة مرتفعة مع رعشة',
        'Chest pain while breathing | ألم في الصدر أثناء التنفس',
        'Shortness of breath | ضيق في التنفس',
        'Fatigue | تعب عام'
    ]),
    diagnostic_rules([
        (has_symptom('Cough with sputum'), 0.3),
        (has_symptom('Fever and chills'), 0.3),
        (has_symptom('Chest pain while breathing'), 0.2),
        (has_symptom('Shortness of breath'), 0.1),
        (has_symptom('Fatigue'), 0.1)
    ]),
    treatment([
        'Antibiotic therapy (based on culture if possible) | علاج بالمضادات الحيوية (حسب نتيجة التحليل إن أمكن)',
        'Rest and hydration | راحة وشرب سوائل كثيرة',
        'Oxygen therapy in severe cases | أكسجين في الحالات الشديدة'
    ]),
    notes('Chest X-ray usually shows localized infiltrates. | يظهر في الأشعة على الصدر بؤر التهابية في منطقة محددة.')
).




% ====================================================
% 6. Anemia | فقر الدم
% ====================================================
disease(
    d006,
    name('Anemia', 'فقر الدم'),
    symptoms([
        'Fatigue and weakness | تعب وضعف عام',
        'Pale skin | شحوب في الجلد',
        'Dizziness | دوخة',
        'Shortness of breath | ضيق تنفس أثناء المجهود',
        'Rapid heartbeat | تسارع ضربات القلب'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue and weakness'), 0.3),
        (has_symptom('Pale skin'), 0.3),
        (has_symptom('Dizziness'), 0.2),
        (has_symptom('Shortness of breath'), 0.1),
        (has_symptom('Rapid heartbeat'), 0.1)
    ]),
    treatment([
        'Iron supplements or vitamin B12 injections | مكملات الحديد أو حقن فيتامين ب12',
        'Iron-rich diet (liver, spinach, beans) | نظام غذائي غني بالحديد (الكبد، السبانخ، الفول)',
        'Treat underlying cause | علاج السبب الرئيسي إن وُجد'
    ]),
    notes('Diagnosed by low hemoglobin levels in blood test. | يتم التشخيص عند انخفاض نسبة الهيموغلوبين في فحص الدم.')
).




% ====================================================
% 7. Irritable Bowel Syndrome (IBS) | القولون العصبي
% ====================================================
disease(
    d007,
    name('Irritable Bowel Syndrome', 'القولون العصبي'),
    symptoms([
        'Abdominal pain or cramps | ألم أو تقلصات في البطن',
        'Bloating and gas | انتفاخ وغازات',
        'Constipation or diarrhea | إمساك أو إسهال متكرر',
        'Feeling of incomplete evacuation | شعور بعدم الإفراغ الكامل'
    ]),
    diagnostic_rules([
        (has_symptom('Abdominal pain or cramps'), 0.4),
        (has_symptom('Bloating and gas'), 0.3),
        (has_symptom('Constipation or diarrhea'), 0.2),
        (has_symptom('Feeling of incomplete evacuation'), 0.1)
    ]),
    treatment([
        'High-fiber diet | نظام غذائي غني بالألياف',
        'Stress management and relaxation | تقليل التوتر والاسترخاء',
        'Antispasmodic medications if needed | أدوية مهدئة لتقلصات القولون عند الحاجة'
    ]),
    notes('Symptoms often worsen with stress or certain foods. | الأعراض تزداد مع التوتر أو تناول أطعمة معينة.')
).




% ====================================================
% 8. Hepatitis | التهاب الكبد
% ====================================================
disease(
    d008,
    name('Hepatitis', 'التهاب الكبد'),
    symptoms([
        'Jaundice (yellowing of skin and eyes) | اصفرار الجلد والعينين',
        'Fatigue | تعب عام',
        'Loss of appetite | فقدان الشهية',
        'Abdominal pain (especially right upper side) | ألم في الجزء العلوي الأيمن من البطن',
        'Dark urine | بول داكن اللون'
    ]),
    diagnostic_rules([
        (has_symptom('Jaundice (yellowing of skin and eyes)'), 0.4),
        (has_symptom('Fatigue'), 0.2),
        (has_symptom('Loss of appetite'), 0.2),
        (has_symptom('Abdominal pain (especially right upper side)'), 0.1),
        (has_symptom('Dark urine'), 0.1)
    ]),
    treatment([
        'Rest and adequate hydration | راحة وتناول سوائل بكثرة',
        'Avoid alcohol and liver-toxic drugs | تجنب الكحول والأدوية المضرة بالكبد',
        'Follow-up with liver function tests | متابعة وظائف الكبد بانتظام'
    ]),
    notes('May be viral (Hepatitis A, B, C) or drug-induced. | قد يكون سببه فيروسات (A، B، C) أو أدوية.')
).




% ====================================================
% 9. Bronchitis | الالتهاب الشعبي
% ====================================================
disease(
    d009,
    name('Bronchitis', 'الالتهاب الشعبي'),
    symptoms([
        'Cough with mucus | كحة مصحوبة ببلغم',
        'Chest congestion | احتقان في الصدر',
        'Fever | ارتفاع طفيف في الحرارة',
        'Shortness of breath | ضيق تنفس خفيف',
        'Sore throat | التهاب في الحلق'
    ]),
    diagnostic_rules([
        (has_symptom('Cough with mucus'), 0.4),
        (has_symptom('Chest congestion'), 0.3),
        (has_symptom('Fever'), 0.1),
        (has_symptom('Shortness of breath'), 0.1),
        (has_symptom('Sore throat'), 0.1)
    ]),
    treatment([
        'Cough suppressants and expectorants | أدوية للكحة وطاردة للبلغم',
        'Rest and fluids | راحة وتناول سوائل كثيرة',
        'Avoid smoking and polluted air | تجنب التدخين والهواء الملوث'
    ]),
    notes('Usually caused by viral infection or irritants. | غالباً ما ينتج عن عدوى فيروسية أو مهيجات الهواء.')
).



% ====================================================
% 10. Angina Pectoris | الذبحة الصدرية
% ====================================================
disease(
    d010,
    name('Angina Pectoris', 'الذبحة الصدرية'),
    symptoms([
        'Chest pain or pressure | ألم أو ضغط في منتصف الصدر',
        'Shortness of breath | ضيق في التنفس',
        'Sweating | تعرق شديد',
        'Pain radiates to left arm or jaw | ألم يمتد إلى الذراع الأيسر أو الفك',
        'Nausea | غثيان'
    ]),
    diagnostic_rules([
        (has_symptom('Chest pain or pressure'), 0.4),
        (has_symptom('Shortness of breath'), 0.2),
        (has_symptom('Pain radiates to left arm or jaw'), 0.2),
        (has_symptom('Sweating'), 0.1),
        (has_symptom('Nausea'), 0.1)
    ]),
    treatment([
        'Rest and avoid exertion | راحة وتجنب المجهود',
        'Nitroglycerin tablets for pain relief | أقراص نيتروغليسيرين لتخفيف الألم',
        'Long-term management with beta-blockers or aspirin | علاج طويل المدى بحاصرات بيتا أو الأسبرين'
    ]),
    notes('Triggered by exertion or stress and relieved by rest. | تظهر الأعراض مع المجهود أو التوتر وتتحسن مع الراحة.')
).



% =====================================================
% 11. Gastroesophageal Reflux Disease (GERD) | مرض ارتجاع المرئ
% =====================================================
disease(
    d011,
    name('Gastroesophageal Reflux Disease (GERD)', 'ارتجاع المري'),
    symptoms([
        'Heartburn | حرقة في الصدر',
        'Sour taste in mouth | طعم حامض في الحلق',
        'Difficulty swallowing | صعوبة في البلع', 
        'Regurgitation | ارتجاع الاكل',
        'Chronic cough | كحة مستمرة',
        'Chest pain | وجع في الصدر'
    ]),
    diagnostic_rules([
        (has_symptom('Heartburn | حرقة في الصدر'), 0.3),
        (has_symptom('Sour taste in mouth | طعم حامض في الحلق'), 0.2),
        (has_symptom('Difficulty swallowing | صعوبة في البلع'), 0.15),
        (has_symptom('Chronic cough | كحة مستمرة'), 0.15),
        (has_symptom('Regurgitation | ارتجاع الاكل'), 0.1),
        (has_symptom('Chest pain | وجع في الصدر'), 0.1)
    ]),
    treatment([
        'Antacids | مضادات الحموضة',
        'Proton pump inhibitors | ادوية تقليل حامض المعدة',
        'Lifestyle changes | تغيير طريقة الحياة',
        'Weight loss | إنقاص الوزن',
        'Avoid spicy foods | تجنب الأكل الحار'
    ]),
    notes('Symptoms worse after meals or when lying down | الأعراض بتزيد بعد الأكل او لما تنام')
).

% =====================================================
% 12. Gallstones | حصوات المرارة
% =====================================================
disease(
    d012,
    name('Gallstones', 'حصوات المرارة'),
    symptoms([
        'Severe right upper abdominal pain | وجع جامد في الجنب الأيمن',
        'Back pain between shoulders | وجع بين الاكتاف',
        'Nausea | غثيان',
        'Vomiting | تقيؤ',
        'Jaundice | صفرا في العين',
        'Fever | درجة حرارة'
    ]),
    diagnostic_rules([
        (has_symptom('Severe right upper abdominal pain | وجع جامد في الجنب الأيمن'), 0.4),
        (has_symptom('Back pain between shoulders | وجع بين الاكتاف'), 0.2),
        (has_symptom('Nausea | غثيان'), 0.15),
        (has_symptom('Vomiting | تقيؤ'), 0.15),
        (has_symptom('Jaundice | صفرا في العين'), 0.05),
        (has_symptom('Fever | درجة حرارة'), 0.05)
    ]),
    treatment([
        'Surgery to remove gallbladder | عملية استئصال المرارة',
        'Pain medications | مسكنات وجع',
        'Antibiotics | مضادات حيوية',
        'Gallstone dissolution therapy | علاج لاذابة الحصوات'
    ]),
    notes('Pain often after fatty meals | الوجع بيجي بعد الأكلات الدهنية')
).

% =====================================================
% 13. Cholecystitis | التهاب المرارة
% =====================================================
disease(
    d013,
    name('Cholecystitis', 'التهاب المرارة'),
    symptoms([
        'Severe abdominal pain | وجع شديد في البطن',
        'Fever | درجة حرارة',
        'Nausea | غثيان',
        'Vomiting | تقيؤ',
        'Abdominal tenderness | وجع لما بتضغط على البطن',
        'Loss of appetite | فقدان الشهية'
    ]),
    diagnostic_rules([
        (has_symptom('Severe abdominal pain | وجع شديد في البطن'), 0.35),
        (has_symptom('Fever | درجة حرارة'), 0.2),
        (has_symptom('Nausea | غثيان'), 0.15),
        (has_symptom('Vomiting | تقيؤ'), 0.15),
        (has_symptom('Abdominal tenderness | وجع لما بتضغط على البطن'), 0.1),
        (has_symptom('Loss of appetite | فقدان الشهية'), 0.05)
    ]),
    treatment([
        'Antibiotics | مضادات حيوية',
        'Pain control | مسكنات وجع',
        'Fasting | صيام',
        'IV fluids | محاليل وريدية',
        'Surgery | عملية'
    ]),
    notes('Often caused by gallstones | غالبا بسبب حصوات في المرارة')
).

% =====================================================
% 14. Pancreatitis | التهاب البنكرياس
% =====================================================
disease(
    d014,
    name('Pancreatitis', 'التهاب البنكرياس'),
    symptoms([
        'Severe upper abdominal pain | وجع شديد في اعلى البطن',
        'Pain radiating to back | وجع بيطلع في الظهر',
        'Nausea | غثيان',
        'Vomiting | تقيؤ',
        'Fever | درجة حرارة',
        'Rapid pulse | نبض سريع'
    ]),
    diagnostic_rules([
        (has_symptom('Severe upper abdominal pain | وجع شديد في اعلى البطن'), 0.3),
        (has_symptom('Pain radiating to back | وجع بيطلع في الظهر'), 0.25),
        (has_symptom('Nausea | غثيان'), 0.15),
        (has_symptom('Vomiting | تقيؤ'), 0.15),
        (has_symptom('Fever | درجة حرارة'), 0.1),
        (has_symptom('Rapid pulse | نبض سريع'), 0.05)
    ]),
    treatment([
        'Hospitalization | دخول المستشفى',
        'IV fluids | محاليل وريدية',
        'Pain medications | مسكنات وجع',
        'Antibiotics | مضادات حيوية',
        'Nutritional support | دعم غذائي'
    ]),
    notes('Pain may improve when leaning forward | الوجع بيقل لما تنحني قدام')
).

% =====================================================
% 15. Cirrhosis | تليف الكبد
% =====================================================
disease(
    d015,
    name('Cirrhosis', 'تليف الكبد'),
    symptoms([
        'Fatigue | تعب وإرهاق',
        'Easy bruising | كدمات بسهولة',
        'Jaundice | صفرا',
        'Swollen abdomen | بطمنة',
        'Itchy skin | حكة في الجلد',
        'Weight loss | نقص في الوزن'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue | تعب وإرهاق'), 0.25),
        (has_symptom('Jaundice | صفرا'), 0.2),
        (has_symptom('Swollen abdomen | بطمنة'), 0.2),
        (has_symptom('Easy bruising | كدمات بسهولة'), 0.15),
        (has_symptom('Itchy skin | حكة في الجلد'), 0.1),
        (has_symptom('Weight loss | نقص في الوزن'), 0.1)
    ]),
    treatment([
        'Stop alcohol | وقف الشرب',
        'Medications | أدوية',
        'Diet changes | تغيير الاكل',
        'Liver transplant | زراعة كبد'
    ]),
    notes('Progressive scarring of liver | تندب تدريجي في الكبد')
).

% =====================================================
% 16. Non-Alcoholic Fatty Liver Disease | مرض الكبد الدهني
% =====================================================
disease(
    d016,
    name('Non-Alcoholic Fatty Liver Disease', 'الكبد الدهني'),
    symptoms([
        'Fatigue | تعب',
        'Right upper abdominal pain | وجع في الجنب الأيمن',
        'Abdominal swelling | انتفاخ في البطن',
        'Usually no symptoms | غالبا مفيش أعراض'
    ]),
    diagnostic_rules([
        (has_symptom('Usually no symptoms | غالبا مفيش أعراض'), 0.4),
        (has_symptom('Fatigue | تعب'), 0.3),
        (has_symptom('Right upper abdominal pain | وجع في الجنب الأيمن'), 0.2),
        (has_symptom('Abdominal swelling | انتفاخ في البطن'), 0.1)
    ]),
    treatment([
        'Weight loss | إنقاص الوزن',
        'Exercise | رياضة',
        'Healthy diet | أكل صحي',
        'Control diabetes | تحسين السكر'
    ]),
    notes('Associated with obesity and diabetes | مرتبط بالوزن الزايد والسكر')
).

% =====================================================
% 17. Celiac Disease | مرض السيلياك
% =====================================================
disease(
    d017,
    name('Celiac Disease', 'حساسية القمح'),
    symptoms([
        'Diarrhea | إسهال',
        'Abdominal bloating | انتفاخ في البطن',
        'Fatigue | تعب',
        'Weight loss | نقص في الوزن',
        'Anemia | أنيميا',
        'Gas | غازات'
    ]),
    diagnostic_rules([
        (has_symptom('Diarrhea | إسهال'), 0.25),
        (has_symptom('Abdominal bloating | انتفاخ في البطن'), 0.2),
        (has_symptom('Fatigue | تعب'), 0.15),
        (has_symptom('Weight loss | نقص في الوزن'), 0.15),
        (has_symptom('Anemia | أنيميا'), 0.15),
        (has_symptom('Gas | غازات'), 0.1)
    ]),
    treatment([
        'Gluten-free diet | أكل بدون جلوتين',
        'Nutritional supplements | فيتامينات',
        'Follow-up care | متابعة'
    ]),
    notes('Autoimmune reaction to gluten | تفاعل مناعي ضد الجلوتين')
).

% =====================================================
% 18. Crohn''s Disease | مرض كرون
% =====================================================

disease(
    d018,
    name('Crohn\'s Disease', 'مرض كرون'),
    symptoms([
        'Diarrhea | إسهال',
        'Abdominal pain | وجع في البطن',
        'Blood in stool | دم في البراز',
        'Fatigue | تعب',
        'Weight loss | نقص في الوزن',
        'Fever | درجة حرارة'
    ]),
    diagnostic_rules([
        (has_symptom('Diarrhea | إسهال'), 0.25),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.2),
        (has_symptom('Blood in stool | دم في البراز'), 0.2),
        (has_symptom('Fatigue | تعب'), 0.15),
        (has_symptom('Weight loss | نقص في الوزن'), 0.1),
        (has_symptom('Fever | درجة حرارة'), 0.1)
    ]),
    treatment([
        'Anti-inflammatory drugs | أدوية ضد الالتهاب',
        'Immunosuppressants | أدوية تثبيط المناعة',
        'Surgery | عملية',
        'Diet changes | تغيير الاكل'
    ]),
    notes('Can affect any part of digestive tract | بيأثر على أي جزء في الجهاز الهضمي')
).

% =====================================================
% 19. Ulcerative Colitis | التهاب القولون التقرحي
% =====================================================
disease(
    d019,
    name('Ulcerative Colitis', 'التهاب القولون التقرحي'),
    symptoms([
        'Bloody diarrhea | إسهال دموي',
        'Abdominal pain | وجع في البطن',
        'Urgent bowel movements | طراش مفاجئ',
        'Weight loss | نقص في الوزن',
        'Fatigue | تعب',
        'Fever | درجة حرارة'
    ]),
    diagnostic_rules([
        (has_symptom('Bloody diarrhea | إسهال دموي'), 0.3),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.2),
        (has_symptom('Urgent bowel movements | طراش مفاجئ'), 0.15),
        (has_symptom('Fatigue | تعب'), 0.15),
        (has_symptom('Weight loss | نقص في الوزن'), 0.1),
        (has_symptom('Fever | درجة حرارة'), 0.1)
    ]),
    treatment([
        'Anti-inflammatory medications | أدوية ضد الالتهاب',
        'Immunosuppressants | أدوية تثبيط المناعة',
        'Surgery | عملية',
        'Diet management | تحكم في الأكل'
    ]),
    notes('Affects colon and rectum only | بيأثر على القولون والمستقيم بس')
).

% =====================================================
% 20. Gastroenteritis | برد في المعدة
% =====================================================
disease(
    d020,
    name('Gastroenteritis', 'برد في المعدة'),
    symptoms([
        'Watery diarrhea | إسهال مائي',
        'Abdominal cramps | تقلصات في البطن',
        'Nausea | غثيان',
        'Vomiting | تقيؤ',
        'Fever | درجة حرارة',
        'Headache | وجع راس'
    ]),
    diagnostic_rules([
        (has_symptom('Watery diarrhea | إسهال مائي'), 0.25),
        (has_symptom('Nausea | غثيان'), 0.2),
        (has_symptom('Vomiting | تقيؤ'), 0.2),
        (has_symptom('Abdominal cramps | تقلصات في البطن'), 0.15),
        (has_symptom('Fever | درجة حرارة'), 0.1),
        (has_symptom('Headache | وجع راس'), 0.1)
    ]),
    treatment([
        'Oral rehydration | شرب سوائل',
        'IV fluids | محاليل وريدية',
        'Bland diet | أكل خفيف',
        'Rest | راحة'
    ]),
    notes('Usually viral infection | غالبا عدوى فيروسية')
).


% =====================================================
% 21. Gastritis | التهاب المعدة
% =====================================================
disease(
    d021,
    name('Gastritis', 'التهاب المعدة'),
    symptoms([
        'Upper abdominal pain | وجع في اعلى البطن',
        'Nausea | غثيان',
        'Vomiting | تقيؤ',
        'Indigestion | عسر هضم',
        'Loss of appetite | فقدان الشهية',
        'Bloating | انتفاخ'
    ]),
    diagnostic_rules([
        (has_symptom('Upper abdominal pain | وجع في اعلى البطن'), 0.3),
        (has_symptom('Nausea | غثيان'), 0.2),
        (has_symptom('Indigestion | عسر هضم'), 0.15),
        (has_symptom('Vomiting | تقيؤ'), 0.15),
        (has_symptom('Bloating | انتفاخ'), 0.1),
        (has_symptom('Loss of appetite | فقدان الشهية'), 0.1)
    ]),
    treatment([
        'Antacids | مضادات الحموضة',
        'Proton pump inhibitors | ادوية تقليل الحمض',
        'Avoid irritants | تجنب المهيجات',
        'Diet changes | تغيير الاكل'
    ]),
    notes('Can be acute or chronic | ممكن يكون حاد او مزمن')
).

% =====================================================
% 22. Hemorrhoids | بواسير
% =====================================================
disease(
    d022,
    name('Hemorrhoids', 'بواسير'),
    symptoms([
        'Rectal bleeding | نزيف من الشرج',
        'Itching around anus | حكة حول الشرج',
        'Pain | وجع',
        'Swelling around anus | تورم حول الشرج',
        'Lump near anus | حبة قرب الشرج'
    ]),
    diagnostic_rules([
        (has_symptom('Rectal bleeding | نزيف من الشرج'), 0.35),
        (has_symptom('Itching around anus | حكة حول الشرج'), 0.25),
        (has_symptom('Pain | وجع'), 0.2),
        (has_symptom('Swelling around anus | تورم حول الشرج'), 0.1),
        (has_symptom('Lump near anus | حبة قرب الشرج'), 0.1)
    ]),
    treatment([
        'Topical creams | كريمات موضعية',
        'Warm baths | حمامات دافئة',
        'Increased fiber | زيادة الألياف',
        'Surgery in severe cases | عملية في الحالات الشديدة'
    ]),
    notes('Common during pregnancy | منتشرة في الحمل')
).

% =====================================================
% 23. Anal Fissure | شرخ شرجي
% =====================================================
disease(
    d023,
    name('Anal Fissure', 'شرخ شرجي'),
    symptoms([
        'Pain during bowel movements | وجع وقت التبرز',
        'Bright red blood | دم احمر فاتح',
        'Itching | حكة',
        'Visible tear | جرح مرئي'
    ]),
    diagnostic_rules([
        (has_symptom('Pain during bowel movements | وجع وقت التبرز'), 0.5),
        (has_symptom('Bright red blood | دم احمر فاتح'), 0.3),
        (has_symptom('Itching | حكة'), 0.1),
        (has_symptom('Visible tear | جرح مرئي'), 0.1)
    ]),
    treatment([
        'Stool softeners | ملينات',
        'Topical anesthetics | مخدر موضعي',
        'Warm baths | حمامات دافئة',
        'Surgery if chronic | عملية لو مزمن'
    ]),
    notes('Caused by hard stools | بيحصل بسبب البراز الصلب')
).

% =====================================================
% 24. Peritonitis | التهاب الغشاء البريتوني
% =====================================================
disease(
    d024,
    name('Peritonitis', 'التهاب الصفاق'),
    symptoms([
        'Severe abdominal pain | وجع شديد في البطن',
        'Abdominal tenderness | الم عند لمس البطن',
        'Fever | درجة حرارة',
        'Nausea | غثيان',
        'Vomiting | تقيؤ',
        'Swollen abdomen | بطن منتفخ'
    ]),
    diagnostic_rules([
        (has_symptom('Severe abdominal pain | وجع شديد في البطن'), 0.35),
        (has_symptom('Fever | درجة حرارة'), 0.2),
        (has_symptom('Abdominal tenderness | الم عند لمس البطن'), 0.15),
        (has_symptom('Vomiting | تقيؤ'), 0.15),
        (has_symptom('Nausea | غثيان'), 0.1),
        (has_symptom('Swollen abdomen | بطن منتفخ'), 0.05)
    ]),
    treatment([
        'Emergency hospitalization | مستشفى طوارئ',
        'IV antibiotics | مضادات حيوية وريدية',
        'Surgery | عملية',
        'Pain control | مسكنات'
    ]),
    notes('Medical emergency | حالة طارئة')
).

% =====================================================
% 25. Intestinal Obstruction | انسداد امعاء
% =====================================================
disease(
    d025,
    name('Intestinal Obstruction', 'انسداد امعاء'),
    symptoms([
        'Abdominal cramping | تقلصات في البطن',
        'Bloating | انتفاخ',
        'Cannot pass gas | مش بقدر أفسي',
        'Cannot pass stool | مش بقدر أتبرز',
        'Nausea | غثيان',
        'Vomiting | تقيؤ'
    ]),
    diagnostic_rules([
        (has_symptom('Cannot pass stool | مش بقدر أتبرز'), 0.25),
        (has_symptom('Cannot pass gas | مش بقدر أفسي'), 0.25),
        (has_symptom('Abdominal cramping | تقلصات في البطن'), 0.2),
        (has_symptom('Vomiting | تقيؤ'), 0.15),
        (has_symptom('Bloating | انتفاخ'), 0.1),
        (has_symptom('Nausea | غثيان'), 0.05)
    ]),
    treatment([
        'Hospitalization | مستشفى',
        'NG tube | أنبوبة انف معدة',
        'IV fluids | محاليل وريدية',
        'Surgery | عملية'
    ]),
    notes('Can be life-threatening | ممكن يسبب خطر على الحياة')
).

% =====================================================
% 26. H. pylori Infection | جرثومة المعدة
% =====================================================
disease(
    d026,
    name('H. pylori Infection', 'جرثومة المعدة'),
    symptoms([
        'Abdominal pain | وجع في البطن',
        'Bloating | انتفاخ',
        'Nausea | غثيان',
        'Loss of appetite | فقدان الشهية',
        'Frequent burping | تجشؤ كتير',
        'Weight loss | نقص في الوزن'
    ]),
    diagnostic_rules([
        (has_symptom('Abdominal pain | وجع في البطن'), 0.3),
        (has_symptom('Bloating | انتفاخ'), 0.2),
        (has_symptom('Nausea | غثيان'), 0.15),
        (has_symptom('Frequent burping | تجشؤ كتير'), 0.15),
        (has_symptom('Loss of appetite | فقدان الشهية'), 0.1),
        (has_symptom('Weight loss | نقص في الوزن'), 0.1)
    ]),
    treatment([
        'Antibiotics | مضادات حيوية',
        'Proton pump inhibitors | ادوية تقليل الحمض',
        'Follow-up testing | تحاليل متابعة'
    ]),
    notes('Common cause of ulcers | سبب شائع للقرحة')
).

% =====================================================
% 27. Chronic Kidney Disease | مرض الكلى المزمن
% =====================================================
disease(
    d027,
    name('Chronic Kidney Disease', 'فشل كلوي مزمن'),
    symptoms([
        'Fatigue | تعب',
        'Swollen feet | تورم في الرجلين',
        'Shortness of breath | ضيق تنفس',
        'Nausea | غثيان',
        'Poor appetite | ضعف شهية',
        'Muscle cramps | تقلصات عضلية'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue | تعب'), 0.25),
        (has_symptom('Swollen feet | تورم في الرجلين'), 0.2),
        (has_symptom('Shortness of breath | ضيق تنفس'), 0.2),
        (has_symptom('Nausea | غثيان'), 0.15),
        (has_symptom('Poor appetite | ضعف شهية'), 0.1),
        (has_symptom('Muscle cramps | تقلصات عضلية'), 0.1)
    ]),
    treatment([
        'Blood pressure control | تحسين ضغط الدم',
        'Diabetes control | تحسين السكر',
        'Dialysis | غسيل كلوي',
        'Kidney transplant | زراعة كلية'
    ]),
    notes('Progressive loss of kidney function | فقدان تدريجي لوظيفة الكلى')
).

% =====================================================
% 28. Kidney Stones | حصوات الكلى
% =====================================================
disease(
    d028,
    name('Kidney Stones', 'حصوات الكلى'),
    symptoms([
        'Severe flank pain | وجع شديد في الجنب',
        'Pain radiating to groin | وجع بيوصل للاربية',
        'Blood in urine | دم في البول',
        'Nausea | غثيان',
        'Vomiting | تقيؤ',
        'Urinary urgency | حاجة مفاجئة للتبول'
    ]),
    diagnostic_rules([
        (has_symptom('Severe flank pain | وجع شديد في الجنب'), 0.4),
        (has_symptom('Pain radiating to groin | وجع بيوصل للاربية'), 0.2),
        (has_symptom('Blood in urine | دم في البول'), 0.15),
        (has_symptom('Nausea | غثيان'), 0.1),
        (has_symptom('Vomiting | تقيؤ'), 0.1),
        (has_symptom('Urinary urgency | حاجة مفاجئة للتبول'), 0.05)
    ]),
    treatment([
        'Pain medication | مسكنات',
        'Increased fluid intake | شرب سوائل كتير',
        'Medical therapy | علاج طبي',
        'Surgery if large | عملية لو كبيرة'
    ]),
    notes('Pain comes in waves | الوجع بيجي على شكل موجات')
).

% =====================================================
% 29. Hyperthyroidism | زيادة افراز الغدة الدرقية
% =====================================================
disease(
    d029,
    name('Hyperthyroidism', 'زيادة نشاط الغدة الدرقية'),
    symptoms([
        'Weight loss | نقص في الوزن',
        'Rapid heartbeat | نبض سريع',
        'Nervousness | عصبية',
        'Increased sweating | عرق كتير',
        'Tremors | رعشة',
        'Heat intolerance | ما بقدرش الحر'
    ]),
    diagnostic_rules([
        (has_symptom('Weight loss | نقص في الوزن'), 0.25),
        (has_symptom('Rapid heartbeat | نبض سريع'), 0.2),
        (has_symptom('Nervousness | عصبية'), 0.15),
        (has_symptom('Increased sweating | عرق كتير'), 0.15),
        (has_symptom('Tremors | رعشة'), 0.15),
        (has_symptom('Heat intolerance | ما بقدرش الحر'), 0.1)
    ]),
    treatment([
        'Anti-thyroid medications | ادوية ضد الدرقية',
        'Radioactive iodine | يود مشع',
        'Beta blockers | حاصلات بيتا',
        'Surgery | عملية'
    ]),
    notes('Most common cause is Graves disease | اكتر سبب هو مرض جريفز')
).

% =====================================================
% 30. Hypothyroidism | خمول الغدة الدرقية
% =====================================================
disease(
    d030,
    name('Hypothyroidism', 'خمول الغدة الدرقية'),
    symptoms([
        'Fatigue | تعب',
        'Weight gain | زيادة وزن',
        'Feeling cold | احساس بالبرد',
        'Constipation | امساك',
        'Dry skin | جلد جاف',
        'Depression | اكتئاب'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue | تعب'), 0.3),
        (has_symptom('Weight gain | زيادة وزن'), 0.2),
        (has_symptom('Feeling cold | احساس بالبرد'), 0.15),
        (has_symptom('Constipation | امساك'), 0.15),
        (has_symptom('Dry skin | جلد جاف'), 0.1),
        (has_symptom('Depression | اكتئاب'), 0.1)
    ]),
    treatment([
        'Thyroid hormone replacement | تعويض هرمون الدرقية',
        'Regular monitoring | متابعة منتظمة',
        'Dose adjustment | تعديل الجرعة'
    ]),
    notes('Most common cause is Hashimoto | اكتر سبب هو هاشيموتو')
).



% =====================================================
% 31. Diabetes Mellitus | مرض السكر
% =====================================================
disease(
    d031,
    name('Diabetes Mellitus', 'مرض السكر'),
    symptoms([
        'Frequent urination | تبول كتير',
        'Increased thirst | عطش كتير',
        'Extreme hunger | جوع شديد',
        'Unexplained weight loss | نقص وزن بدون سبب',
        'Fatigue | تعب',
        'Blurred vision | زغللة في العين'
    ]),
    diagnostic_rules([
        (has_symptom('Frequent urination | تبول كتير'), 0.25),
        (has_symptom('Increased thirst | عطش كتير'), 0.2),
        (has_symptom('Extreme hunger | جوع شديد'), 0.15),
        (has_symptom('Unexplained weight loss | نقص وزن بدون سبب'), 0.15),
        (has_symptom('Fatigue | تعب'), 0.15),
        (has_symptom('Blurred vision | زغللة في العين'), 0.1)
    ]),
    treatment([
        'Insulin therapy | علاج بالانسولين',
        'Oral medications | حبوب السكر',
        'Diet control | تحكم في الاكل',
        'Exercise | رياضة',
        'Blood sugar monitoring | متابعة السكر'
    ]),
    notes('Chronic condition requiring lifelong management | مرض مزمن محتاج متابعة طول العمر')
).

% =====================================================
% 32. Hypertension | ضغط الدم العالي
% =====================================================
disease(
    d032,
    name('Hypertension', 'ضغط دم عالي'),
    symptoms([
        'Headaches | صداع',
        'Dizziness | دوخة',
        'Blurred vision | زغللة',
        'Chest pain | وجع في الصدر',
        'Shortness of breath | ضيق تنفس',
        'Often no symptoms | غالبا مفيش أعراض'
    ]),
    diagnostic_rules([
        (has_symptom('Often no symptoms | غالبا مفيش أعراض'), 0.3),
        (has_symptom('Headaches | صداع'), 0.2),
        (has_symptom('Dizziness | دوخة'), 0.15),
        (has_symptom('Blurred vision | زغللة'), 0.15),
        (has_symptom('Chest pain | وجع في الصدر'), 0.1),
        (has_symptom('Shortness of breath | ضيق تنفس'), 0.1)
    ]),
    treatment([
        'Lifestyle changes | تغيير طريقة الحياة',
        'Blood pressure medications | ادوية الضغط',
        'Diet modification | تغيير النظام الغذائي',
        'Regular exercise | رياضة منتظمة'
    ]),
    notes('Silent killer - often no symptoms | القاتل الصامت - غالبا مفيش أعراض')
).

% =====================================================
% 33. Pneumonia | الالتهاب الرئوي
% =====================================================
disease(
    d033,
    name('Pneumonia', 'الالتهاب الرئوي'),
    symptoms([
        'Cough with phlegm | كحة بلغم',
        'Fever | درجة حرارة',
        'Chills | رعشة',
        'Shortness of breath | ضيق تنفس',
        'Chest pain | وجع في الصدر',
        'Fatigue | تعب'
    ]),
    diagnostic_rules([
        (has_symptom('Cough with phlegm | كحة بلغم'), 0.25),
        (has_symptom('Fever | درجة حرارة'), 0.2),
        (has_symptom('Shortness of breath | ضيق تنفس'), 0.2),
        (has_symptom('Chills | رعشة'), 0.15),
        (has_symptom('Chest pain | وجع في الصدر'), 0.1),
        (has_symptom('Fatigue | تعب'), 0.1)
    ]),
    treatment([
        'Antibiotics | مضادات حيوية',
        'Fever reducers | مخفضات الحرارة',
        'Cough medicine | ادوية الكحة',
        'Rest | راحة',
        'Plenty of fluids | سوائل كتير'
    ]),
    notes('Can be bacterial or viral | ممكن يكون بكتيري او فيروسي')
).

% =====================================================
% 34. Anemia | انيميا
% =====================================================
disease(
    d034,
    name('Anemia', 'انيميا'),
    symptoms([
        'Fatigue | تعب',
        'Weakness | ضعف',
        'Pale skin | شحوب',
        'Shortness of breath | ضيق تنفس',
        'Dizziness | دوخة',
        'Headaches | صداع'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue | تعب'), 0.3),
        (has_symptom('Weakness | ضعف'), 0.2),
        (has_symptom('Pale skin | شحوب'), 0.15),
        (has_symptom('Shortness of breath | ضيق تنفس'), 0.15),
        (has_symptom('Dizziness | دوخة'), 0.1),
        (has_symptom('Headaches | صداع'), 0.1)
    ]),
    treatment([
        'Iron supplements | حديد',
        'Vitamin B12 | فيتامين ب12',
        'Folic acid | فوليك اسيد',
        'Diet changes | تغيير الاكل',
        'Blood transfusion if severe | نقل دم لو حالة شديدة'
    ]),
    notes('Low red blood cell count | نقص في كرات الدم الحمراء')
).

% =====================================================
% 35. Irritable Bowel Syndrome | القولون العصبي
% =====================================================
disease(
    d035,
    name('Irritable Bowel Syndrome', 'القولون العصبي'),
    symptoms([
        'Abdominal cramping | تقلصات في البطن',
        'Bloating | انتفاخ',
        'Gas | غازات',
        'Diarrhea | اسهال',
        'Constipation | امساك',
        'Mucus in stool | مخاط في البراز'
    ]),
    diagnostic_rules([
        (has_symptom('Abdominal cramping | تقلصات في البطن'), 0.25),
        (has_symptom('Bloating | انتفاخ'), 0.2),
        (has_symptom('Gas | غازات'), 0.15),
        (has_symptom('Diarrhea | اسهال'), 0.15),
        (has_symptom('Constipation | امساك'), 0.15),
        (has_symptom('Mucus in stool | مخاط في البراز'), 0.1)
    ]),
    treatment([
        'Diet changes | تغيير الاكل',
        'Stress management | التحكم في التوتر',
        'Fiber supplements | ألياف',
        'Medications for symptoms | ادوية للأعراض'
    ]),
    notes('Chronic condition that comes and goes | مرض مزمن بيجي ويروح')
).

% =====================================================
% 36. Hepatitis | التهاب الكبد
% =====================================================
disease(
    d036,
    name('Hepatitis', 'التهاب الكبد'),
    symptoms([
        'Fatigue | تعب',
        'Jaundice | صفرا',
        'Abdominal pain | وجع في البطن',
        'Loss of appetite | فقدان شهية',
        'Nausea | غثيان',
        'Dark urine | بول غامق'
    ]),
    diagnostic_rules([
        (has_symptom('Jaundice | صفرا'), 0.3),
        (has_symptom('Fatigue | تعب'), 0.2),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.15),
        (has_symptom('Loss of appetite | فقدان شهية'), 0.15),
        (has_symptom('Nausea | غثيان'), 0.1),
        (has_symptom('Dark urine | بول غامق'), 0.1)
    ]),
    treatment([
        'Antiviral medications | ادوية مضادة للفيروسات',
        'Rest | راحة',
        'Avoid alcohol | تجنب الشرب',
        'Healthy diet | اكل صحي'
    ]),
    notes('Can be viral A, B, C or alcoholic | ممكن فيروسي A, B, C او كحولي')
).

% =====================================================
% 37. Bronchitis | التهاب الشعب الهوائية
% =====================================================
disease(
    d037,
    name('Bronchitis', 'التهاب الشعب'),
    symptoms([
        'Persistent cough | كحة مستمرة',
        'Production of mucus | بلغم',
        'Fatigue | تعب',
        'Shortness of breath | ضيق تنفس',
        'Chest discomfort | انزعاج في الصدر',
        'Fever | درجة حرارة'
    ]),
    diagnostic_rules([
        (has_symptom('Persistent cough | كحة مستمرة'), 0.35),
        (has_symptom('Production of mucus | بلغم'), 0.25),
        (has_symptom('Shortness of breath | ضيق تنفس'), 0.15),
        (has_symptom('Fatigue | تعب'), 0.1),
        (has_symptom('Chest discomfort | انزعاج في الصدر'), 0.1),
        (has_symptom('Fever | درجة حرارة'), 0.05)
    ]),
    treatment([
        'Cough suppressants | ادوية كحة',
        'Bronchodilators | موسعات شعب',
        'Anti-inflammatory drugs | مضادات التهاب',
        'Rest | راحة',
        'Fluids | سوائل'
    ]),
    notes('Acute or chronic | ممكن يكون حاد او مزمن')
).

% =====================================================
% 38. Angina Pectoris | ذبحة صدرية
% =====================================================
disease(
    d038,
    name('Angina Pectoris', 'ذبحة صدرية'),
    symptoms([
        'Chest pain | وجع في الصدر',
        'Pain radiating to arm | وجع بيوصل للذراع',
        'Shortness of breath | ضيق تنفس',
        'Nausea | غثيان',
        'Fatigue | تعب',
        'Sweating | عرق'
    ]),
    diagnostic_rules([
        (has_symptom('Chest pain | وجع في الصدر'), 0.4),
        (has_symptom('Pain radiating to arm | وجع بيوصل للذراع'), 0.2),
        (has_symptom('Shortness of breath | ضيق تنفس'), 0.15),
        (has_symptom('Sweating | عرق'), 0.1),
        (has_symptom('Nausea | غثيان'), 0.1),
        (has_symptom('Fatigue | تعب'), 0.05)
    ]),
    treatment([
        'Nitroglycerin | نتروجليسرين',
        'Beta blockers | حاصلات بيتا',
        'Calcium channel blockers | حاصلات قنوات الكالسيوم',
        'Lifestyle changes | تغيير طريقة الحياة'
    ]),
    notes('Chest pain due to heart disease | وجع صدر بسبب مرض في القلب')
).

% =====================================================
% 39. Diverticulitis | التهاب الرتج
% =====================================================
disease(
    d039,
    name('Diverticulitis', 'التهاب الرتج'),
    symptoms([
        'Left lower abdominal pain | وجع في اسفل البطن جهة الشمال',
        'Fever | درجة حرارة',
        'Nausea | غثيان',
        'Vomiting | تقيؤ',
        'Constipation | امساك',
        'Diarrhea | اسهال'
    ]),
    diagnostic_rules([
        (has_symptom('Left lower abdominal pain | وجع في اسفل البطن جهة الشمال'), 0.4),
        (has_symptom('Fever | درجة حرارة'), 0.2),
        (has_symptom('Nausea | غثيان'), 0.15),
        (has_symptom('Vomiting | تقيؤ'), 0.1),
        (has_symptom('Constipation | امساك'), 0.1),
        (has_symptom('Diarrhea | اسهال'), 0.05)
    ]),
    treatment([
        'Antibiotics | مضادات حيوية',
        'Liquid diet | اكل سايع',
        'Pain relievers | مسكنات',
        'Surgery if severe | عملية لو حالة شديدة'
    ]),
    notes('Inflammation of small pouches in colon | التهاب جيوب صغيرة في القولون')
).

% =====================================================
% 40. Gout | النقرس
% =====================================================
disease(
    d040,
    name('Gout', 'النقرس'),
    symptoms([
        'Severe joint pain | وجع شديد في المفصل',
        'Swelling | تورم',
        'Redness | احمرار',
        'Warmth | سخونة',
        'Tenderness | الم عند اللمس'
    ]),
    diagnostic_rules([
        (has_symptom('Severe joint pain | وجع شديد في المفصل'), 0.4),
        (has_symptom('Swelling | تورم'), 0.2),
        (has_symptom('Redness | احمرار'), 0.15),
        (has_symptom('Warmth | سخونة'), 0.15),
        (has_symptom('Tenderness | الم عند اللمس'), 0.1)
    ]),
    treatment([
        'NSAIDs | مضادات التهاب غير ستيرويدية',
        'Colchicine | كولشيسين',
        'Corticosteroids | كورتيزون',
        'Lifestyle changes | تغيير طريقة الحياة'
    ]),
    notes('Often affects big toe | بيأثر غالبا على اصبع القدم الكبير')
).

% =====================================================
% 41. Osteoporosis | هشاشة العظام
% =====================================================
disease(
    d041,
    name('Osteoporosis', 'هشاشة العظام'),
    symptoms([
        'Back pain | وجع في الظهر',
        'Loss of height | نقص في الطول',
        'Stooped posture | انحناء في القامة',
        'Bone fractures | كسور في العظام',
        'Often no symptoms | غالبا مفيش أعراض'
    ]),
    diagnostic_rules([
        (has_symptom('Often no symptoms | غالبا مفيش أعراض'), 0.3),
        (has_symptom('Back pain | وجع في الظهر'), 0.25),
        (has_symptom('Bone fractures | كسور في العظام'), 0.2),
        (has_symptom('Loss of height | نقص في الطول'), 0.15),
        (has_symptom('Stooped posture | انحناء في القامة'), 0.1)
    ]),
    treatment([
        'Calcium supplements | كالسيوم',
        'Vitamin D | فيتامين د',
        'Bisphosphonates | بيسفوسفونيت',
        'Exercise | رياضة'
    ]),
    notes('Weakening of bones | ضعف في العظام')
).

% =====================================================
% 42. Rheumatoid Arthritis | الروماتويد
% =====================================================
disease(
    d042,
    name('Rheumatoid Arthritis', 'الروماتويد'),
    symptoms([
        'Joint pain | وجع في المفاصل',
        'Joint swelling | تورم في المفاصل',
        'Joint stiffness | تيبس في المفاصل',
        'Fatigue | تعب',
        'Fever | درجة حرارة',
        'Weight loss | نقص في الوزن'
    ]),
    diagnostic_rules([
        (has_symptom('Joint pain | وجع في المفاصل'), 0.3),
        (has_symptom('Joint swelling | تورم في المفاصل'), 0.25),
        (has_symptom('Joint stiffness | تيبس في المفاصل'), 0.2),
        (has_symptom('Fatigue | تعب'), 0.15),
        (has_symptom('Fever | درجة حرارة'), 0.05),
        (has_symptom('Weight loss | نقص في الوزن'), 0.05)
    ]),
    treatment([
        'NSAIDs | مضادات التهاب',
        'DMARDs | ادوية الروماتويد',
        'Biologics | بيولوجيك',
        'Physical therapy | علاج طبيعي'
    ]),
    notes('Autoimmune disease | مرض مناعي ذاتي')
).

% =====================================================
% 43. Thyroiditis | التهاب الغدة الدرقية
% =====================================================
disease(
    d043,
    name('Thyroiditis', 'التهاب الغدة الدرقية'),
    symptoms([
        'Neck pain | وجع في الرقبة',
        'Fatigue | تعب',
        'Weight gain | زيادة وزن',
        'Depression | اكتئاب',
        'Muscle aches | وجع في العضلات',
        'Fever | درجة حرارة'
    ]),
    diagnostic_rules([
        (has_symptom('Neck pain | وجع في الرقبة'), 0.3),
        (has_symptom('Fatigue | تعب'), 0.2),
        (has_symptom('Weight gain | زيادة وزن'), 0.15),
        (has_symptom('Muscle aches | وجع في العضلات'), 0.15),
        (has_symptom('Depression | اكتئاب'), 0.1),
        (has_symptom('Fever | درجة حرارة'), 0.1)
    ]),
    treatment([
        'Anti-inflammatory drugs | مضادات التهاب',
        'Beta blockers | حاصلات بيتا',
        'Thyroid hormone replacement | تعويض هرمون الدرقية',
        'Pain relievers | مسكنات'
    ]),
    notes('Inflammation of thyroid gland | التهاب في الغدة الدرقية')
).

% =====================================================
% 44. Goiter | تضخم الغدة الدرقية
% =====================================================
disease(
    d044,
    name('Goiter', 'تضخم الغدة الدرقية'),
    symptoms([
        'Swelling in neck | تورم في الرقبة',
        'Tight feeling in throat | احساس بالضغط في الحلق',
        'Cough | كحة',
        'Hoarseness | بحة في الصوت',
        'Difficulty swallowing | صعوبة بلع',
        'Difficulty breathing | صعوبة تنفس'
    ]),
    diagnostic_rules([
        (has_symptom('Swelling in neck | تورم في الرقبة'), 0.4),
        (has_symptom('Tight feeling in throat | احساس بالضغط في الحلق'), 0.2),
        (has_symptom('Difficulty swallowing | صعوبة بلع'), 0.15),
        (has_symptom('Cough | كحة'), 0.1),
        (has_symptom('Hoarseness | بحة في الصوت'), 0.1),
        (has_symptom('Difficulty breathing | صعوبة تنفس'), 0.05)
    ]),
    treatment([
        'Observation | متابعة',
        'Medications | ادوية',
        'Radioactive iodine | يود مشع',
        'Surgery | عملية'
    ]),
    notes('Enlargement of thyroid gland | تضخم في الغدة الدرقية')
).

% =====================================================
% 45. Cushing Syndrome | متلازمة كوشينج
% =====================================================
disease(
    d045,
    name('Cushing Syndrome', 'متلازمة كوشينج'),
    symptoms([
        'Weight gain | زيادة وزن',
        'Moon face | وجه قمري',
        'Buffalo hump | سنام الجمل',
        'Thin skin | جلد رقيق',
        'Easy bruising | كدمات بسهولة',
        'Muscle weakness | ضعف عضلي'
    ]),
    diagnostic_rules([
        (has_symptom('Weight gain | زيادة وزن'), 0.25),
        (has_symptom('Moon face | وجه قمري'), 0.2),
        (has_symptom('Buffalo hump | سنام الجمل'), 0.15),
        (has_symptom('Easy bruising | كدمات بسهولة'), 0.15),
        (has_symptom('Thin skin | جلد رقيق'), 0.15),
        (has_symptom('Muscle weakness | ضعف عضلي'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Radiation therapy | علاج اشعاعي',
        'Medications | ادوية',
        'Reduce steroid use | تقليل الكورتيزون'
    ]),
    notes('Excess cortisol hormone | زيادة في هرمون الكورتيزول')
).

% =====================================================
% 46. Addison Disease | مرض اديسون
% =====================================================
disease(
    d046,
    name('Addison Disease', 'مرض اديسون'),
    symptoms([
        'Fatigue | تعب',
        'Weight loss | نقص في الوزن',
        'Low blood pressure | ضغط دم منخفض',
        'Darkening of skin | اسمرار الجلد',
        'Salt craving | رغبة في الملح',
        'Dizziness | دوخة'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue | تعب'), 0.25),
        (has_symptom('Weight loss | نقص في الوزن'), 0.2),
        (has_symptom('Low blood pressure | ضغط دم منخفض'), 0.2),
        (has_symptom('Darkening of skin | اسمرار الجلد'), 0.15),
        (has_symptom('Salt craving | رغبة في الملح'), 0.1),
        (has_symptom('Dizziness | دوخة'), 0.1)
    ]),
    treatment([
        'Hormone replacement | تعويض هرمونات',
        'Lifelong medication | ادوية طول العمر',
        'Regular monitoring | متابعة منتظمة'
    ]),
    notes('Adrenal insufficiency | نقص في هرمونات الغدة الكظرية')
).

% =====================================================
% 47. Metabolic Syndrome | المتلازمة الايضية
% =====================================================
disease(
    d047,
    name('Metabolic Syndrome', 'المتلازمة الايضية'),
    symptoms([
        'Large waist circumference | كرش كبير',
        'High blood pressure | ضغط دم عالي',
        'High blood sugar | سكر عالي',
        'High triglycerides | دهون عالية',
        'Low HDL cholesterol | كوليسترول نافع منخفض'
    ]),
    diagnostic_rules([
        (has_symptom('Large waist circumference | كرش كبير'), 0.25),
        (has_symptom('High blood pressure | ضغط دم عالي'), 0.2),
        (has_symptom('High blood sugar | سكر عالي'), 0.2),
        (has_symptom('High triglycerides | دهون عالية'), 0.2),
        (has_symptom('Low HDL cholesterol | كوليسترول نافع منخفض'), 0.15)
    ]),
    treatment([
        'Weight loss | إنقاص الوزن',
        'Exercise | رياضة',
        'Healthy diet | اكل صحي',
        'Medications for conditions | ادوية للحالات'
    ]),
    notes('Cluster of conditions | مجموعة من الحالات مع بعض')
).

% =====================================================
% 48. Dyslipidemia | ارتفاع الدهون
% =====================================================
disease(
    d048,
    name('Dyslipidemia', 'ارتفاع الدهون في الدم'),
    symptoms([
        'Usually no symptoms | غالبا مفيش أعراض',
        'Xanthomas | تكتلات دهنية في الجلد',
        'Corneal arcus | حلقة بيضاء حول القرنية'
    ]),
    diagnostic_rules([
        (has_symptom('Usually no symptoms | غالبا مفيش أعراض'), 0.6),
        (has_symptom('Xanthomas | تكتلات دهنية في الجلد'), 0.3),
        (has_symptom('Corneal arcus | حلقة بيضاء حول القرنية'), 0.1)
    ]),
    treatment([
        'Statins | ستاتين',
        'Fibrates | فيبرات',
        'Diet changes | تغيير الاكل',
        'Exercise | رياضة'
    ]),
    notes('Abnormal blood lipid levels | نسبة دهون غير طبيعية في الدم')
).

% =====================================================
% 49. Acute Kidney Injury | فشل كلوي حاد
% =====================================================
disease(
    d049,
    name('Acute Kidney Injury', 'فشل كلوي حاد'),
    symptoms([
        'Decreased urine output | نقص في كمية البول',
        'Swelling in legs | تورم في الرجلين',
        'Fatigue | تعب',
        'Shortness of breath | ضيق تنفس',
        'Confusion | تشوش',
        'Nausea | غثيان'
    ]),
    diagnostic_rules([
        (has_symptom('Decreased urine output | نقص في كمية البول'), 0.3),
        (has_symptom('Swelling in legs | تورم في الرجلين'), 0.2),
        (has_symptom('Fatigue | تعب'), 0.15),
        (has_symptom('Shortness of breath | ضيق تنفس'), 0.15),
        (has_symptom('Confusion | تشوش'), 0.1),
        (has_symptom('Nausea | غثيان'), 0.1)
    ]),
    treatment([
        'Treat underlying cause | علاج السبب',
        'Dialysis if needed | غسيل كلوي لو محتاج',
        'Fluid management | تحكم في السوائل',
        'Medication adjustment | تعديل الادوية'
    ]),
    notes('Sudden kidney failure | فشل كلوي مفاجئ')
).

% =====================================================
% 50. Glomerulonephritis | التهاب كبيبات الكلى
% =====================================================
disease(
    d050,
    name('Glomerulonephritis', 'التهاب كبيبات الكلى'),
    symptoms([
        'Pink or cola-colored urine | بول وردي او بني',
        'Foamy urine | بول رغوي',
        'High blood pressure | ضغط دم عالي',
        'Swelling in face | تورم في الوجه',
        'Swelling in legs | تورم في الرجلين',
        'Fatigue | تعب'
    ]),
    diagnostic_rules([
        (has_symptom('Pink or cola-colored urine | بول وردي او بني'), 0.3),
        (has_symptom('Foamy urine | بول رغوي'), 0.2),
        (has_symptom('High blood pressure | ضغط دم عالي'), 0.15),
        (has_symptom('Swelling in face | تورم في الوجه'), 0.15),
        (has_symptom('Swelling in legs | تورم في الرجلين'), 0.1),
        (has_symptom('Fatigue | تعب'), 0.1)
    ]),
    treatment([
        'Blood pressure control | تحكم في ضغط الدم',
        'Immunosuppressants | مثبطات مناعة',
        'Diuretics | مدرات بول',
        'Diet changes | تغيير الاكل'
    ]),
    notes('Inflammation of kidney filters | التهاب في مرشحات الكلى')
).


% =====================================================
% 51. Nephrotic Syndrome | المتلازمة الكلوية
% =====================================================
disease(
    d051,
    name('Nephrotic Syndrome', 'المتلازمة الكلوية'),
    symptoms([
        'Severe swelling | تورم شديد',
        'Foamy urine | بول رغوي',
        'Weight gain | زيادة وزن',
        'Fatigue | تعب',
        'Loss of appetite | فقدان شهية'
    ]),
    diagnostic_rules([
        (has_symptom('Severe swelling | تورم شديد'), 0.4),
        (has_symptom('Foamy urine | بول رغوي'), 0.3),
        (has_symptom('Weight gain | زيادة وزن'), 0.15),
        (has_symptom('Fatigue | تعب'), 0.1),
        (has_symptom('Loss of appetite | فقدان شهية'), 0.05)
    ]),
    treatment([
        'Corticosteroids | كورتيزون',
        'Blood pressure medications | ادوية ضغط',
        'Diuretics | مدرات بول',
        'Low-salt diet | اكل بدون ملح'
    ]),
    notes('High protein in urine | بروتين عالي في البول')
).

% =====================================================
% 52. Pyelonephritis | التهاب حوض الكلى
% =====================================================
disease(
    d052,
    name('Pyelonephritis', 'التهاب حوض الكلى'),
    symptoms([
        'Fever | درجة حرارة',
        'Flank pain | وجع في الجنب',
        'Chills | رعشة',
        'Nausea | غثيان',
        'Painful urination | وجع عند التبول'
    ]),
    diagnostic_rules([
        (has_symptom('Fever | درجة حرارة'), 0.3),
        (has_symptom('Flank pain | وجع في الجنب'), 0.3),
        (has_symptom('Chills | رعشة'), 0.2),
        (has_symptom('Painful urination | وجع عند التبول'), 0.1),
        (has_symptom('Nausea | غثيان'), 0.1)
    ]),
    treatment([
        'Antibiotics | مضادات حيوية',
        'Pain relievers | مسكنات',
        'Increased fluids | سوائل كتير',
        'Hospitalization if severe | مستشفى لو حالة شديدة'
    ]),
    notes('Kidney infection | عدوى في الكلى')
).

% =====================================================
% 53. Polycystic Kidney Disease | تكيسات الكلى
% =====================================================
disease(
    d053,
    name('Polycystic Kidney Disease', 'تكيسات الكلى'),
    symptoms([
        'High blood pressure | ضغط دم عالي',
        'Back or side pain | وجع في الظهر او الجنب',
        'Headaches | صداع',
        'Blood in urine | دم في البول',
        'Kidney stones | حصوات كلوية'
    ]),
    diagnostic_rules([
        (has_symptom('High blood pressure | ضغط دم عالي'), 0.3),
        (has_symptom('Back or side pain | وجع في الظهر او الجنب'), 0.25),
        (has_symptom('Blood in urine | دم في البول'), 0.2),
        (has_symptom('Headaches | صداع'), 0.15),
        (has_symptom('Kidney stones | حصوات كلوية'), 0.1)
    ]),
    treatment([
        'Blood pressure control | تحكم في ضغط الدم',
        'Pain management | مسكنات وجع',
        'Treatment of complications | علاج المضاعفات',
        'Dialysis or transplant | غسيل او زراعة'
    ]),
    notes('Multiple cysts in kidneys | تكيسات متعددة في الكلى')
).

% =====================================================
% 54. Renal Artery Stenosis | ضيق الشريان الكلوي
% =====================================================
disease(
    d054,
    name('Renal Artery Stenosis', 'ضيق الشريان الكلوي'),
    symptoms([
        'High blood pressure | ضغط دم عالي',
        'Decreased kidney function | نقص وظيفة الكلى',
        'Fluid retention | احتباس سوائل',
        'No specific symptoms | مفيش أعراض محددة'
    ]),
    diagnostic_rules([
        (has_symptom('High blood pressure | ضغط دم عالي'), 0.5),
        (has_symptom('Decreased kidney function | نقص وظيفة الكلى'), 0.3),
        (has_symptom('Fluid retention | احتباس سوائل'), 0.15),
        (has_symptom('No specific symptoms | مفيش أعراض محددة'), 0.05)
    ]),
    treatment([
        'Blood pressure medications | ادوية ضغط',
        'Angioplasty | قسطرة',
        'Stent placement | دعامة',
        'Surgery | عملية'
    ]),
    notes('Narrowing of kidney arteries | ضيق في شرايين الكلى')
).

% =====================================================
% 55. Alcoholic Liver Disease | مرض كبد كحولي
% =====================================================
disease(
    d055,
    name('Alcoholic Liver Disease', 'مرض كبد كحولي'),
    symptoms([
        'Abdominal pain | وجع في البطن',
        'Nausea | غثيان',
        'Fatigue | تعب',
        'Jaundice | صفرا',
        'Swelling | تورم',
        'Weight loss | نقص وزن'
    ]),
    diagnostic_rules([
        (has_symptom('Jaundice | صفرا'), 0.25),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.2),
        (has_symptom('Swelling | تورم'), 0.2),
        (has_symptom('Fatigue | تعب'), 0.15),
        (has_symptom('Nausea | غثيان'), 0.1),
        (has_symptom('Weight loss | نقص وزن'), 0.1)
    ]),
    treatment([
        'Stop alcohol | وقف الشرب',
        'Nutritional support | دعم غذائي',
        'Medications | ادوية',
        'Liver transplant | زراعة كبد'
    ]),
    notes('Caused by excessive alcohol | بسبب الإفراط في الشرب')
).

% =====================================================
% 56. Primary Biliary Cholangitis | تليف القنوات المرارية
% =====================================================
disease(
    d056,
    name('Primary Biliary Cholangitis', 'تليف القنوات المرارية'),
    symptoms([
        'Fatigue | تعب',
        'Itching | حكة',
        'Jaundice | صفرا',
        'Dry eyes and mouth | عيون وفم جاف',
        'Abdominal pain | وجع في البطن'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue | تعب'), 0.3),
        (has_symptom('Itching | حكة'), 0.25),
        (has_symptom('Jaundice | صفرا'), 0.2),
        (has_symptom('Dry eyes and mouth | عيون وفم جاف'), 0.15),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.1)
    ]),
    treatment([
        'Ursodeoxycholic acid | يورسوديوكسيكوليك اسيد',
        'Itch relief | علاج الحكة',
        'Vitamin supplements | فيتامينات',
        'Liver transplant | زراعة كبد'
    ]),
    notes('Autoimmune liver disease | مرض كبد مناعي ذاتي')
).

% =====================================================
% 57. Primary Sclerosing Cholangitis | تصلب القنوات المرارية
% =====================================================
disease(
    d057,
    name('Primary Sclerosing Cholangitis', 'تصلب القنوات المرارية'),
    symptoms([
        'Fatigue | تعب',
        'Itching | حكة',
        'Jaundice | صفرا',
        'Abdominal pain | وجع في البطن',
        'Fever | درجة حرارة'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue | تعب'), 0.3),
        (has_symptom('Itching | حكة'), 0.25),
        (has_symptom('Jaundice | صفرا'), 0.2),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.15),
        (has_symptom('Fever | درجة حرارة'), 0.1)
    ]),
    treatment([
        'Medications to relieve symptoms | ادوية للأعراض',
        'Antibiotics for infections | مضادات حيوية للعدوى',
        'Vitamin supplements | فيتامينات',
        'Liver transplant | زراعة كبد'
    ]),
    notes('Chronic liver disease | مرض كبد مزمن')
).

% =====================================================
% 58. Cholangitis | التهاب القنوات المرارية
% =====================================================
disease(
    d058,
    name('Cholangitis', 'التهاب القنوات المرارية'),
    symptoms([
        'Abdominal pain | وجع في البطن',
        'Fever | درجة حرارة',
        'Jaundice | صفرا',
        'Chills | رعشة',
        'Low blood pressure | ضغط دم منخفض'
    ]),
    diagnostic_rules([
        (has_symptom('Fever | درجة حرارة'), 0.3),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.25),
        (has_symptom('Jaundice | صفرا'), 0.2),
        (has_symptom('Chills | رعشة'), 0.15),
        (has_symptom('Low blood pressure | ضغط دم منخفض'), 0.1)
    ]),
    treatment([
        'Antibiotics | مضادات حيوية',
        'Biliary drainage | تصريف المرارة',
        'Fluid replacement | تعويض سوائل',
        'Pain control | مسكنات وجع'
    ]),
    notes('Infection of bile ducts | عدوى في القنوات المرارية')
).

% =====================================================
% 59. Diverticulosis | رتج القولون
% =====================================================
disease(
    d059,
    name('Diverticulosis', 'رتج القولون'),
    symptoms([
        'Usually no symptoms | غالبا مفيش أعراض',
        'Mild cramping | تقلصات خفيفة',
        'Bloating | انتفاخ',
        'Constipation | امساك'
    ]),
    diagnostic_rules([
        (has_symptom('Usually no symptoms | غالبا مفيش أعراض'), 0.6),
        (has_symptom('Mild cramping | تقلصات خفيفة'), 0.2),
        (has_symptom('Bloating | انتفاخ'), 0.1),
        (has_symptom('Constipation | امساك'), 0.1)
    ]),
    treatment([
        'High-fiber diet | اكل عالي الألياف',
        'Fiber supplements | مكملات ألياف',
        'Exercise | رياضة',
        'Plenty of fluids | سوائل كتير'
    ]),
    notes('Small pouches in colon | جيوب صغيرة في القولون')
).

% =====================================================
% 60. Inflammatory Bowel Disease | مرض التهاب الأمعاء
% =====================================================
disease(
    d060,
    name('Inflammatory Bowel Disease', 'مرض التهاب الأمعاء'),
    symptoms([
        'Diarrhea | اسهال',
        'Abdominal pain | وجع في البطن',
        'Fatigue | تعب',
        'Weight loss | نقص وزن',
        'Blood in stool | دم في البراز',
        'Fever | درجة حرارة'
    ]),
    diagnostic_rules([
        (has_symptom('Diarrhea | اسهال'), 0.25),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.2),
        (has_symptom('Blood in stool | دم في البراز'), 0.2),
        (has_symptom('Fatigue | تعب'), 0.15),
        (has_symptom('Weight loss | نقص وزن'), 0.1),
        (has_symptom('Fever | درجة حرارة'), 0.1)
    ]),
    treatment([
        'Anti-inflammatory drugs | مضادات التهاب',
        'Immunosuppressants | مثبطات مناعة',
        'Biologics | بيولوجيك',
        'Surgery | عملية'
    ]),
    notes('Includes Crohn and Ulcerative Colitis | بيشمل كرون والتهاب القولون التقرحي')
).

% =====================================================
% 61. Dyspepsia | عسر الهضم
% =====================================================
disease(
    d061,
    name('Dyspepsia', 'عسر هضم'),
    symptoms([
        'Upper abdominal pain | وجع في اعلى البطن',
        'Bloating | انتفاخ',
        'Belching | تجشؤ',
        'Nausea | غثيان',
        'Feeling full quickly | احساس بالشبع بسرعة'
    ]),
    diagnostic_rules([
        (has_symptom('Upper abdominal pain | وجع في اعلى البطن'), 0.3),
        (has_symptom('Bloating | انتفاخ'), 0.25),
        (has_symptom('Belching | تجشؤ'), 0.2),
        (has_symptom('Nausea | غثيان'), 0.15),
        (has_symptom('Feeling full quickly | احساس بالشبع بسرعة'), 0.1)
    ]),
    treatment([
        'Antacids | مضادات حموضة',
        'Diet changes | تغيير الاكل',
        'Stress reduction | تقليل التوتر',
        'Medications | ادوية'
    ]),
    notes('Indigestion | سوء هضم')
).

% =====================================================
% 62. Gastric Cancer | سرطان المعدة
% =====================================================
disease(
    d062,
    name('Gastric Cancer', 'سرطان المعدة'),
    symptoms([
        'Poor appetite | ضعف شهية',
        'Weight loss | نقص وزن',
        'Abdominal pain | وجع في البطن',
        'Vague discomfort in abdomen | انزعاج مبهم في البطن',
        'Nausea | غثيان',
        'Difficulty swallowing | صعوبة بلع'
    ]),
    diagnostic_rules([
        (has_symptom('Weight loss | نقص وزن'), 0.25),
        (has_symptom('Poor appetite | ضعف شهية'), 0.2),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.2),
        (has_symptom('Vague discomfort in abdomen | انزعاج مبهم في البطن'), 0.15),
        (has_symptom('Difficulty swallowing | صعوبة بلع'), 0.1),
        (has_symptom('Nausea | غثيان'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Chemotherapy | كيماوي',
        'Radiation therapy | علاج اشعاعي',
        'Targeted therapy | علاج موجه'
    ]),
    notes('Stomach cancer | سرطان في المعدة')
).

% =====================================================
% 63. Colorectal Cancer | سرطان القولون
% =====================================================
disease(
    d063,
    name('Colorectal Cancer', 'سرطان القولون'),
    symptoms([
        'Change in bowel habits | تغيير في عادة التبرز',
        'Blood in stool | دم في البراز',
        'Abdominal discomfort | انزعاج في البطن',
        'Weakness | ضعف',
        'Weight loss | نقص وزن'
    ]),
    diagnostic_rules([
        (has_symptom('Change in bowel habits | تغيير في عادة التبرز'), 0.3),
        (has_symptom('Blood in stool | دم في البراز'), 0.25),
        (has_symptom('Abdominal discomfort | انزعاج في البطن'), 0.2),
        (has_symptom('Weight loss | نقص وزن'), 0.15),
        (has_symptom('Weakness | ضعف'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Chemotherapy | كيماوي',
        'Radiation therapy | علاج اشعاعي',
        'Targeted therapy | علاج موجه'
    ]),
    notes('Colon or rectal cancer | سرطان في القولون او المستقيم')
).

% =====================================================
% 64. Esophageal Cancer | سرطان المرئ
% =====================================================
disease(
    d064,
    name('Esophageal Cancer', 'سرطان المري'),
    symptoms([
        'Difficulty swallowing | صعوبة بلع',
        'Weight loss | نقص وزن',
        'Chest pain | وجع في الصدر',
        'Worsening indigestion | عسر هضم متزايد',
        'Cough | كحة',
        'Hoarseness | بحة صوت'
    ]),
    diagnostic_rules([
        (has_symptom('Difficulty swallowing | صعوبة بلع'), 0.35),
        (has_symptom('Weight loss | نقص وزن'), 0.25),
        (has_symptom('Chest pain | وجع في الصدر'), 0.15),
        (has_symptom('Worsening indigestion | عسر هضم متزايد'), 0.1),
        (has_symptom('Cough | كحة'), 0.1),
        (has_symptom('Hoarseness | بحة صوت'), 0.05)
    ]),
    treatment([
        'Surgery | عملية',
        'Chemotherapy | كيماوي',
        'Radiation therapy | علاج اشعاعي',
        'Targeted therapy | علاج موجه'
    ]),
    notes('Cancer of esophagus | سرطان في المري')
).

% =====================================================
% 65. Pancreatic Cancer | سرطان البنكرياس
% =====================================================
disease(
    d065,
    name('Pancreatic Cancer', 'سرطان البنكرياس'),
    symptoms([
        'Abdominal pain | وجع في البطن',
        'Jaundice | صفرا',
        'Weight loss | نقص وزن',
        'Loss of appetite | فقدان شهية',
        'Nausea | غثيان',
        'Diabetes onset | ظهور سكر'
    ]),
    diagnostic_rules([
        (has_symptom('Jaundice | صفرا'), 0.3),
        (has_symptom('Weight loss | نقص وزن'), 0.25),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.2),
        (has_symptom('Loss of appetite | فقدان شهية'), 0.1),
        (has_symptom('Diabetes onset | ظهور سكر'), 0.1),
        (has_symptom('Nausea | غثيان'), 0.05)
    ]),
    treatment([
        'Surgery | عملية',
        'Chemotherapy | كيماوي',
        'Radiation therapy | علاج اشعاعي',
        'Pain management | مسكنات وجع'
    ]),
    notes('Aggressive cancer | سرطان شرس')
).

% =====================================================
% 66. Liver Cancer | سرطان الكبد
% =====================================================
disease(
    d066,
    name('Liver Cancer', 'سرطان الكبد'),
    symptoms([
        'Weight loss | نقص وزن',
        'Loss of appetite | فقدان شهية',
        'Upper abdominal pain | وجع في اعلى البطن',
        'Nausea | غثيان',
        'Swelling | تورم',
        'Jaundice | صفرا'
    ]),
    diagnostic_rules([
        (has_symptom('Weight loss | نقص وزن'), 0.25),
        (has_symptom('Upper abdominal pain | وجع في اعلى البطن'), 0.2),
        (has_symptom('Loss of appetite | فقدان شهية'), 0.2),
        (has_symptom('Jaundice | صفرا'), 0.15),
        (has_symptom('Swelling | تورم'), 0.1),
        (has_symptom('Nausea | غثيان'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Liver transplant | زراعة كبد',
        'Ablation therapy | علاج بالتردد',
        'Chemotherapy | كيماوي'
    ]),
    notes('Hepatocellular carcinoma | سرطان الخلايا الكبدية')
).

% =====================================================
% 67. Anal Fistula | ناسور شرجي
% =====================================================
disease(
    d067,
    name('Anal Fistula', 'ناسور شرجي'),
    symptoms([
        'Pain | وجع',
        'Swelling around anus | تورم حول الشرج',
        'Redness | احمرار',
        'Fever | درجة حرارة',
        'Pus drainage | صديد'
    ]),
    diagnostic_rules([
        (has_symptom('Pain | وجع'), 0.3),
        (has_symptom('Pus drainage | صديد'), 0.25),
        (has_symptom('Swelling around anus | تورم حول الشرج'), 0.2),
        (has_symptom('Redness | احمرار'), 0.15),
        (has_symptom('Fever | درجة حرارة'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Antibiotics | مضادات حيوية',
        'Pain management | مسكنات وجع',
        'Warm baths | حمامات دافئة'
    ]),
    notes('Abnormal connection | وصلة غير طبيعية')
).

% =====================================================
% 68. Perianal Abscess | خراج شرجي
% =====================================================
disease(
    d068,
    name('Perianal Abscess', 'خراج شرجي'),
    symptoms([
        'Pain | وجع',
        'Swelling | تورم',
        'Redness | احمرار',
        'Fever | درجة حرارة',
        'Pus drainage | صديد'
    ]),
    diagnostic_rules([
        (has_symptom('Pain | وجع'), 0.35),
        (has_symptom('Swelling | تورم'), 0.25),
        (has_symptom('Redness | احمرار'), 0.2),
        (has_symptom('Fever | درجة حرارة'), 0.1),
        (has_symptom('Pus drainage | صديد'), 0.1)
    ]),
    treatment([
        'Incision and drainage | فتح وتنظيف',
        'Antibiotics | مضادات حيوية',
        'Pain relief | مسكنات',
        'Warm baths | حمامات دافئة'
    ]),
    notes('Collection of pus | تجمع صديد')
).

% =====================================================
% 69. Intestinal Ischemia | نقص تروية الأمعاء
% =====================================================
disease(
    d069,
    name('Intestinal Ischemia', 'نقص تروية الأمعاء'),
    symptoms([
        'Severe abdominal pain | وجع شديد في البطن',
        'Urgent bowel movement | طراش مفاجئ',
        'Blood in stool | دم في البراز',
        'Fever | درجة حرارة',
        'Nausea | غثيان'
    ]),
    diagnostic_rules([
        (has_symptom('Severe abdominal pain | وجع شديد في البطن'), 0.4),
        (has_symptom('Blood in stool | دم في البراز'), 0.25),
        (has_symptom('Urgent bowel movement | طراش مفاجئ'), 0.15),
        (has_symptom('Fever | درجة حرارة'), 0.1),
        (has_symptom('Nausea | غثيان'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Antibiotics | مضادات حيوية',
        'Blood thinners | مميعات دم',
        'IV fluids | محاليل وريدية'
    ]),
    notes('Reduced blood flow to intestines | نقص الدم الواصل للأمعاء')
).

% =====================================================
% 70. Mesenteric Ischemia | نقص تروية المساريقا
% =====================================================
disease(
    d070,
    name('Mesenteric Ischemia', 'نقص تروية المساريقا'),
    symptoms([
        'Severe abdominal pain | وجع شديد في البطن',
        'Bloating | انتفاخ',
        'Bloody diarrhea | اسهال دموي',
        'Fever | درجة حرارة',
        'Rapid heart rate | نبض سريع'
    ]),
    diagnostic_rules([
        (has_symptom('Severe abdominal pain | وجع شديد في البطن'), 0.4),
        (has_symptom('Bloody diarrhea | اسهال دموي'), 0.25),
        (has_symptom('Bloating | انتفاخ'), 0.15),
        (has_symptom('Rapid heart rate | نبض سريع'), 0.1),
        (has_symptom('Fever | درجة حرارة'), 0.1)
    ]),
    treatment([
        'Emergency surgery | عملية طارئة',
        'Blood thinners | مميعات دم',
        'Antibiotics | مضادات حيوية',
        'Vascular procedures | قسطرة للأوعية'
    ]),
    notes('Medical emergency | حالة طارئة')
).

% =====================================================
% 71. C. difficile Infection | عدوى المطثية العسيرة
% =====================================================
disease(
    d071,
    name('C. difficile Infection', 'عدوى المطثية العسيرة'),
    symptoms([
        'Watery diarrhea | اسهال مائي',
        'Fever | درجة حرارة',
        'Loss of appetite | فقدان شهية',
        'Nausea | غثيان',
        'Abdominal pain | وجع في البطن'
    ]),
    diagnostic_rules([
        (has_symptom('Watery diarrhea | اسهال مائي'), 0.4),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.2),
        (has_symptom('Fever | درجة حرارة'), 0.2),
        (has_symptom('Loss of appetite | فقدان شهية'), 0.1),
        (has_symptom('Nausea | غثيان'), 0.1)
    ]),
    treatment([
        'Antibiotics | مضادات حيوية',
        'Probiotics | بروبيوتيك',
        'Hydration | ترطيب',
        'Isolation | عزل'
    ]),
    notes('Antibiotic-associated diarrhea | اسهال مرتبط بالمضادات الحيوية')
).

% =====================================================
% 72. Ascariasis | داء الاسكاريس
% =====================================================
disease(
    d072,
    name('Ascariasis', 'داء الاسكاريس'),
    symptoms([
        'Abdominal pain | وجع في البطن',
        'Nausea | غثيان',
        'Diarrhea | اسهال',
        'Weight loss | نقص وزن',
        'Worms in stool | ديدان في البراز'
    ]),
    diagnostic_rules([
        (has_symptom('Abdominal pain | وجع في البطن'), 0.3),
        (has_symptom('Worms in stool | ديدان في البراز'), 0.25),
        (has_symptom('Nausea | غثيان'), 0.2),
        (has_symptom('Diarrhea | اسهال'), 0.15),
        (has_symptom('Weight loss | نقص وزن'), 0.1)
    ]),
    treatment([
        'Anti-parasitic drugs | ادوية طاردات الديدان',
        'Improved sanitation | تحسين النظافة',
        'Hygiene education | توعية بالنظافة'
    ]),
    notes('Roundworm infection | عدوى الدودة المستديرة')
).

% =====================================================
% 73. Giardiasis | داء الجيارديا
% =====================================================
disease(
    d073,
    name('Giardiasis', 'داء الجيارديا'),
    symptoms([
        'Diarrhea | اسهال',
        'Gas | غازات',
        'Abdominal cramps | تقلصات في البطن',
        'Nausea | غثيان',
        'Dehydration | جفاف'
    ]),
    diagnostic_rules([
        (has_symptom('Diarrhea | اسهال'), 0.35),
        (has_symptom('Abdominal cramps | تقلصات في البطن'), 0.25),
        (has_symptom('Gas | غازات'), 0.2),
        (has_symptom('Nausea | غثيان'), 0.1),
        (has_symptom('Dehydration | جفاف'), 0.1)
    ]),
    treatment([
        'Anti-parasitic drugs | ادوية طاردات الطفيليات',
        'Fluid replacement | تعويض سوائل',
        'Rest | راحة'
    ]),
    notes('Parasitic infection | عدوى طفيلية')
).

% =====================================================
% 74. Amebiasis | داء الاميبات
% =====================================================
disease(
    d074,
    name('Amebiasis', 'داء الاميبات'),
    symptoms([
        'Abdominal cramps | تقلصات في البطن',
        'Diarrhea | اسهال',
        'Fatigue | تعب',
        'Gas | غازات',
        'Weight loss | نقص وزن'
    ]),
    diagnostic_rules([
        (has_symptom('Abdominal cramps | تقلصات في البطن'), 0.3),
        (has_symptom('Diarrhea | اسهال'), 0.3),
        (has_symptom('Fatigue | تعب'), 0.2),
        (has_symptom('Weight loss | نقص وزن'), 0.1),
        (has_symptom('Gas | غازات'), 0.1)
    ]),
    treatment([
        'Anti-parasitic drugs | ادوية طاردات الطفيليات',
        'Hydration | ترطيب',
        'Rest | راحة'
    ]),
    notes('Amoebic dysentery | زحار اميبي')
).

% =====================================================
% 75. Tropical Sprue | الاسهال الاستوائي
% =====================================================
disease(
    d075,
    name('Tropical Sprue', 'الاسهال الاستوائي'),
    symptoms([
        'Diarrhea | اسهال',
        'Fatigue | تعب',
        'Weight loss | نقص وزن',
        'Abdominal cramps | تقلصات في البطن',
        'Nutrient deficiencies | نقص فيتامينات'
    ]),
    diagnostic_rules([
        (has_symptom('Diarrhea | اسهال'), 0.3),
        (has_symptom('Fatigue | تعب'), 0.25),
        (has_symptom('Weight loss | نقص وزن'), 0.2),
        (has_symptom('Abdominal cramps | تقلصات في البطن'), 0.15),
        (has_symptom('Nutrient deficiencies | نقص فيتامينات'), 0.1)
    ]),
    treatment([
        'Antibiotics | مضادات حيوية',
        'Nutritional support | دعم غذائي',
        'Folic acid | فوليك اسيد',
        'Vitamin B12 | فيتامين ب12'
    ]),
    notes('Common in tropics | منتشر في المناطق الاستوائية')
).

% =====================================================
% 76. Whipple Disease | داء ويبل
% =====================================================
disease(
    d076,
    name('Whipple Disease', 'داء ويبل'),
    symptoms([
        'Diarrhea | اسهال',
        'Abdominal pain | وجع في البطن',
        'Weight loss | نقص وزن',
        'Joint pain | وجع في المفاصل',
        'Fatigue | تعب'
    ]),
    diagnostic_rules([
        (has_symptom('Diarrhea | اسهال'), 0.25),
        (has_symptom('Weight loss | نقص وزن'), 0.2),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.2),
        (has_symptom('Joint pain | وجع في المفاصل'), 0.2),
        (has_symptom('Fatigue | تعب'), 0.15)
    ]),
    treatment([
        'Long-term antibiotics | مضادات حيوية طويلة المدى',
        'Nutritional support | دعم غذائي',
        'Symptom management | علاج الأعراض'
    ]),
    notes('Rare bacterial infection | عدوى بكتيرية نادرة')
).

% =====================================================
% 77. Short Bowel Syndrome | قصر الامعاء
% =====================================================
disease(
    d077,
    name('Short Bowel Syndrome', 'قصر الامعاء'),
    symptoms([
        'Diarrhea | اسهال',
        'Fatigue | تعب',
        'Weight loss | نقص وزن',
        'Malnutrition | سوء تغذية',
        'Swelling | تورم'
    ]),
    diagnostic_rules([
        (has_symptom('Diarrhea | اسهال'), 0.3),
        (has_symptom('Weight loss | نقص وزن'), 0.25),
        (has_symptom('Fatigue | تعب'), 0.2),
        (has_symptom('Malnutrition | سوء تغذية'), 0.15),
        (has_symptom('Swelling | تورم'), 0.1)
    ]),
    treatment([
        'Nutritional support | دعم غذائي',
        'Medications to slow motility | ادوية تبطيء الحركة',
        'Surgery | عملية',
        'IV nutrition | تغذية وريدية'
    ]),
    notes('After intestinal resection | بعد استئصال جزء من الأمعاء')
).

% =====================================================
% 78. Carcinoid Syndrome | المتلازمة السرطانية
% =====================================================
disease(
    d078,
    name('Carcinoid Syndrome', 'المتلازمة السرطانية'),
    symptoms([
        'Flushing | احمرار الوجه',
        'Diarrhea | اسهال',
        'Wheezing | صفير',
        'Abdominal pain | وجع في البطن',
        'Heart palpitations | خفقان قلب'
    ]),
    diagnostic_rules([
        (has_symptom('Flushing | احمرار الوجه'), 0.3),
        (has_symptom('Diarrhea | اسهال'), 0.25),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.2),
        (has_symptom('Wheezing | صفير'), 0.15),
        (has_symptom('Heart palpitations | خفقان قلب'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Medications | ادوية',
        'Symptom control | تحكم في الأعراض',
        'Diet changes | تغيير الاكل'
    ]),
    notes('From neuroendocrine tumors | من أورام الغدد الصماء العصبية')
).

% =====================================================
% 79. Zollinger-Ellison Syndrome | متلازمة زولنجر إليسون
% =====================================================
disease(
    d079,
    name('Zollinger-Ellison Syndrome', 'متلازمة زولنجر إليسون'),
    symptoms([
        'Abdominal pain | وجع في البطن',
        'Diarrhea | اسهال',
        'Heartburn | حرقة',
        'Nausea | غثيان',
        'Weight loss | نقص وزن'
    ]),
    diagnostic_rules([
        (has_symptom('Abdominal pain | وجع في البطن'), 0.3),
        (has_symptom('Diarrhea | اسهال'), 0.25),
        (has_symptom('Heartburn | حرقة'), 0.2),
        (has_symptom('Nausea | غثيان'), 0.15),
        (has_symptom('Weight loss | نقص وزن'), 0.1)
    ]),
    treatment([
        'Proton pump inhibitors | مثبطات مضخة البروتون',
        'Surgery | عملية',
        'Tumor treatment | علاج الورم'
    ]),
    notes('Gastrin-producing tumors | أورام تنتج جاسترين')
).

% =====================================================
% 80. Esophageal Varices | دوالي المري
% =====================================================
disease(
    d080,
    name('Esophageal Varices', 'دوالي المري'),
    symptoms([
        'Vomiting blood | تقيؤ دم',
        'Black stools | براز اسود',
        'Lightheadedness | دوخة',
        'Loss of consciousness | فقدان وعي',
        'Usually no symptoms | غالبا مفيش أعراض'
    ]),
    diagnostic_rules([
        (has_symptom('Vomiting blood | تقيؤ دم'), 0.4),
        (has_symptom('Black stools | براز اسود'), 0.3),
        (has_symptom('Usually no symptoms | غالبا مفيش أعراض'), 0.15),
        (has_symptom('Lightheadedness | دوخة'), 0.1),
        (has_symptom('Loss of consciousness | فقدان وعي'), 0.05)
    ]),
    treatment([
        'Band ligation | ربط بالرباط',
        'Medications | ادوية',
        'Blood transfusion | نقل دم',
        'Liver disease management | علاج مرض الكبد'
    ]),
    notes('Dilated veins in esophagus | أوردة متوسعة في المري')
).

% =====================================================
% 81. Esophageal Stricture | تضيق المري
% =====================================================
disease(
    d081,
    name('Esophageal Stricture', 'تضيق المري'),
    symptoms([
        'Difficulty swallowing | صعوبة بلع',
        'Pain with swallowing | وجع عند البلع',
        'Weight loss | نقص وزن',
        'Regurgitation | ارتجاع',
        'Drooling | سيلان لعاب'
    ]),
    diagnostic_rules([
        (has_symptom('Difficulty swallowing | صعوبة بلع'), 0.4),
        (has_symptom('Pain with swallowing | وجع عند البلع'), 0.25),
        (has_symptom('Weight loss | نقص وزن'), 0.15),
        (has_symptom('Regurgitation | ارتجاع'), 0.1),
        (has_symptom('Drooling | سيلان لعاب'), 0.1)
    ]),
    treatment([
        'Dilation | توسيع',
        'Medications | ادوية',
        'Surgery | عملية',
        'Diet changes | تغيير الاكل'
    ]),
    notes('Narrowing of esophagus | ضيق في المري')
).

% =====================================================
% 82. Achalasia | تعذر الارتخاء المريئي
% =====================================================
disease(
    d082,
    name('Achalasia', 'تعذر الارتخاء المريئي'),
    symptoms([
        'Difficulty swallowing | صعوبة بلع',
        'Regurgitation | ارتجاع',
        'Chest pain | وجع في الصدر',
        'Weight loss | نقص وزن',
        'Cough | كحة'
    ]),
    diagnostic_rules([
        (has_symptom('Difficulty swallowing | صعوبة بلع'), 0.35),
        (has_symptom('Regurgitation | ارتجاع'), 0.25),
        (has_symptom('Chest pain | وجع في الصدر'), 0.2),
        (has_symptom('Weight loss | نقص وزن'), 0.1),
        (has_symptom('Cough | كحة'), 0.1)
    ]),
    treatment([
        'Pneumatic dilation | توسيع بالبالون',
        'Surgery | عملية',
        'Medications | ادوية',
        'Botulinum toxin | بوتوكس'
    ]),
    notes('Esophageal motility disorder | اضطراب حركة المري')
).

% =====================================================
% 83. Hiatal Hernia | فتق الحجاب الحاجز
% =====================================================
disease(
    d083,
    name('Hiatal Hernia', 'فتق الحجاب الحاجز'),
    symptoms([
        'Heartburn | حرقة',
        'Chest pain | وجع في الصدر',
        'Difficulty swallowing | صعوبة بلع',
        'Belching | تجشؤ',
        'Nausea | غثيان'
    ]),
    diagnostic_rules([
        (has_symptom('Heartburn | حرقة'), 0.35),
        (has_symptom('Chest pain | وجع في الصدر'), 0.25),
        (has_symptom('Difficulty swallowing | صعوبة بلع'), 0.2),
        (has_symptom('Belching | تجشؤ'), 0.1),
        (has_symptom('Nausea | غثيان'), 0.1)
    ]),
    treatment([
        'Medications | ادوية',
        'Lifestyle changes | تغيير طريقة الحياة',
        'Surgery | عملية',
        'Diet modification | تعديل الاكل'
    ]),
    notes('Stomach protrusion into chest | بروز المعدة إلى الصدر')
).

% =====================================================
% 84. Mallory-Weiss Tear | تمزق مالوري فايس
% =====================================================
disease(
    d084,
    name('Mallory-Weiss Tear', 'تمزق مالوري فايس'),
    symptoms([
        'Vomiting blood | تقيؤ دم',
        'Black stools | براز اسود',
        'Abdominal pain | وجع في البطن',
        'Lightheadedness | دوخة',
        'Weakness | ضعف'
    ]),
    diagnostic_rules([
        (has_symptom('Vomiting blood | تقيؤ دم'), 0.5),
        (has_symptom('Black stools | براز اسود'), 0.25),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.1),
        (has_symptom('Lightheadedness | دوخة'), 0.1),
        (has_symptom('Weakness | ضعف'), 0.05)
    ]),
    treatment([
        'Endoscopic therapy | علاج بالمنظار',
        'Medications | ادوية',
        'Blood transfusion | نقل دم',
        'Rest | راحة'
    ]),
    notes('Tear in esophagus | تمزق في المري')
).

% =====================================================
% 85. Peptic Ulcer Disease | قرحة هضمية
% =====================================================
disease(
    d085,
    name('Peptic Ulcer Disease', 'قرحة هضمية'),
    symptoms([
        'Burning stomach pain | وجع حارق في المعدة',
        'Feeling of fullness | احساس بالامتلاء',
        'Bloating | انتفاخ',
        'Belching | تجشؤ',
        'Heartburn | حرقة'
    ]),
    diagnostic_rules([
        (has_symptom('Burning stomach pain | وجع حارق في المعدة'), 0.4),
        (has_symptom('Heartburn | حرقة'), 0.2),
        (has_symptom('Bloating | انتفاخ'), 0.15),
        (has_symptom('Feeling of fullness | احساس بالامتلاء'), 0.15),
        (has_symptom('Belching | تجشؤ'), 0.1)
    ]),
    treatment([
        'Antibiotics for H. pylori | مضادات حيوية للجرثومة',
        'Acid-reducing medications | ادوية تقليل الحمض',
        'Lifestyle changes | تغيير طريقة الحياة',
        'Avoid NSAIDs | تجنب المسكنات'
    ]),
    notes('Sore in stomach lining | قرحة في بطانة المعدة')
).

% =====================================================
% 86. Gastric Volvulus | انفتال المعدة
% =====================================================
disease(
    d086,
    name('Gastric Volvulus', 'انفتال المعدة'),
    symptoms([
        'Severe abdominal pain | وجع شديد في البطن',
        'Vomiting | تقيؤ',
        'Difficulty swallowing | صعوبة بلع',
        'Abdominal distension | انتفاخ البطن',
        'Chest pain | وجع في الصدر'
    ]),
    diagnostic_rules([
        (has_symptom('Severe abdominal pain | وجع شديد في البطن'), 0.35),
        (has_symptom('Vomiting | تقيؤ'), 0.25),
        (has_symptom('Abdominal distension | انتفاخ البطن'), 0.2),
        (has_symptom('Difficulty swallowing | صعوبة بلع'), 0.1),
        (has_symptom('Chest pain | وجع في الصدر'), 0.1)
    ]),
    treatment([
        'Emergency surgery | عملية طارئة',
        'NG tube decompression | أنبوبة انف معدة',
        'IV fluids | محاليل وريدية',
        'Pain control | مسكنات وجع'
    ]),
    notes('Stomach torsion | التفاف المعدة')
).

% =====================================================
% 87. Intussusception | انغلاف الأمعاء
% =====================================================
disease(
    d087,
    name('Intussusception', 'انغلاف الأمعاء'),
    symptoms([
        'Severe abdominal pain | وجع شديد في البطن',
        'Vomiting | تقيؤ',
        'Currant jelly stools | براز يشبه مربى الكشمش',
        'Lethargy | خمول',
        'Fever | درجة حرارة'
    ]),
    diagnostic_rules([
        (has_symptom('Severe abdominal pain | وجع شديد في البطن'), 0.35),
        (has_symptom('Vomiting | تقيؤ'), 0.25),
        (has_symptom('Currant jelly stools | براز يشبه مربى الكشمش'), 0.2),
        (has_symptom('Lethargy | خمول'), 0.1),
        (has_symptom('Fever | درجة حرارة'), 0.1)
    ]),
    treatment([
        'Air enema reduction | حقنة هوائية',
        'Surgery | عملية',
        'IV fluids | محاليل وريدية',
        'Antibiotics | مضادات حيوية'
    ]),
    notes('Telescoping of intestines | تداخل الأمعاء')
).

% =====================================================
% 88. Diabetes Insipidus | البول السكري الكاذب
% =====================================================
disease(
    d088,
    name('Diabetes Insipidus', 'البول السكري الكاذب'),
    symptoms([
        'Extreme thirst | عطش شديد',
        'Large amounts of urine | بول بكميات كبيرة',
        'Dehydration | جفاف',
        'Weakness | ضعف',
        'Fatigue | تعب'
    ]),
    diagnostic_rules([
        (has_symptom('Large amounts of urine | بول بكميات كبيرة'), 0.4),
        (has_symptom('Extreme thirst | عطش شديد'), 0.3),
        (has_symptom('Dehydration | جفاف'), 0.15),
        (has_symptom('Fatigue | تعب'), 0.1),
        (has_symptom('Weakness | ضعف'), 0.05)
    ]),
    treatment([
        'Hormone replacement | تعويض هرمون',
        'Medications | ادوية',
        'Fluid management | تحكم في السوائل',
        'Diet changes | تغيير الاكل'
    ]),
    notes('Water metabolism problem | مشكلة في استقلاب الماء')
).

% =====================================================
% 89. SIADH | متلازمة الهرمون المضاد لإدرار البول
% =====================================================
disease(
    d089,
    name('SIADH', 'متلازمة الهرمون المضاد لإدرار البول'),
    symptoms([
        'Nausea | غثيان',
        'Headache | صداع',
        'Confusion | تشوش',
        'Seizures | تشنجات',
        'Muscle cramps | تقلصات عضلية'
    ]),
    diagnostic_rules([
        (has_symptom('Nausea | غثيان'), 0.25),
        (has_symptom('Headache | صداع'), 0.2),
        (has_symptom('Confusion | تشوش'), 0.2),
        (has_symptom('Muscle cramps | تقلصات عضلية'), 0.2),
        (has_symptom('Seizures | تشنجات'), 0.15)
    ]),
    treatment([
        'Fluid restriction | تقليل السوائل',
        'Medications | ادوية',
        'Treat underlying cause | علاج السبب',
        'Salt tablets | أملاح'
    ]),
    notes('Excess ADH hormone | زيادة في هرمون ADH')
).

% =====================================================
% 90. Thyroid Cancer | سرطان الغدة الدرقية
% =====================================================
disease(
    d090,
    name('Thyroid Cancer', 'سرطان الغدة الدرقية'),
    symptoms([
        'Lump in neck | حبة في الرقبة',
        'Swelling in neck | تورم في الرقبة',
        'Hoarseness | بحة صوت',
        'Difficulty swallowing | صعوبة بلع',
        'Neck pain | وجع في الرقبة'
    ]),
    diagnostic_rules([
        (has_symptom('Lump in neck | حبة في الرقبة'), 0.4),
        (has_symptom('Swelling in neck | تورم في الرقبة'), 0.25),
        (has_symptom('Hoarseness | بحة صوت'), 0.15),
        (has_symptom('Difficulty swallowing | صعوبة بلع'), 0.1),
        (has_symptom('Neck pain | وجع في الرقبة'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Radioactive iodine | يود مشع',
        'Hormone therapy | علاج هرموني',
        'Radiation therapy | علاج اشعاعي'
    ]),
    notes('Thyroid gland cancer | سرطان في الغدة الدرقية')
).

% =====================================================
% 91. Graves Disease | مرض جريفز
% =====================================================
disease(
    d091,
    name('Graves Disease', 'مرض جريفز'),
    symptoms([
        'Anxiety | قلق',
        'Tremors | رعشة',
        'Weight loss | نقص وزن',
        'Goiter | تضخم الغدة',
        'Bulging eyes | جحوظ العينين'
    ]),
    diagnostic_rules([
        (has_symptom('Weight loss | نقص وزن'), 0.25),
        (has_symptom('Anxiety | قلق'), 0.2),
        (has_symptom('Goiter | تضخم الغدة'), 0.2),
        (has_symptom('Tremors | رعشة'), 0.2),
        (has_symptom('Bulging eyes | جحوظ العينين'), 0.15)
    ]),
    treatment([
        'Anti-thyroid drugs | ادوية مضادة للدرقية',
        'Radioactive iodine | يود مشع',
        'Beta blockers | حاصلات بيتا',
        'Surgery | عملية'
    ]),
    notes('Autoimmune hyperthyroidism | زيادة نشاط الغدة المناعي')
).

% =====================================================
% 92. Hashimoto Thyroiditis | هاشيموتو
% =====================================================
disease(
    d092,
    name('Hashimoto Thyroiditis', 'هاشيموتو'),
    symptoms([
        'Fatigue | تعب',
        'Weight gain | زيادة وزن',
        'Feeling cold | احساس بالبرد',
        'Depression | اكتئاب',
        'Constipation | امساك'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue | تعب'), 0.3),
        (has_symptom('Weight gain | زيادة وزن'), 0.25),
        (has_symptom('Feeling cold | احساس بالبرد'), 0.2),
        (has_symptom('Depression | اكتئاب'), 0.15),
        (has_symptom('Constipation | امساك'), 0.1)
    ]),
    treatment([
        'Thyroid hormone replacement | تعويض هرمون الدرقية',
        'Regular monitoring | متابعة منتظمة',
        'Diet adjustments | تعديل الاكل'
    ]),
    notes('Autoimmune hypothyroidism | خمول الغدة المناعي')
).

% =====================================================
% 93. Primary Hyperaldosteronism | زيادة الالدوستيرون
% =====================================================
disease(
    d093,
    name('Primary Hyperaldosteronism', 'زيادة الالدوستيرون'),
    symptoms([
        'High blood pressure | ضغط دم عالي',
        'Low potassium | بوتاسيوم منخفض',
        'Headache | صداع',
        'Muscle weakness | ضعف عضلي',
        'Excessive thirst | عطش شديد'
    ]),
    diagnostic_rules([
        (has_symptom('High blood pressure | ضغط دم عالي'), 0.4),
        (has_symptom('Low potassium | بوتاسيوم منخفض'), 0.3),
        (has_symptom('Muscle weakness | ضعف عضلي'), 0.15),
        (has_symptom('Headache | صداع'), 0.1),
        (has_symptom('Excessive thirst | عطش شديد'), 0.05)
    ]),
    treatment([
        'Medications | ادوية',
        'Surgery | عملية',
        'Diet changes | تغيير الاكل',
        'Potassium supplements | بوتاسيوم'
    ]),
    notes('Excess aldosterone hormone | زيادة هرمون الالدوستيرون')
).

% =====================================================
% 94. Pheochromocytoma | ورم القواتم
% =====================================================
disease(
    d094,
    name('Pheochromocytoma', 'ورم القواتم'),
    symptoms([
        'High blood pressure | ضغط دم عالي',
        'Headache | صداع',
        'Sweating | عرق',
        'Rapid heartbeat | نبض سريع',
        'Anxiety | قلق'
    ]),
    diagnostic_rules([
        (has_symptom('High blood pressure | ضغط دم عالي'), 0.3),
        (has_symptom('Headache | صداع'), 0.25),
        (has_symptom('Sweating | عرق'), 0.2),
        (has_symptom('Rapid heartbeat | نبض سريع'), 0.15),
        (has_symptom('Anxiety | قلق'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Medications before surgery | ادوية قبل العملية',
        'Lifelong follow-up | متابعة طول العمر'
    ]),
    notes('Adrenal gland tumor | ورم في الغدة الكظرية')
).

% =====================================================
% 95. Hypercholesterolemia | ارتفاع الكوليسترول
% =====================================================
disease(
    d095,
    name('Hypercholesterolemia', 'ارتفاع الكوليسترول'),
    symptoms([
        'Usually no symptoms | غالبا مفيش أعراض',
        'Xanthomas | تكتلات دهنية',
        'Corneal arcus | حلقة بيضاء في العين'
    ]),
    diagnostic_rules([
        (has_symptom('Usually no symptoms | غالبا مفيش أعراض'), 0.7),
        (has_symptom('Xanthomas | تكتلات دهنية'), 0.2),
        (has_symptom('Corneal arcus | حلقة بيضاء في العين'), 0.1)
    ]),
    treatment([
        'Statins | ستاتين',
        'Diet changes | تغيير الاكل',
        'Exercise | رياضة',
        'Lifestyle modifications | تعديل طريقة الحياة'
    ]),
    notes('High cholesterol levels | ارتفاع مستوى الكوليسترول')
).

% =====================================================
% 96. Hypertriglyceridemia | ارتفاع الدهون الثلاثية
% =====================================================
disease(
    d096,
    name('Hypertriglyceridemia', 'ارتفاع الدهون الثلاثية'),
    symptoms([
        'Usually no symptoms | غالبا مفيش أعراض',
        'Pancreatitis | التهاب بنكرياس',
        'Xanthomas | تكتلات دهنية'
    ]),
    diagnostic_rules([
        (has_symptom('Usually no symptoms | غالبا مفيش أعراض'), 0.6),
        (has_symptom('Pancreatitis | التهاب بنكرياس'), 0.3),
        (has_symptom('Xanthomas | تكتلات دهنية'), 0.1)
    ]),
    treatment([
        'Fibrates | فيبرات',
        'Fish oil | زيت سمك',
        'Diet changes | تغيير الاكل',
        'Exercise | رياضة'
    ]),
    notes('High triglyceride levels | ارتفاع مستوى الدهون الثلاثية')
).

% =====================================================
% 97. Osteomalacia | لين العظام
% =====================================================
disease(
    d097,
    name('Osteomalacia', 'لين العظام'),
    symptoms([
        'Bone pain | وجع في العظام',
        'Muscle weakness | ضعف عضلي',
        'Difficulty walking | صعوبة مشي',
        'Bone fractures | كسور عظام'
    ]),
    diagnostic_rules([
        (has_symptom('Bone pain | وجع في العظام'), 0.4),
        (has_symptom('Muscle weakness | ضعف عضلي'), 0.3),
        (has_symptom('Difficulty walking | صعوبة مشي'), 0.2),
        (has_symptom('Bone fractures | كسور عظام'), 0.1)
    ]),
    treatment([
        'Vitamin D supplements | فيتامين د',
        'Calcium supplements | كالسيوم',
        'Sun exposure | تعرض للشمس',
        'Diet changes | تغيير الاكل'
    ]),
    notes('Softening of bones | ليونة العظام')
).

% =====================================================
% 98. Rickets | الكساح
% =====================================================
disease(
    d098,
    name('Rickets', 'الكساح'),
    symptoms([
        'Delayed growth | تأخر نمو',
        'Pain in spine | وجع في العمود الفقري',
        'Pain in legs | وجع في الرجلين',
        'Muscle weakness | ضعف عضلي',
        'Bowed legs | تقوس الرجلين'
    ]),
    diagnostic_rules([
        (has_symptom('Delayed growth | تأخر نمو'), 0.3),
        (has_symptom('Pain in legs | وجع في الرجلين'), 0.25),
        (has_symptom('Bowed legs | تقوس الرجلين'), 0.2),
        (has_symptom('Muscle weakness | ضعف عضلي'), 0.15),
        (has_symptom('Pain in spine | وجع في العمود الفقري'), 0.1)
    ]),
    treatment([
        'Vitamin D supplements | فيتامين د',
        'Calcium supplements | كالسيوم',
        'Sun exposure | تعرض للشمس',
        'Diet improvement | تحسين الغذاء'
    ]),
    notes('Vitamin D deficiency in children | نقص فيتامين د في الأطفال')
).

% =====================================================
% 99. Hyperparathyroidism | زيادة هرمون الجار درقية
% =====================================================
disease(
    d099,
    name('Hyperparathyroidism', 'زيادة هرمون الجار درقية'),
    symptoms([
        'Bone pain | وجع في العظام',
        'Kidney stones | حصوات كلوية',
        'Fatigue | تعب',
        'Depression | اكتئاب',
        'Abdominal pain | وجع في البطن'
    ]),
    diagnostic_rules([
        (has_symptom('Bone pain | وجع في العظام'), 0.3),
        (has_symptom('Kidney stones | حصوات كلوية'), 0.25),
        (has_symptom('Fatigue | تعب'), 0.2),
        (has_symptom('Depression | اكتئاب'), 0.15),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Medications | ادوية',
        'Increased fluids | زيادة السوائل',
        'Regular monitoring | متابعة منتظمة'
    ]),
    notes('Excess parathyroid hormone | زيادة هرمون الجار درقية')
).

% =====================================================
% 100. Hypoparathyroidism | نقص هرمون الجار درقية
% =====================================================
disease(
    d100,
    name('Hypoparathyroidism', 'نقص هرمون الجار درقية'),
    symptoms([
        'Muscle cramps | تقلصات عضلية',
        'Tingling in fingers | تنميل في الأصابع',
        'Fatigue | تعب',
        'Anxiety | قلق',
        'Seizures | تشنجات'
    ]),
    diagnostic_rules([
        (has_symptom('Muscle cramps | تقلصات عضلية'), 0.35),
        (has_symptom('Tingling in fingers | تنميل في الأصابع'), 0.25),
        (has_symptom('Fatigue | تعب'), 0.2),
        (has_symptom('Anxiety | قلق'), 0.1),
        (has_symptom('Seizures | تشنجات'), 0.1)
    ]),
    treatment([
        'Calcium supplements | كالسيوم',
        'Vitamin D supplements | فيتامين د',
        'Parathyroid hormone | هرمون جار درقية',
        'Regular monitoring | متابعة منتظمة'
    ]),
    notes('Low parathyroid hormone | نقص هرمون الجار درقية')
).

% =====================================================
% 101. Acromegaly | ضخامة النهايات
% =====================================================
disease(
    d101,
    name('Acromegaly', 'ضخامة النهايات'),
    symptoms([
        'Enlarged hands | ايدين كبيرين',
        'Enlarged feet | رجلين كبيرين',
        'Coarse facial features | ملامح وجه خشنة',
        'Deep voice | صوت غليظ',
        'Snoring | شخير'
    ]),
    diagnostic_rules([
        (has_symptom('Enlarged hands | ايدين كبيرين'), 0.3),
        (has_symptom('Enlarged feet | رجلين كبيرين'), 0.25),
        (has_symptom('Coarse facial features | ملامح وجه خشنة'), 0.2),
        (has_symptom('Deep voice | صوت غليظ'), 0.15),
        (has_symptom('Snoring | شخير'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Medications | ادوية',
        'Radiation therapy | علاج اشعاعي'
    ]),
    notes('Excess growth hormone in adults | زيادة هرمون النمو في الكبار')
).

% =====================================================
% 102. Gigantism | العملقة
% =====================================================
disease(
    d102,
    name('Gigantism', 'العملقة'),
    symptoms([
        'Excessive growth | نمو مفرط',
        'Delayed puberty | تأخر بلوغ',
        'Weakness | ضعف',
        'Excessive sweating | عرق كتير',
        'Headaches | صداع'
    ]),
    diagnostic_rules([
        (has_symptom('Excessive growth | نمو مفرط'), 0.4),
        (has_symptom('Delayed puberty | تأخر بلوغ'), 0.25),
        (has_symptom('Excessive sweating | عرق كتير'), 0.15),
        (has_symptom('Headaches | صداع'), 0.1),
        (has_symptom('Weakness | ضعف'), 0.1)
    ]),
    treatment([
        'Surgery | عملية',
        'Medications | ادوية',
        'Radiation therapy | علاج اشعاعي'
    ]),
    notes('Excess growth hormone in children | زيادة هرمون النمو في الأطفال')
).

% =====================================================
% 103. Dwarfism | القزامة
% =====================================================
disease(
    d103,
    name('Dwarfism', 'القزامة'),
    symptoms([
        'Short stature | قصر قامة',
        'Short limbs | أطراف قصيرة',
        'Delayed development | تأخر نمو',
        'Joint problems | مشاكل مفاصل',
        'Back problems | مشاكل ظهر'
    ]),
    diagnostic_rules([
        (has_symptom('Short stature | قصر قامة'), 0.4),
        (has_symptom('Short limbs | أطراف قصيرة'), 0.3),
        (has_symptom('Delayed development | تأخر نمو'), 0.15),
        (has_symptom('Joint problems | مشاكل مفاصل'), 0.1),
        (has_symptom('Back problems | مشاكل ظهر'), 0.05)
    ]),
    treatment([
        'Growth hormone | هرمون نمو',
        'Surgery for complications | عملية للمضاعفات',
        'Physical therapy | علاج طبيعي',
        'Supportive care | رعاية داعمة'
    ]),
    notes('Short stature condition | حالة قصر القامة')
).

% =====================================================
% 104. Prolactinoma | ورم البرولاكتين
% =====================================================
disease(
    d104,
    name('Prolactinoma', 'ورم البرولاكتين'),
    symptoms([
        'Irregular periods | دورة شهرية غير منتظمة',
        'Milky breast discharge | افرازات لبنية من الصدر',
        'Infertility | عقم',
        'Headaches | صداع',
        'Vision problems | مشاكل نظر'
    ]),
    diagnostic_rules([
        (has_symptom('Irregular periods | دورة شهرية غير منتظمة'), 0.3),
        (has_symptom('Milky breast discharge | افرازات لبنية من الصدر'), 0.25),
        (has_symptom('Infertility | عقم'), 0.2),
        (has_symptom('Headaches | صداع'), 0.15),
        (has_symptom('Vision problems | مشاكل نظر'), 0.1)
    ]),
    treatment([
        'Medications | ادوية',
        'Surgery | عملية',
        'Radiation therapy | علاج اشعاعي'
    ]),
    notes('Pituitary gland tumor | ورم في الغدة النخامية')
).

% =====================================================
% 105. Systemic Lupus Erythematosus | الذئبة الحمراء
% =====================================================
disease(
    d105,
    name('Systemic Lupus Erythematosus', 'الذئبة الحمراء'),
    symptoms([
        'Butterfly rash | طفح فراشة على الوجه',
        'Joint pain | وجع في المفاصل',
        'Fever | درجة حرارة',
        'Fatigue | تعب',
        'Chest pain | وجع في الصدر'
    ]),
    diagnostic_rules([
        (has_symptom('Butterfly rash | طفح فراشة على الوجه'), 0.3),
        (has_symptom('Joint pain | وجع في المفاصل'), 0.25),
        (has_symptom('Fatigue | تعب'), 0.2),
        (has_symptom('Fever | درجة حرارة'), 0.15),
        (has_symptom('Chest pain | وجع في الصدر'), 0.1)
    ]),
    treatment([
        'Anti-inflammatory drugs | مضادات التهاب',
        'Immunosuppressants | مثبطات مناعة',
        'Lifestyle changes | تغيير طريقة الحياة',
        'Sun protection | حماية من الشمس'
    ]),
    notes('Autoimmune disease | مرض مناعي ذاتي')
).

% =====================================================
% 106. Sarcoidosis | الساركويد
% =====================================================
disease(
    d106,
    name('Sarcoidosis', 'الساركويد'),
    symptoms([
        'Fatigue | تعب',
        'Shortness of breath | ضيق تنفس',
        'Cough | كحة',
        'Skin rash | طفح جلدي',
        'Weight loss | نقص وزن'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue | تعب'), 0.25),
        (has_symptom('Shortness of breath | ضيق تنفس'), 0.25),
        (has_symptom('Cough | كحة'), 0.2),
        (has_symptom('Weight loss | نقص وزن'), 0.15),
        (has_symptom('Skin rash | طفح جلدي'), 0.15)
    ]),
    treatment([
        'Corticosteroids | كورتيزون',
        'Immunosuppressants | مثبطات مناعة',
        'Symptom management | علاج الأعراض',
        'Regular monitoring | متابعة منتظمة'
    ]),
    notes('Inflammatory disease | مرض التهابي')
).

% =====================================================
% 107. Amyloidosis | الداء النشواني
% =====================================================
disease(
    d107,
    name('Amyloidosis', 'الداء النشواني'),
    symptoms([
        'Fatigue | تعب',
        'Shortness of breath | ضيق تنفس',
        'Swelling in legs | تورم في الرجلين',
        'Numbness in hands | تنميل في الايدين',
        'Weight loss | نقص وزن'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue | تعب'), 0.25),
        (has_symptom('Shortness of breath | ضيق تنفس'), 0.2),
        (has_symptom('Swelling in legs | تورم في الرجلين'), 0.2),
        (has_symptom('Weight loss | نقص وزن'), 0.2),
        (has_symptom('Numbness in hands | تنميل في الايدين'), 0.15)
    ]),
    treatment([
        'Chemotherapy | كيماوي',
        'Stem cell transplant | زراعة خلايا جذعية',
        'Supportive care | رعاية داعمة',
        'Symptom management | علاج الأعراض'
    ]),
    notes('Protein buildup in organs | تراكم بروتين في الأعضاء')
).

% =====================================================
% 108. Hemochromatosis | ترسب الأصبغة الدموية
% =====================================================
disease(
    d108,
    name('Hemochromatosis', 'ترسب الأصبغة الدموية'),
    symptoms([
        'Joint pain | وجع في المفاصل',
        'Fatigue | تعب',
        'Abdominal pain | وجع في البطن',
        'Loss of sex drive | فقدان الرغبة الجنسية',
        'Skin darkening | اسمرار الجلد'
    ]),
    diagnostic_rules([
        (has_symptom('Joint pain | وجع في المفاصل'), 0.3),
        (has_symptom('Fatigue | تعب'), 0.25),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.2),
        (has_symptom('Skin darkening | اسمرار الجلد'), 0.15),
        (has_symptom('Loss of sex drive | فقدان الرغبة الجنسية'), 0.1)
    ]),
    treatment([
        'Therapeutic phlebotomy | فصد دم',
        'Iron chelation therapy | علاج لخلب الحديد',
        'Diet changes | تغيير الاكل',
        'Regular monitoring | متابعة منتظمة'
    ]),
    notes('Iron overload | زيادة الحديد في الجسم')
).

% =====================================================
% 109. Wilson Disease | مرض ويلسون
% =====================================================
disease(
    d109,
    name('Wilson Disease', 'مرض ويلسون'),
    symptoms([
        'Fatigue | تعب',
        'Abdominal pain | وجع في البطن',
        'Jaundice | صفرا',
        'Tremors | رعشة',
        'Personality changes | تغييرات شخصية'
    ]),
    diagnostic_rules([
        (has_symptom('Fatigue | تعب'), 0.25),
        (has_symptom('Jaundice | صفرا'), 0.2),
        (has_symptom('Abdominal pain | وجع في البطن'), 0.2),
        (has_symptom('Tremors | رعشة'), 0.2),
        (has_symptom('Personality changes | تغييرات شخصية'), 0.15)
    ]),
    treatment([
        'Copper-chelating agents | ادوية خابلة للنحاس',
        'Zinc supplements | زنك',
        'Liver transplant | زراعة كبد',
        'Diet changes | تغيير الاكل'
    ]),
    notes('Copper accumulation | تراكم النحاس في الجسم')
).

% =====================================================
% 110. Alpha-1 Antitrypsin Deficiency | نقص ألفا-1
% =====================================================
disease(
    d110,
    name('Alpha-1 Antitrypsin Deficiency', 'نقص ألفا-1'),
    symptoms([
        'Shortness of breath | ضيق تنفس',
        'Wheezing | صفير',
        'Chronic cough | كحة مزمنة',
        'Frequent lung infections | عدوى رئوية متكررة',
        'Fatigue | تعب'
    ]),
    diagnostic_rules([
        (has_symptom('Shortness of breath | ضيق تنفس'), 0.3),
        (has_symptom('Chronic cough | كحة مزمنة'), 0.25),
        (has_symptom('Wheezing | صفير'), 0.2),
        (has_symptom('Frequent lung infections | عدوى رئوية متكررة'), 0.15),
        (has_symptom('Fatigue | تعب'), 0.1)
    ]),
    treatment([
        'Augmentation therapy | علاج تعويضي',
        'Bronchodilators | موسعات شعب',
        'Oxygen therapy | اكسجين',
        'Lung transplant | زراعة رئة'
    ]),
    notes('Genetic disorder | مرض وراثي')
).



% ====================================================
% Utility: compute a simple match score for a disease given a list of present symptom strings
% Score is the sum of weights of diagnostic_rules whose symptom string appears in PresentSymptomStrings
% ====================================================

compute_score(InternalID, PresentSymptomStrings, Score) :-
    disease(InternalID, _, _, diagnostic_rules(Rules), _, _),
    findall(W, 
        (member((has_symptom(SymptomString), W), Rules),
         member(SymptomString, PresentSymptomStrings)), 
        Ws),
    ( Ws = [] -> Score = 0 ; sum_list(Ws, Score) ).

% sum_list implementation 
sum_list([], 0).
sum_list([H|T], Sum) :-
    sum_list(T, SumT),
    Sum is H + SumT.

% ====================================================
% Diagnosis suggestion: find top N diseases with highest scores
% ====================================================

suggest_diagnosis(PresentSymptomStrings, N, Suggestions) :-
    findall(Score-InternalID-Name, 
        (disease(InternalID, name(EngName, ArbName), _, _, _, _),
         compute_score(InternalID, PresentSymptomStrings, Score),
         Score > 0,
         atom_concat(EngName, ' | ', Name1),
         atom_concat(Name1, ArbName, Name)),
        Pairs),
    sort(1, @>=, Pairs, Sorted),  % Sort by score descending
    length(Sorted, Len),
    (Len =< N -> Suggestions = Sorted ; take_first(N, Sorted, Suggestions)).

take_first(0, _, []) :- !.
take_first(_, [], []) :- !.
take_first(N, [H|T], [H|Rest]) :-
    N1 is N - 1,
    take_first(N1, T, Rest).

% ====================================================
% Simple diagnosis query: just get all diseases with scores
% ====================================================

diagnose(PresentSymptomStrings, Results) :-
    findall(Score-Name, 
        (disease(InternalID, name(EngName, ArbName), _, _, _, _),
         compute_score(InternalID, PresentSymptomStrings, Score),
         atom_concat(EngName, ' | ', Name1),
         atom_concat(Name1, ArbName, Name)),
        Results).

% ====================================================
% Get disease details by ID
% ====================================================

get_disease_details(InternalID, Name, Symptoms, Treatment, Notes) :-
    disease(InternalID, name(EngName, ArbName), symptoms(Symptoms), _, treatment(Treatment), notes(Notes)),
    atom_concat(EngName, ' | ', Name1),
    atom_concat(Name1, ArbName, Name).
% sum_list/2 is available in SWI-Prolog. If your Prolog does not have it, you can add an implementation.


% ====================================================
% End of knowledge.pl
% ====================================================

