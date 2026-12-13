import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第四十九条（节选）　自治州人民代表大会各专门委员会的主任委员、副主任委员和委员的人选，由主席团在代表中提名，大会通过。
明列事项的承办核对
-/
def check_6c7a4130b23d_49 : Rule :=
  ⟨"自治州人民代表大会各专门委员会的主任委员、副主任委员和委员的人选", .matter, "主席团在代表中提名，大会通过"⟩
theorem rule_6c7a4130b23d_49 (e : Evidence) :
    review check_6c7a4130b23d_49 e = .recorded ↔ e.scope check_6c7a4130b23d_49.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6c7a4130b23d_49 e = .yes ∧ e.office check_6c7a4130b23d_49.handling = .yes ∧
      e.action check_6c7a4130b23d_49.handling = .yes :=
  recorded_iff check_6c7a4130b23d_49 e
example : tests check_6c7a4130b23d_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
