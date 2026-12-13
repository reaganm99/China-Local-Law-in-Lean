import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第十二条（节选）　在确定为历史建筑之前，市、县（县级市）人民政府住房城乡建设主管部门应当会同同级文物主管部门征求公众和客家围龙屋所有权人、使用权人、管理人的意见，并组织专家论证。
前置时点下的义务记录
-/
def check_45641bf89798_12 : Rule :=
  ⟨"在确定为历史建筑之前", "市、县（县级市）人民政府住房城乡建设主管部门", "会同同级文物主管部门征求公众和客家围龙屋所有权人、使用权人、管理人的意见，并组织专家论证", .before, .duty⟩
theorem rule_45641bf89798_12 (e : Evidence) :
    review check_45641bf89798_12 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_45641bf89798_12.condition = .yes ∧
      e.sameSubject check_45641bf89798_12.subject = .yes ∧ stageFact check_45641bf89798_12 e = .yes ∧
      e.occurrence check_45641bf89798_12.action = .yes :=
  positive_iff check_45641bf89798_12 e
example : tests check_45641bf89798_12 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

end LocalLaw.Supplement
