import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第四十四条（节选）　市人民代表大会各专门委员会主任委员、副主任委员和委员的人选，由主席团在代表中提名，大会全体会议通过。
明列事项的承办核对
-/
def check_4644d65bf309_44 : Rule :=
  ⟨"市人民代表大会各专门委员会主任委员、副主任委员和委员的人选", .matter, "主席团在代表中提名，大会全体会议通过"⟩
theorem rule_4644d65bf309_44 (e : Evidence) :
    review check_4644d65bf309_44 e = .recorded ↔ e.scope check_4644d65bf309_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4644d65bf309_44 e = .yes ∧ e.office check_4644d65bf309_44.handling = .yes ∧
      e.action check_4644d65bf309_44.handling = .yes :=
  recorded_iff check_4644d65bf309_44 e
example : tests check_4644d65bf309_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
