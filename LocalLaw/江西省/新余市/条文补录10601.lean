import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会表决通过地方性法规案后，由市人民代表大会常务委员会向省人民代表大会常务委员会提出报请批准的报告和地方性法规文本，并附有关说明及参阅资料。
所列节点之后的承办核对
-/
def check_f74f5f7998ea_46 : Rule :=
  ⟨"市人民代表大会及其常务委员会表决通过地方性法规案后", .later, "市人民代表大会常务委员会向省人民代表大会常务委员会提出报请批准的报告和地方性法规文本，并附有关说明及参阅资料"⟩
theorem rule_f74f5f7998ea_46 (e : Evidence) :
    review check_f74f5f7998ea_46 e = .recorded ↔ e.scope check_f74f5f7998ea_46.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f74f5f7998ea_46 e = .yes ∧ e.office check_f74f5f7998ea_46.handling = .yes ∧
      e.action check_f74f5f7998ea_46.handling = .yes :=
  recorded_iff check_f74f5f7998ea_46 e
example : tests check_f74f5f7998ea_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
