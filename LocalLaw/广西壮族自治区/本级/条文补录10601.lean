import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第三十四条（节选）　经主席团决定不列入会议议程的议案，由主席团交有关的专门委员会在自治区人民代表大会闭会后审议。
明列事项的承办核对
-/
def check_b0c84ee8f95e_34 : Rule :=
  ⟨"经主席团决定不列入会议议程的议案", .matter, "主席团交有关的专门委员会在自治区人民代表大会闭会后审议"⟩
theorem rule_b0c84ee8f95e_34 (e : Evidence) :
    review check_b0c84ee8f95e_34 e = .recorded ↔ e.scope check_b0c84ee8f95e_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b0c84ee8f95e_34 e = .yes ∧ e.office check_b0c84ee8f95e_34.handling = .yes ∧
      e.action check_b0c84ee8f95e_34.handling = .yes :=
  recorded_iff check_b0c84ee8f95e_34 e
example : tests check_b0c84ee8f95e_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
