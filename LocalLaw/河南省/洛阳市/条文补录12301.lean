import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第二十九条（节选）　对财政性资金资助的探索性强、风险性高的科学技术项目，原始记录证明承担项目的单位和个人已经履行了勤勉尽责义务仍不能完成的，经科学技术行政部门组织专家评审后，项目可以终止，承担该项目的单位或者个人继续申请利用财政性资金的科技项目不受影响。
后续时点下的可选路径记录
-/
def check_9bd25fc7e989_29 : Rule :=
  ⟨"对财政性资金资助的探索性强、风险性高的科学技术项目，原始记录证明承担项目的单位和个人已经履行了勤勉尽责义务仍不能完成的，经科学技术行政部门组织专家评审后", "项目", "终止，承担该项目的单位或者个人继续申请利用财政性资金的科技项目不受影响", .after, .option⟩
theorem rule_9bd25fc7e989_29 (e : Evidence) :
    review check_9bd25fc7e989_29 e = .selected ↔ e.scope = .yes ∧ e.facts check_9bd25fc7e989_29.condition = .yes ∧
      e.sameSubject check_9bd25fc7e989_29.subject = .yes ∧ stageFact check_9bd25fc7e989_29 e = .yes ∧
      e.occurrence check_9bd25fc7e989_29.action = .yes :=
  positive_iff check_9bd25fc7e989_29 e
example : tests check_9bd25fc7e989_29 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .otherStage, .selected] := by rfl

end LocalLaw.Supplement
