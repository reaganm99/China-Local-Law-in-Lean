import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第十三条（节选）　对造成公路及公路设施损坏的,修建单位应当按照损坏程度给予补偿。
触发事实下的义务记录
-/
def check_f40cfcc2e551_13 : Rule :=
  ⟨"对造成公路及公路设施损坏的", "修建单位", "按照损坏程度给予补偿", .condition, .duty⟩
theorem rule_f40cfcc2e551_13 (e : Evidence) :
    review check_f40cfcc2e551_13 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_f40cfcc2e551_13.condition = .yes ∧
      e.sameSubject check_f40cfcc2e551_13.subject = .yes ∧ stageFact check_f40cfcc2e551_13 e = .yes ∧
      e.occurrence check_f40cfcc2e551_13.action = .yes :=
  positive_iff check_f40cfcc2e551_13 e
example : tests check_f40cfcc2e551_13 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
