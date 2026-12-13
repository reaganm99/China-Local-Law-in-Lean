import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第二十一条（节选）　所有权人或者使用权人不具备修缮能力的，所在地人民政府应当给予帮助。
触发事实下的义务记录
-/
def check_d2cb3a6c9dc7_21 : Rule :=
  ⟨"所有权人或者使用权人不具备修缮能力的", "所在地人民政府", "给予帮助", .condition, .duty⟩
theorem rule_d2cb3a6c9dc7_21 (e : Evidence) :
    review check_d2cb3a6c9dc7_21 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d2cb3a6c9dc7_21.condition = .yes ∧
      e.sameSubject check_d2cb3a6c9dc7_21.subject = .yes ∧ stageFact check_d2cb3a6c9dc7_21 e = .yes ∧
      e.occurrence check_d2cb3a6c9dc7_21.action = .yes :=
  positive_iff check_d2cb3a6c9dc7_21 e
example : tests check_d2cb3a6c9dc7_21 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
