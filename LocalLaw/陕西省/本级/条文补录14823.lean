import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第二十三条（节选）　代表小组活动的内容，由代表小组组长征求代表意见确定。
明列事项的承办核对
-/
def check_b2b4f1052571_23 : Rule :=
  ⟨"代表小组活动的内容", .matter, "代表小组组长征求代表意见确定"⟩
theorem rule_b2b4f1052571_23 (e : Evidence) :
    review check_b2b4f1052571_23 e = .recorded ↔ e.scope check_b2b4f1052571_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b2b4f1052571_23 e = .yes ∧ e.office check_b2b4f1052571_23.handling = .yes ∧
      e.action check_b2b4f1052571_23.handling = .yes :=
  recorded_iff check_b2b4f1052571_23 e
example : tests check_b2b4f1052571_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
