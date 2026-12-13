import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第六十六条（节选）　不属于职责范围的，应当移送有权处理的机关。
触发事实下的义务记录
-/
def check_e044c29a15fc_66 : Rule :=
  ⟨"不属于职责范围的", "", "移送有权处理的机关", .condition, .duty⟩
theorem rule_e044c29a15fc_66 (e : Evidence) :
    review check_e044c29a15fc_66 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_e044c29a15fc_66.condition = .yes ∧
      e.sameSubject check_e044c29a15fc_66.subject = .yes ∧ stageFact check_e044c29a15fc_66 e = .yes ∧
      e.occurrence check_e044c29a15fc_66.action = .yes :=
  positive_iff check_e044c29a15fc_66 e
example : tests check_e044c29a15fc_66 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
