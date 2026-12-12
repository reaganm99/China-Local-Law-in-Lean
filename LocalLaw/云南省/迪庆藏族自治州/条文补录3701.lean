import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第十三条（节选）　拟提请审议的法规案，提案人在提出法规案前，应当对其必要性、合法性、可行性以及法规草案规范的主要问题进行论证。
事前履责分支核对
-/
def check_301026d082de_13 : Rule := ⟨"拟提请审议的法规案，提案人在提出法规案前", .before, "", .duty, "对其必要性、合法性、可行性以及法规草案规范的主要问题进行论证"⟩
theorem rule_301026d082de_13 (e : Evidence) :
    favorable (review check_301026d082de_13 e) ↔ supported check_301026d082de_13 e :=
  review_iff check_301026d082de_13 e
example : tests check_301026d082de_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第二十六条（节选）　对不列入常务委员会会议议程的，主任会议应当向常务委员会会议报告或者向提案人说明。
条件履责分支核对
-/
def check_301026d082de_26 : Rule := ⟨"对不列入常务委员会会议议程的", .caseFact, "主任会议", .duty, "向常务委员会会议报告或者向提案人说明"⟩
theorem rule_301026d082de_26 (e : Evidence) :
    favorable (review check_301026d082de_26 e) ↔ supported check_301026d082de_26 e :=
  review_iff check_301026d082de_26 e
example : tests check_301026d082de_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第四十一条（节选）　常务委员会会议审议地方性法规案时，常务委员会工作机构应当收集整理分组审议的意见，形成简报，印发常务委员会会议及有关委员会。
当时履责分支核对
-/
def check_301026d082de_41 : Rule := ⟨"常务委员会会议审议地方性法规案时", .atEvent, "常务委员会工作机构", .duty, "收集整理分组审议的意见，形成简报，印发常务委员会会议及有关委员会"⟩
theorem rule_301026d082de_41 (e : Evidence) :
    favorable (review check_301026d082de_41 e) ↔ supported check_301026d082de_41 e :=
  review_iff check_301026d082de_41 e
example : tests check_301026d082de_41 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
