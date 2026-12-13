import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第十四条（节选）　古树名木养护责任人不明确或者有异议的，由古树名木所在地县（市、区）人民政府古树名木主管部门确定养护责任人。
明示前提的承办核对
-/
def check_2933b2590f2b_14 : Rule :=
  ⟨"古树名木养护责任人不明确或者有异议的", .ifCase, "古树名木所在地县（市、区）人民政府古树名木主管部门确定养护责任人"⟩
theorem rule_2933b2590f2b_14 (e : Evidence) :
    review check_2933b2590f2b_14 e = .recorded ↔ e.scope check_2933b2590f2b_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2933b2590f2b_14 e = .yes ∧ e.office check_2933b2590f2b_14.handling = .yes ∧
      e.action check_2933b2590f2b_14.handling = .yes :=
  recorded_iff check_2933b2590f2b_14 e
example : tests check_2933b2590f2b_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第五十三条（节选）　旧住宅区的范围，由市、县（市、区）人民政府划定。
明列事项的承办核对
-/
def check_1d5ed61d42c6_53 : Rule :=
  ⟨"旧住宅区的范围", .matter, "市、县（市、区）人民政府划定"⟩
theorem rule_1d5ed61d42c6_53 (e : Evidence) :
    review check_1d5ed61d42c6_53 e = .recorded ↔ e.scope check_1d5ed61d42c6_53.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1d5ed61d42c6_53 e = .yes ∧ e.office check_1d5ed61d42c6_53.handling = .yes ∧
      e.action check_1d5ed61d42c6_53.handling = .yes :=
  recorded_iff check_1d5ed61d42c6_53 e
example : tests check_1d5ed61d42c6_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
