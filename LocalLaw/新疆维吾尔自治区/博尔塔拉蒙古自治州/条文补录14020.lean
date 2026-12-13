import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第二十九条（节选）　常务委员会年度拟听取的报告，由主任会议于年初制定计划，以书面形式通报有关机关。
明列事项的承办核对
-/
def check_f49b044c4245_29 : Rule :=
  ⟨"常务委员会年度拟听取的报告", .matter, "主任会议于年初制定计划，以书面形式通报有关机关"⟩
theorem rule_f49b044c4245_29 (e : Evidence) :
    review check_f49b044c4245_29 e = .recorded ↔ e.scope check_f49b044c4245_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f49b044c4245_29 e = .yes ∧ e.office check_f49b044c4245_29.handling = .yes ∧
      e.action check_f49b044c4245_29.handling = .yes :=
  recorded_iff check_f49b044c4245_29 e
example : tests check_f49b044c4245_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
