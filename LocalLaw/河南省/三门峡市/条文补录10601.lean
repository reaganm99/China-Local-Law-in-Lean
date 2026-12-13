import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第十九条（节选）　市、县（市、区）人民政府已经审批的采矿权，由所在地人民政府按照权限进行评估论证，依法分类处理。
明列事项的承办核对
-/
def check_1f33dbecf7bf_19 : Rule :=
  ⟨"市、县（市、区）人民政府已经审批的采矿权", .matter, "所在地人民政府按照权限进行评估论证，依法分类处理"⟩
theorem rule_1f33dbecf7bf_19 (e : Evidence) :
    review check_1f33dbecf7bf_19 e = .recorded ↔ e.scope check_1f33dbecf7bf_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1f33dbecf7bf_19 e = .yes ∧ e.office check_1f33dbecf7bf_19.handling = .yes ∧
      e.action check_1f33dbecf7bf_19.handling = .yes :=
  recorded_iff check_1f33dbecf7bf_19 e
example : tests check_1f33dbecf7bf_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
