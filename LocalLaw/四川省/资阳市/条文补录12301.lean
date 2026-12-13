import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第十条（节选）　村级河湖长不履行职责或者履行职责不当的，乡、镇人民政府或者街道办事处可以按照约定和程序终止其职责，并另行选用。
触发事实下的可选路径记录
-/
def check_5ac08cec1af6_10 : Rule :=
  ⟨"村级河湖长不履行职责或者履行职责不当的", "乡、镇人民政府或者街道办事处", "按照约定和程序终止其职责，并另行选用", .condition, .option⟩
theorem rule_5ac08cec1af6_10 (e : Evidence) :
    review check_5ac08cec1af6_10 e = .selected ↔ e.scope = .yes ∧ e.facts check_5ac08cec1af6_10.condition = .yes ∧
      e.sameSubject check_5ac08cec1af6_10.subject = .yes ∧ stageFact check_5ac08cec1af6_10 e = .yes ∧
      e.occurrence check_5ac08cec1af6_10.action = .yes :=
  positive_iff check_5ac08cec1af6_10 e
example : tests check_5ac08cec1af6_10 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
