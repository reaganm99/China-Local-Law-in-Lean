import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第四十一条（节选）　本条例确定的城市供水用水相关制度和机制，由市人民政府根据工作需要细化落实。
明列事项的承办核对
-/
def check_d8e0969f6ada_41 : Rule :=
  ⟨"本条例确定的城市供水用水相关制度和机制", .matter, "市人民政府根据工作需要细化落实"⟩
theorem rule_d8e0969f6ada_41 (e : Evidence) :
    review check_d8e0969f6ada_41 e = .recorded ↔ e.scope check_d8e0969f6ada_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d8e0969f6ada_41 e = .yes ∧ e.office check_d8e0969f6ada_41.handling = .yes ∧
      e.action check_d8e0969f6ada_41.handling = .yes :=
  recorded_iff check_d8e0969f6ada_41 e
example : tests check_d8e0969f6ada_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
