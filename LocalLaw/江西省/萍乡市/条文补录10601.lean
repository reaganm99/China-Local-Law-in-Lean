import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第五十九条（节选）　法规解释草案表决通过后，由市人民代表大会常务委员会依照本条例规定的报请批准程序，报请省人民代表大会常务委员会批准。
所列节点之后的承办核对
-/
def check_918c4982f5e0_59 : Rule :=
  ⟨"法规解释草案表决通过后", .later, "市人民代表大会常务委员会依照本条例规定的报请批准程序，报请省人民代表大会常务委员会批准"⟩
theorem rule_918c4982f5e0_59 (e : Evidence) :
    review check_918c4982f5e0_59 e = .recorded ↔ e.scope check_918c4982f5e0_59.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_918c4982f5e0_59 e = .yes ∧ e.office check_918c4982f5e0_59.handling = .yes ∧
      e.action check_918c4982f5e0_59.handling = .yes :=
  recorded_iff check_918c4982f5e0_59 e
example : tests check_918c4982f5e0_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
