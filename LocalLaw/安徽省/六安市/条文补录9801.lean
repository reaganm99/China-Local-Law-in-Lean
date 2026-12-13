import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第十八条（节选）　业主大会、业主委员会工作经费，业主委员会委员补贴和执行秘书酬金，由业主大会确定。
办理事项与权限核对
-/
def check_f884e4c798b8_18 : Rule :=
  ⟨"业主大会、业主委员会工作经费，业主委员会委员补贴和执行秘书酬金，", "业主大会", none, "确定", false⟩
theorem rule_f884e4c798b8_18 (e : Evidence) :
    review check_f884e4c798b8_18 e = seen check_f884e4c798b8_18 ↔
    e.scope check_f884e4c798b8_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f884e4c798b8_18.principal = .yes ∧ e.competent check_f884e4c798b8_18.principal check_f884e4c798b8_18.act = .yes ∧
    partnerStatus check_f884e4c798b8_18 e = .yes ∧ e.recorded check_f884e4c798b8_18.act = .yes :=
  seen_iff check_f884e4c798b8_18 e
example : tests check_f884e4c798b8_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
