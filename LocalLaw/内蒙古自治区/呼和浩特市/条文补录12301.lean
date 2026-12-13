import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第十九条（节选）　抵押人死亡、依法被宣告死亡或者被宣告失踪时，其房地产合法继承人或者代管人应当继续履行原抵押合同。
办理场合下的义务记录
-/
def check_fc7e751185bc_19 : Rule :=
  ⟨"抵押人死亡、依法被宣告死亡或者被宣告失踪时", "其房地产合法继承人或者代管人", "继续履行原抵押合同", .during, .duty⟩
theorem rule_fc7e751185bc_19 (e : Evidence) :
    review check_fc7e751185bc_19 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_fc7e751185bc_19.condition = .yes ∧
      e.sameSubject check_fc7e751185bc_19.subject = .yes ∧ stageFact check_fc7e751185bc_19 e = .yes ∧
      e.occurrence check_fc7e751185bc_19.action = .yes :=
  positive_iff check_fc7e751185bc_19 e
example : tests check_fc7e751185bc_19 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第十一条（节选）　属于其他平台受理事项的，市接诉即办工作管理部门可以协助诉求人将诉求移交到相关平台。
触发事实下的可选路径记录
-/
def check_31938b23826a_11 : Rule :=
  ⟨"属于其他平台受理事项的", "市接诉即办工作管理部门", "协助诉求人将诉求移交到相关平台", .condition, .option⟩
theorem rule_31938b23826a_11 (e : Evidence) :
    review check_31938b23826a_11 e = .selected ↔ e.scope = .yes ∧ e.facts check_31938b23826a_11.condition = .yes ∧
      e.sameSubject check_31938b23826a_11.subject = .yes ∧ stageFact check_31938b23826a_11 e = .yes ∧
      e.occurrence check_31938b23826a_11.action = .yes :=
  positive_iff check_31938b23826a_11 e
example : tests check_31938b23826a_11 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
