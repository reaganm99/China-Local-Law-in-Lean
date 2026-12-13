import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第三十二条（节选）　社会力量投入资金对国有历史建筑进行维护修缮的，可以依法在不改变所有权的前提下，给予个人或者单位一定年限的历史建筑使用权。
触发事实下的可选路径记录
-/
def check_08d775fd3901_32 : Rule :=
  ⟨"社会力量投入资金对国有历史建筑进行维护修缮的", "", "依法在不改变所有权的前提下，给予个人或者单位一定年限的历史建筑使用权", .condition, .option⟩
theorem rule_08d775fd3901_32 (e : Evidence) :
    review check_08d775fd3901_32 e = .selected ↔ e.scope = .yes ∧ e.facts check_08d775fd3901_32.condition = .yes ∧
      e.sameSubject check_08d775fd3901_32.subject = .yes ∧ stageFact check_08d775fd3901_32 e = .yes ∧
      e.occurrence check_08d775fd3901_32.action = .yes :=
  positive_iff check_08d775fd3901_32 e
example : tests check_08d775fd3901_32 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
