import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第十六条（节选）　确需设置临时农贸市场的，由乡（镇）以上人民政府在不影响安全、交通、市容环境等情况下依法设置。
明示前提的承办核对
-/
def check_7783ed141a44_16 : Rule :=
  ⟨"确需设置临时农贸市场的", .ifCase, "乡（镇）以上人民政府在不影响安全、交通、市容环境等情况下依法设置"⟩
theorem rule_7783ed141a44_16 (e : Evidence) :
    review check_7783ed141a44_16 e = .recorded ↔ e.scope check_7783ed141a44_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7783ed141a44_16 e = .yes ∧ e.office check_7783ed141a44_16.handling = .yes ∧
      e.action check_7783ed141a44_16.handling = .yes :=
  recorded_iff check_7783ed141a44_16 e
example : tests check_7783ed141a44_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第二十条（节选）　本条例施行前的无市场开办者管理服务的农贸市场，由乡（镇）以上人民政府确定相关单位履行市场开办者责任。
明列事项的承办核对
-/
def check_7783ed141a44_20 : Rule :=
  ⟨"本条例施行前的无市场开办者管理服务的农贸市场", .matter, "乡（镇）以上人民政府确定相关单位履行市场开办者责任"⟩
theorem rule_7783ed141a44_20 (e : Evidence) :
    review check_7783ed141a44_20 e = .recorded ↔ e.scope check_7783ed141a44_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7783ed141a44_20 e = .yes ∧ e.office check_7783ed141a44_20.handling = .yes ∧
      e.action check_7783ed141a44_20.handling = .yes :=
  recorded_iff check_7783ed141a44_20 e
example : tests check_7783ed141a44_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第五条（节选）　村级河湖长的人数，由乡、镇人民政府或者街道办事处根据实际情况提出，报县级人民政府批准。
明列事项的承办核对
-/
def check_5ac08cec1af6_5 : Rule :=
  ⟨"村级河湖长的人数", .matter, "乡、镇人民政府或者街道办事处根据实际情况提出，报县级人民政府批准"⟩
theorem rule_5ac08cec1af6_5 (e : Evidence) :
    review check_5ac08cec1af6_5 e = .recorded ↔ e.scope check_5ac08cec1af6_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5ac08cec1af6_5 e = .yes ∧ e.office check_5ac08cec1af6_5.handling = .yes ∧
      e.action check_5ac08cec1af6_5.handling = .yes :=
  recorded_iff check_5ac08cec1af6_5 e
example : tests check_5ac08cec1af6_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
