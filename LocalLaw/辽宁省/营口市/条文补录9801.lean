import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第二十二条（节选）　向市人民代表大会或者常务委员会提出的地方性法规案，由提案人组织起草地方性法规草案。
办理事项与权限核对
-/
def check_0bcc604ae9f4_22 : Rule :=
  ⟨"向市人民代表大会或者常务委员会提出的地方性法规案，", "提案人组织", none, "起草地方性法规草案", false⟩
theorem rule_0bcc604ae9f4_22 (e : Evidence) :
    review check_0bcc604ae9f4_22 e = seen check_0bcc604ae9f4_22 ↔
    e.scope check_0bcc604ae9f4_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0bcc604ae9f4_22.principal = .yes ∧ e.competent check_0bcc604ae9f4_22.principal check_0bcc604ae9f4_22.act = .yes ∧
    partnerStatus check_0bcc604ae9f4_22 e = .yes ∧ e.recorded check_0bcc604ae9f4_22.act = .yes :=
  seen_iff check_0bcc604ae9f4_22 e
example : tests check_0bcc604ae9f4_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第四十五条（节选）　实行一次审议后交付表决的地方性法规案，常务委员会会议审议时，在全体会议上听取提案人的说明，由分组会议进行审议。
办理事项与权限核对
-/
def check_0bcc604ae9f4_45 : Rule :=
  ⟨"实行一次审议后交付表决的地方性法规案，常务委员会会议审议时，在全体会议上听取提案人的说明，", "分组会议", none, "进行审议", false⟩
theorem rule_0bcc604ae9f4_45 (e : Evidence) :
    review check_0bcc604ae9f4_45 e = seen check_0bcc604ae9f4_45 ↔
    e.scope check_0bcc604ae9f4_45.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0bcc604ae9f4_45.principal = .yes ∧ e.competent check_0bcc604ae9f4_45.principal check_0bcc604ae9f4_45.act = .yes ∧
    partnerStatus check_0bcc604ae9f4_45 e = .yes ∧ e.recorded check_0bcc604ae9f4_45.act = .yes :=
  seen_iff check_0bcc604ae9f4_45 e
example : tests check_0bcc604ae9f4_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第七十四条（节选）　辽宁省人民代表大会常务委员会批准地方性法规并附修改意见的，由常务委员会按照修改意见修改后公布地方性法规。
办理事项与权限核对
-/
def check_0bcc604ae9f4_74 : Rule :=
  ⟨"辽宁省人民代表大会常务委员会批准地方性法规并附修改意见的，", "常务委员会", none, "按照修改意见修改后公布地方性法规", false⟩
theorem rule_0bcc604ae9f4_74 (e : Evidence) :
    review check_0bcc604ae9f4_74 e = seen check_0bcc604ae9f4_74 ↔
    e.scope check_0bcc604ae9f4_74.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0bcc604ae9f4_74.principal = .yes ∧ e.competent check_0bcc604ae9f4_74.principal check_0bcc604ae9f4_74.act = .yes ∧
    partnerStatus check_0bcc604ae9f4_74 e = .yes ∧ e.recorded check_0bcc604ae9f4_74.act = .yes :=
  seen_iff check_0bcc604ae9f4_74 e
example : tests check_0bcc604ae9f4_74 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
