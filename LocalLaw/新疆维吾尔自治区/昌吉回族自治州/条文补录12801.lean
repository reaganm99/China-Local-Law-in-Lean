import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第二十条（节选）　主席团常务主席的职责：（一）召集并主持主席团会议；（二）对属于主席团职权范围内的事项向主席团提出建议；（三）根据会议进展情况对会议日程安排进行必要的调整；（四）召开代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告；（五）根据主席团的授权，处理主席团职责范围内的其他事项。
职责清单中适用项目的记录
-/
def check_6c7a4130b23d_20 : Rule :=
  ⟨"主席团常务主席的职责：", .role, ["召集并主持主席团会议", "对属于主席团职权范围内的事项向主席团提出建议", "根据会议进展情况对会议日程安排进行必要的调整", "召开代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告", "根据主席团的授权，处理主席团职责范围内的其他事项"]⟩
theorem rule_6c7a4130b23d_20 (e : Evidence) :
    confirmed check_6c7a4130b23d_20 e = true ↔ e.sameCase = true ∧ e.common check_6c7a4130b23d_20.head = .yes ∧
      (∃ s ∈ check_6c7a4130b23d_20.items, matched check_6c7a4130b23d_20 e s = true) ∧
      (requiresAll check_6c7a4130b23d_20.mode = true → ∀ s ∈ check_6c7a4130b23d_20.items, accounted check_6c7a4130b23d_20 e s = true) :=
  confirmed_iff check_6c7a4130b23d_20 e
set_option maxRecDepth 4096 in
example : tests check_6c7a4130b23d_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
