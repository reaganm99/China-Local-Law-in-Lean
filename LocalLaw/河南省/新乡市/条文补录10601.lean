import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第十三条（节选）　养护责任人不明或者存在争议的，由古树名木所在地的县（市）、区古树名木主管部门指定养护责任人。
明示前提的承办核对
-/
def check_41c80db29a2b_13 : Rule :=
  ⟨"养护责任人不明或者存在争议的", .ifCase, "古树名木所在地的县（市）、区古树名木主管部门指定养护责任人"⟩
theorem rule_41c80db29a2b_13 (e : Evidence) :
    review check_41c80db29a2b_13 e = .recorded ↔ e.scope check_41c80db29a2b_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_41c80db29a2b_13 e = .yes ∧ e.office check_41c80db29a2b_13.handling = .yes ∧
      e.action check_41c80db29a2b_13.handling = .yes :=
  recorded_iff check_41c80db29a2b_13 e
example : tests check_41c80db29a2b_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第三十二条（节选）　行道树形成的城市林荫道，由市、县（市）人民政府确认为绿色廊道，报同级人民代表大会常务委员会备案，并向社会公布。
明列事项的承办核对
-/
def check_bb090d543ca6_32 : Rule :=
  ⟨"行道树形成的城市林荫道", .matter, "市、县（市）人民政府确认为绿色廊道，报同级人民代表大会常务委员会备案，并向社会公布"⟩
theorem rule_bb090d543ca6_32 (e : Evidence) :
    review check_bb090d543ca6_32 e = .recorded ↔ e.scope check_bb090d543ca6_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bb090d543ca6_32 e = .yes ∧ e.office check_bb090d543ca6_32.handling = .yes ∧
      e.action check_bb090d543ca6_32.handling = .yes :=
  recorded_iff check_bb090d543ca6_32 e
example : tests check_bb090d543ca6_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
