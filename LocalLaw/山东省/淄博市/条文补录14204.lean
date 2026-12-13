import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第二十九条（节选）　国土绿化资金实行多渠道筹集,主要包括:（一）林地所有权人或者使用权人的绿化建设投资;（二）各级人民政府的绿化投资;（三）依法收取的育林费和森林植被恢复费;（四）社会捐款;（五）其他绿化资金。
列举事项的分项归属
-/
def check_4eb250060ce2_29 : Rule :=
  ⟨"国土绿化资金实行多渠道筹集,主要包括:", .candidate, ["林地所有权人或者使用权人的绿化建设投资", "各级人民政府的绿化投资", "依法收取的育林费和森林植被恢复费", "社会捐款", "其他绿化资金"]⟩
theorem rule_4eb250060ce2_29 (e : Evidence) :
    confirmed check_4eb250060ce2_29 e = true ↔ e.sameCase = true ∧ e.common check_4eb250060ce2_29.head = .yes ∧
      (∃ s ∈ check_4eb250060ce2_29.items, matched check_4eb250060ce2_29 e s = true) ∧
      (requiresAll check_4eb250060ce2_29.mode = true → ∀ s ∈ check_4eb250060ce2_29.items, accounted check_4eb250060ce2_29 e s = true) :=
  confirmed_iff check_4eb250060ce2_29 e
set_option maxRecDepth 4096 in
example : tests check_4eb250060ce2_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
