import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第十七条（节选）　向市人民代表大会及其常务委员会提出的法规案，由常务委员会法制工作机构对报送的材料进行审查。
明列事项的承办核对
-/
def check_321b9ca12ad7_17 : Rule :=
  ⟨"向市人民代表大会及其常务委员会提出的法规案", .matter, "常务委员会法制工作机构对报送的材料进行审查"⟩
theorem rule_321b9ca12ad7_17 (e : Evidence) :
    review check_321b9ca12ad7_17 e = .recorded ↔ e.scope check_321b9ca12ad7_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_321b9ca12ad7_17 e = .yes ∧ e.office check_321b9ca12ad7_17.handling = .yes ∧
      e.action check_321b9ca12ad7_17.handling = .yes :=
  recorded_iff check_321b9ca12ad7_17 e
example : tests check_321b9ca12ad7_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
