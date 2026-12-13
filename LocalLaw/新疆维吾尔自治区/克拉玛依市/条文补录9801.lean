import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第五十九条（节选）　发言时间由会议主持人根据情况确定。
办理事项与权限核对
-/
def check_7867c84ff0fc_59 : Rule :=
  ⟨"发言时间", "会议", none, "主持人根据情况确定", false⟩
theorem rule_7867c84ff0fc_59 (e : Evidence) :
    review check_7867c84ff0fc_59 e = seen check_7867c84ff0fc_59 ↔
    e.scope check_7867c84ff0fc_59.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7867c84ff0fc_59.principal = .yes ∧ e.competent check_7867c84ff0fc_59.principal check_7867c84ff0fc_59.act = .yes ∧
    partnerStatus check_7867c84ff0fc_59 e = .yes ∧ e.recorded check_7867c84ff0fc_59.act = .yes :=
  seen_iff check_7867c84ff0fc_59 e
example : tests check_7867c84ff0fc_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
