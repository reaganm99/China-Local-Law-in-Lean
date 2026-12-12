import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第三十五条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见较多或者有重大意见分歧的，可以经两次常务委员会会议审议后交付下次常务委员会会议表决；
条件授权分支核对
-/
def check_ce90999cf0a1_35 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见较多或者有重大意见分歧的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付下次常务委员会会议表决"⟩
theorem rule_ce90999cf0a1_35 (e : Evidence) :
    favorable (review check_ce90999cf0a1_35 e) ↔ supported check_ce90999cf0a1_35 e :=
  review_iff check_ce90999cf0a1_35 e
example : tests check_ce90999cf0a1_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_ce90999cf0a1_43 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_ce90999cf0a1_43 (e : Evidence) :
    favorable (review check_ce90999cf0a1_43 e) ↔ supported check_ce90999cf0a1_43 e :=
  review_iff check_ce90999cf0a1_43 e
example : tests check_ce90999cf0a1_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第五十五条（节选）　列入州人民代表大会及其常务委员会会议议程的自治条例、单行条例、地方性法规案，有关专门委员会在常务委员会会议初次审议三十日前，应当连同说明及立法依据等资料，送省人大有关专门委员会征求意见。
事前履责分支核对
-/
def check_ce90999cf0a1_55 : Rule := ⟨"列入州人民代表大会及其常务委员会会议议程的自治条例、单行条例、地方性法规案，有关专门委员会在常务委员会会议初次审议三十日前", .before, "", .duty, "连同说明及立法依据等资料，送省人大有关专门委员会征求意见"⟩
theorem rule_ce90999cf0a1_55 (e : Evidence) :
    favorable (review check_ce90999cf0a1_55 e) ↔ supported check_ce90999cf0a1_55 e :=
  review_iff check_ce90999cf0a1_55 e
example : tests check_ce90999cf0a1_55 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
