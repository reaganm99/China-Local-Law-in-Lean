import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第十六条（节选）　节能监察人员与被监察单位存在利害关系，可能影响公正监察的，应当回避。
触发事实下的义务记录
-/
def check_91690f3dd64b_16 : Rule :=
  ⟨"节能监察人员与被监察单位存在利害关系，可能影响公正监察的", "", "回避", .condition, .duty⟩
theorem rule_91690f3dd64b_16 (e : Evidence) :
    review check_91690f3dd64b_16 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_91690f3dd64b_16.condition = .yes ∧
      e.sameSubject check_91690f3dd64b_16.subject = .yes ∧ stageFact check_91690f3dd64b_16 e = .yes ∧
      e.occurrence check_91690f3dd64b_16.action = .yes :=
  positive_iff check_91690f3dd64b_16 e
example : tests check_91690f3dd64b_16 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
