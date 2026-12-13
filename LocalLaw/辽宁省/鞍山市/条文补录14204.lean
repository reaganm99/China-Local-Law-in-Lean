import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第六十四条（节选）　对情节轻微，未造成损失或者不良影响，积极配合调查，并能够主动纠正错误的，可以从轻或者免予处理。
触发事实下的可选路径记录
-/
def check_0935029951d5_64 : Rule :=
  ⟨"对情节轻微，未造成损失或者不良影响，积极配合调查，并能够主动纠正错误的", "", "从轻或者免予处理", .condition, .option⟩
theorem rule_0935029951d5_64 (e : Evidence) :
    review check_0935029951d5_64 e = .selected ↔ e.scope = .yes ∧ e.facts check_0935029951d5_64.condition = .yes ∧
      e.sameSubject check_0935029951d5_64.subject = .yes ∧ stageFact check_0935029951d5_64 e = .yes ∧
      e.occurrence check_0935029951d5_64.action = .yes :=
  positive_iff check_0935029951d5_64 e
example : tests check_0935029951d5_64 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
