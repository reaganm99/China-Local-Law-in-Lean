import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第十七条（节选）　传统建筑的所有权人或者使用权人自筹资金修缮传统建筑的，县（市）、区人民政府应当给予适当财政补助。
触发事实下的义务记录
-/
def check_de5ed7ab6582_17 : Rule :=
  ⟨"传统建筑的所有权人或者使用权人自筹资金修缮传统建筑的", "县（市）、区人民政府", "给予适当财政补助", .condition, .duty⟩
theorem rule_de5ed7ab6582_17 (e : Evidence) :
    review check_de5ed7ab6582_17 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_de5ed7ab6582_17.condition = .yes ∧
      e.sameSubject check_de5ed7ab6582_17.subject = .yes ∧ stageFact check_de5ed7ab6582_17 e = .yes ∧
      e.occurrence check_de5ed7ab6582_17.action = .yes :=
  positive_iff check_de5ed7ab6582_17 e
example : tests check_de5ed7ab6582_17 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
