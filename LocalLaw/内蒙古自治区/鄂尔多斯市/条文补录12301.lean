import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第十二条（节选）　不可移动文物未设有保护管理专门机构的，旗区人民政府文物行政部门应当为其选聘文物保护管理员，协助保护管理责任人开展不可移动文物调查、保护和巡查工作。
触发事实下的义务记录
-/
def check_d45f46b5e009_12 : Rule :=
  ⟨"不可移动文物未设有保护管理专门机构的", "旗区人民政府文物行政部门", "为其选聘文物保护管理员，协助保护管理责任人开展不可移动文物调查、保护和巡查工作", .condition, .duty⟩
theorem rule_d45f46b5e009_12 (e : Evidence) :
    review check_d45f46b5e009_12 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d45f46b5e009_12.condition = .yes ∧
      e.sameSubject check_d45f46b5e009_12.subject = .yes ∧ stageFact check_d45f46b5e009_12 e = .yes ∧
      e.occurrence check_d45f46b5e009_12.action = .yes :=
  positive_iff check_d45f46b5e009_12 e
example : tests check_d45f46b5e009_12 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
