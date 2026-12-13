import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第十九条（节选）　列入立法计划和地方立法项目规划储备库的地方性法规草案，由提案人组织起草。
办理事项与权限核对
-/
def check_e95efa563557_19 : Rule :=
  ⟨"列入立法计划和地方立法项目规划储备库的地方性法规草案，", "提案人组织", none, "起草", false⟩
theorem rule_e95efa563557_19 (e : Evidence) :
    review check_e95efa563557_19 e = seen check_e95efa563557_19 ↔
    e.scope check_e95efa563557_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e95efa563557_19.principal = .yes ∧ e.competent check_e95efa563557_19.principal check_e95efa563557_19.act = .yes ∧
    partnerStatus check_e95efa563557_19 e = .yes ∧ e.recorded check_e95efa563557_19.act = .yes :=
  seen_iff check_e95efa563557_19 e
example : tests check_e95efa563557_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
