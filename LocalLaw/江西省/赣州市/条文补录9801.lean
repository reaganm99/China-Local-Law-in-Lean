import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第五十条（节选）　宪法宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_f0f6c9e5c15a_50 : Rule :=
  ⟨"宪法宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_f0f6c9e5c15a_50 (e : Evidence) :
    review check_f0f6c9e5c15a_50 e = seen check_f0f6c9e5c15a_50 ↔
    e.scope check_f0f6c9e5c15a_50.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f0f6c9e5c15a_50.principal = .yes ∧ e.competent check_f0f6c9e5c15a_50.principal check_f0f6c9e5c15a_50.act = .yes ∧
    partnerStatus check_f0f6c9e5c15a_50 e = .yes ∧ e.recorded check_f0f6c9e5c15a_50.act = .yes :=
  seen_iff check_f0f6c9e5c15a_50 e
example : tests check_f0f6c9e5c15a_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
