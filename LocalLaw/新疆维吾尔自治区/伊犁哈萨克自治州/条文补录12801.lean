import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第十四条（节选）　主席团常务主席负责下列事项：（一）召集并主持主席团会议；（二）对会议日程安排作必要调整；（三）就拟提请主席团审议的事项，听取大会秘书处和有关委员会的报告，向主席团提出建议；（四）召开代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告；（五）就重大的专门性问题召集代表团推选的有关代表进行讨论，确定自治州“一府一委两院”及其相关部门负责人参加会议，报告情况，回答问题，并将讨论的情况和意见向主席团报告；（六）其他需要由主席团常务主席决定的事项。
列举事项的分项归属
-/
def check_e565cc57b887_14 : Rule :=
  ⟨"主席团常务主席负责下列事项：", .candidate, ["召集并主持主席团会议", "对会议日程安排作必要调整", "就拟提请主席团审议的事项，听取大会秘书处和有关委员会的报告，向主席团提出建议", "召开代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告", "就重大的专门性问题召集代表团推选的有关代表进行讨论，确定自治州“一府一委两院”及其相关部门负责人参加会议，报告情况，回答问题，并将讨论的情况和意见向主席团报告", "其他需要由主席团常务主席决定的事项"]⟩
theorem rule_e565cc57b887_14 (e : Evidence) :
    confirmed check_e565cc57b887_14 e = true ↔ e.sameCase = true ∧ e.common check_e565cc57b887_14.head = .yes ∧
      (∃ s ∈ check_e565cc57b887_14.items, matched check_e565cc57b887_14 e s = true) ∧
      (requiresAll check_e565cc57b887_14.mode = true → ∀ s ∈ check_e565cc57b887_14.items, accounted check_e565cc57b887_14 e s = true) :=
  confirmed_iff check_e565cc57b887_14 e
set_option maxRecDepth 4096 in
example : tests check_e565cc57b887_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
