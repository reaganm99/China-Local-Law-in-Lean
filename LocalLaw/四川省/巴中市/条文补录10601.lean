import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第十八条（节选）　实行乡村清洁责任区制度，由责任人承担责任区内的清扫保洁、垃圾分类投放的主体责任。
明列事项的承办核对
-/
def check_d3b3ec594ca7_18 : Rule :=
  ⟨"实行乡村清洁责任区制度", .matter, "责任人承担责任区内的清扫保洁、垃圾分类投放的主体责任"⟩
theorem rule_d3b3ec594ca7_18 (e : Evidence) :
    review check_d3b3ec594ca7_18 e = .recorded ↔ e.scope check_d3b3ec594ca7_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d3b3ec594ca7_18 e = .yes ∧ e.office check_d3b3ec594ca7_18.handling = .yes ∧
      e.action check_d3b3ec594ca7_18.handling = .yes :=
  recorded_iff check_d3b3ec594ca7_18 e
example : tests check_d3b3ec594ca7_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
