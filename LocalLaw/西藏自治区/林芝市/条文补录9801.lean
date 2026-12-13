import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第十五条（节选）　市人民代表大会会议由主席团主持。
办理事项与权限核对
-/
def check_bbf407120c28_15 : Rule :=
  ⟨"市人民代表大会会议", "主席团", none, "主持", false⟩
theorem rule_bbf407120c28_15 (e : Evidence) :
    review check_bbf407120c28_15 e = seen check_bbf407120c28_15 ↔
    e.scope check_bbf407120c28_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bbf407120c28_15.principal = .yes ∧ e.competent check_bbf407120c28_15.principal check_bbf407120c28_15.act = .yes ∧
    partnerStatus check_bbf407120c28_15 e = .yes ∧ e.recorded check_bbf407120c28_15.act = .yes :=
  seen_iff check_bbf407120c28_15 e
example : tests check_bbf407120c28_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第四十六条（节选）　宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_bbf407120c28_46 : Rule :=
  ⟨"宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_bbf407120c28_46 (e : Evidence) :
    review check_bbf407120c28_46 e = seen check_bbf407120c28_46 ↔
    e.scope check_bbf407120c28_46.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bbf407120c28_46.principal = .yes ∧ e.competent check_bbf407120c28_46.principal check_bbf407120c28_46.act = .yes ∧
    partnerStatus check_bbf407120c28_46 e = .yes ∧ e.recorded check_bbf407120c28_46.act = .yes :=
  seen_iff check_bbf407120c28_46 e
example : tests check_bbf407120c28_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
