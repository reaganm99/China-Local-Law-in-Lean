import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第十二条（节选）　饮用水水源一级保护区、二级保护区、准保护区保护范围的划定、调整，由所在地的市、县（区、市）人民政府提出方案，报自治区人民政府批准。
明列事项的承办核对
-/
def check_aa2f5b14d9e3_12 : Rule :=
  ⟨"饮用水水源一级保护区、二级保护区、准保护区保护范围的划定、调整", .matter, "所在地的市、县（区、市）人民政府提出方案，报自治区人民政府批准"⟩
theorem rule_aa2f5b14d9e3_12 (e : Evidence) :
    review check_aa2f5b14d9e3_12 e = .recorded ↔ e.scope check_aa2f5b14d9e3_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_aa2f5b14d9e3_12 e = .yes ∧ e.office check_aa2f5b14d9e3_12.handling = .yes ∧
      e.action check_aa2f5b14d9e3_12.handling = .yes :=
  recorded_iff check_aa2f5b14d9e3_12 e
example : tests check_aa2f5b14d9e3_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
