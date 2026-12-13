import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第二十条（节选）　迁移古树名木的全部费用以及五年以内的恢复、养护费用由申请迁移单位承担。
办理事项与权限核对
-/
def check_e692d64eda79_20 : Rule :=
  ⟨"迁移古树名木的全部费用以及五年以内的恢复、养护费用", "申请迁移单位", none, "承担", false⟩
theorem rule_e692d64eda79_20 (e : Evidence) :
    review check_e692d64eda79_20 e = seen check_e692d64eda79_20 ↔
    e.scope check_e692d64eda79_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e692d64eda79_20.principal = .yes ∧ e.competent check_e692d64eda79_20.principal check_e692d64eda79_20.act = .yes ∧
    partnerStatus check_e692d64eda79_20 e = .yes ∧ e.recorded check_e692d64eda79_20.act = .yes :=
  seen_iff check_e692d64eda79_20 e
example : tests check_e692d64eda79_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
