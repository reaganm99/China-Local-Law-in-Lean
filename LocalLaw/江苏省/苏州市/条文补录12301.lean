import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第二条（节选）　在本市行政区域内从事道路旅客运输（以下简称客运）、货物运输（以下简称货运）、运输辅助业经营活动，以及对其实施监督管理的，应当遵守本条例。
触发事实下的义务记录
-/
def check_03489d847355_2 : Rule :=
  ⟨"在本市行政区域内从事道路旅客运输（以下简称客运）、货物运输（以下简称货运）、运输辅助业经营活动，以及对其实施监督管理的", "", "遵守本条例", .condition, .duty⟩
theorem rule_03489d847355_2 (e : Evidence) :
    review check_03489d847355_2 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_03489d847355_2.condition = .yes ∧
      e.sameSubject check_03489d847355_2.subject = .yes ∧ stageFact check_03489d847355_2 e = .yes ∧
      e.occurrence check_03489d847355_2.action = .yes :=
  positive_iff check_03489d847355_2 e
example : tests check_03489d847355_2 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
