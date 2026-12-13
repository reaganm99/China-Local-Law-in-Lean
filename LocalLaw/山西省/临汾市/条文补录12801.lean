import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第十九条（节选）　主席团常务主席会议处理下列事项：（一）对属于主席团职权范围内的事项向主席团提出建议，并对会议日程作必要调整；（二）召开各代表团团长会议，听取各代表团对各项议案和其他事项的审议意见，或者就有关议案的重大问题进行讨论，还可以就重大问题召集代表团推选的代表进行讨论，并将讨论的情况和建议向主席团报告；（三）向主席团提出建议，召开全体会议就议案和有关报告进行大会发言；（四）根据主席团的授权，处理主席团职权范围内的其他事项。
列举事项的分项归属
-/
def check_b6a7b4277352_19 : Rule :=
  ⟨"主席团常务主席会议处理下列事项：", .candidate, ["对属于主席团职权范围内的事项向主席团提出建议，并对会议日程作必要调整", "召开各代表团团长会议，听取各代表团对各项议案和其他事项的审议意见，或者就有关议案的重大问题进行讨论，还可以就重大问题召集代表团推选的代表进行讨论，并将讨论的情况和建议向主席团报告", "向主席团提出建议，召开全体会议就议案和有关报告进行大会发言", "根据主席团的授权，处理主席团职权范围内的其他事项"]⟩
theorem rule_b6a7b4277352_19 (e : Evidence) :
    confirmed check_b6a7b4277352_19 e = true ↔ e.sameCase = true ∧ e.common check_b6a7b4277352_19.head = .yes ∧
      (∃ s ∈ check_b6a7b4277352_19.items, matched check_b6a7b4277352_19 e s = true) ∧
      (requiresAll check_b6a7b4277352_19.mode = true → ∀ s ∈ check_b6a7b4277352_19.items, accounted check_b6a7b4277352_19 e s = true) :=
  confirmed_iff check_b6a7b4277352_19 e
set_option maxRecDepth 4096 in
example : tests check_b6a7b4277352_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
