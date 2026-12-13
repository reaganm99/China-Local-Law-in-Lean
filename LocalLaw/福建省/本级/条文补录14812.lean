import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第二十八条（节选）　发生争议时，由作出决定的机关的同级人民政府裁决。
所列场合的承办核对
-/
def check_cb1dedc137d1_28 : Rule :=
  ⟨"发生争议时", .atOccasion, "作出决定的机关的同级人民政府裁决"⟩
theorem rule_cb1dedc137d1_28 (e : Evidence) :
    review check_cb1dedc137d1_28 e = .recorded ↔ e.scope check_cb1dedc137d1_28.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cb1dedc137d1_28 e = .yes ∧ e.office check_cb1dedc137d1_28.handling = .yes ∧
      e.action check_cb1dedc137d1_28.handling = .yes :=
  recorded_iff check_cb1dedc137d1_28 e
example : tests check_cb1dedc137d1_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第十二条（节选）　经批准设立的保护区，由原批准机关或其林业行政主管部门会同所在地人民政府划定，并设置明显标志。
明列事项的承办核对
-/
def check_8c2a5e439b99_12 : Rule :=
  ⟨"经批准设立的保护区", .matter, "原批准机关或其林业行政主管部门会同所在地人民政府划定，并设置明显标志"⟩
theorem rule_8c2a5e439b99_12 (e : Evidence) :
    review check_8c2a5e439b99_12 e = .recorded ↔ e.scope check_8c2a5e439b99_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8c2a5e439b99_12 e = .yes ∧ e.office check_8c2a5e439b99_12.handling = .yes ∧
      e.action check_8c2a5e439b99_12.handling = .yes :=
  recorded_iff check_8c2a5e439b99_12 e
example : tests check_8c2a5e439b99_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
