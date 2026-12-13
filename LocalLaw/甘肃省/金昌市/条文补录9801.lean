import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第二十条（节选）　具体人数、任期和换届由业主大会根据业主大会议事规则决定。
办理事项与权限核对
-/
def check_376494846322_20 : Rule :=
  ⟨"具体人数、任期和换届", "业主大会", none, "根据业主大会议事规则决定", false⟩
theorem rule_376494846322_20 (e : Evidence) :
    review check_376494846322_20 e = seen check_376494846322_20 ↔
    e.scope check_376494846322_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_376494846322_20.principal = .yes ∧ e.competent check_376494846322_20.principal check_376494846322_20.act = .yes ∧
    partnerStatus check_376494846322_20 e = .yes ∧ e.recorded check_376494846322_20.act = .yes :=
  seen_iff check_376494846322_20 e
example : tests check_376494846322_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
