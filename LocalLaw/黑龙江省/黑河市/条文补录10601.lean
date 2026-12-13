import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第二十八条（节选）　供水人口不足一千人的分散式饮用水水源，由县（市、区）人民政府划定适当的保护区域，参照本条例饮用水水源一级保护区的规定进行管理。
明列事项的承办核对
-/
def check_a86f8e2c5bfa_28 : Rule :=
  ⟨"供水人口不足一千人的分散式饮用水水源", .matter, "县（市、区）人民政府划定适当的保护区域，参照本条例饮用水水源一级保护区的规定进行管理"⟩
theorem rule_a86f8e2c5bfa_28 (e : Evidence) :
    review check_a86f8e2c5bfa_28 e = .recorded ↔ e.scope check_a86f8e2c5bfa_28.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a86f8e2c5bfa_28 e = .yes ∧ e.office check_a86f8e2c5bfa_28.handling = .yes ∧
      e.action check_a86f8e2c5bfa_28.handling = .yes :=
  recorded_iff check_a86f8e2c5bfa_28 e
example : tests check_a86f8e2c5bfa_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
