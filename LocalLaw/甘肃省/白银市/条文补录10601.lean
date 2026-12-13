import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第五十条（节选）　市人民代表大会及其常务委员会通过的地方性法规案，由市人民代表大会常务委员会向省人民代表大会常务委员会提出报请批准报告。
明列事项的承办核对
-/
def check_e4ca6d605263_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规案", .matter, "市人民代表大会常务委员会向省人民代表大会常务委员会提出报请批准报告"⟩
theorem rule_e4ca6d605263_50 (e : Evidence) :
    review check_e4ca6d605263_50 e = .recorded ↔ e.scope check_e4ca6d605263_50.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e4ca6d605263_50 e = .yes ∧ e.office check_e4ca6d605263_50.handling = .yes ∧
      e.action check_e4ca6d605263_50.handling = .yes :=
  recorded_iff check_e4ca6d605263_50 e
example : tests check_e4ca6d605263_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
