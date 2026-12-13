import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第七十三条（节选）　市人民代表大会及其常务委员会制定的地方性法规，对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，由市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关的专门委员会、常务委员会有关的工作委员会或者县（区）人民代表大会常务委员会提请市人民代表大会常务委员会裁决。
所列场合的承办核对
-/
def check_38e1a8e9af7a_73 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时", .atOccasion, "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关的专门委员会、常务委员会有关的工作委员会或者县（区）人民代表大会常务委员会提请市人民代表大会常务委员会裁决"⟩
theorem rule_38e1a8e9af7a_73 (e : Evidence) :
    review check_38e1a8e9af7a_73 e = .recorded ↔ e.scope check_38e1a8e9af7a_73.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_38e1a8e9af7a_73 e = .yes ∧ e.office check_38e1a8e9af7a_73.handling = .yes ∧
      e.action check_38e1a8e9af7a_73.handling = .yes :=
  recorded_iff check_38e1a8e9af7a_73 e
example : tests check_38e1a8e9af7a_73 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

end LocalLaw.Supplement
