import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第二十六条（节选）　山体修复治理工程验收合格后，由山体保护的责任单位或者修复治理责任主体负责管理和维护。
所列节点之后的承办核对
-/
def check_ff7e433215ed_26 : Rule :=
  ⟨"山体修复治理工程验收合格后", .later, "山体保护的责任单位或者修复治理责任主体负责管理和维护"⟩
theorem rule_ff7e433215ed_26 (e : Evidence) :
    review check_ff7e433215ed_26 e = .recorded ↔ e.scope check_ff7e433215ed_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ff7e433215ed_26 e = .yes ∧ e.office check_ff7e433215ed_26.handling = .yes ∧
      e.action check_ff7e433215ed_26.handling = .yes :=
  recorded_iff check_ff7e433215ed_26 e
example : tests check_ff7e433215ed_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
