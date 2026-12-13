import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第五十二条（节选）　质询案的范围：（一）有关实施宪法、法律、行政法规和地方性法规方面的问题；（二）有关贯彻国家方针、政策方面的问题；（三）有关重大决策和工作方面的问题；（四）有关重大失职和渎职的问题；（五）其他需要质询的事项。
列举事项的分项归属
-/
def check_bbf407120c28_52 : Rule :=
  ⟨"质询案的范围：", .candidate, ["有关实施宪法、法律、行政法规和地方性法规方面的问题", "有关贯彻国家方针、政策方面的问题", "有关重大决策和工作方面的问题", "有关重大失职和渎职的问题", "其他需要质询的事项"]⟩
theorem rule_bbf407120c28_52 (e : Evidence) :
    confirmed check_bbf407120c28_52 e = true ↔ e.sameCase = true ∧ e.common check_bbf407120c28_52.head = .yes ∧
      (∃ s ∈ check_bbf407120c28_52.items, matched check_bbf407120c28_52 e s = true) ∧
      (requiresAll check_bbf407120c28_52.mode = true → ∀ s ∈ check_bbf407120c28_52.items, accounted check_bbf407120c28_52 e s = true) :=
  confirmed_iff check_bbf407120c28_52 e
set_option maxRecDepth 4096 in
example : tests check_bbf407120c28_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
