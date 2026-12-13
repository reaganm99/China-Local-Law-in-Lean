import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第十九条（节选）　传统建筑的所有权人、使用权人自筹资金修缮传统建筑的，区（县级市）人民政府可以给予资金补助。
触发事实下的可选路径记录
-/
def check_820066c043cf_19 : Rule :=
  ⟨"传统建筑的所有权人、使用权人自筹资金修缮传统建筑的", "区（县级市）人民政府", "给予资金补助", .condition, .option⟩
theorem rule_820066c043cf_19 (e : Evidence) :
    review check_820066c043cf_19 e = .selected ↔ e.scope = .yes ∧ e.facts check_820066c043cf_19.condition = .yes ∧
      e.sameSubject check_820066c043cf_19.subject = .yes ∧ stageFact check_820066c043cf_19 e = .yes ∧
      e.occurrence check_820066c043cf_19.action = .yes :=
  positive_iff check_820066c043cf_19 e
example : tests check_820066c043cf_19 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
