import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第七条（节选）　居（村）民委员会协助做好下列居家养老服务工作：（一）建立居家老年人信息档案，宣传居家养老服务政策，提供居家养老服务信息；（二）组织定期巡访独居、高龄、特殊困难老年人；（三）组织开展适合老年人的群众性文化、体育、娱乐等活动；（四）对互助式养老给予指导和帮助；（五）将孝老敬老纳入社区居民公约、村规民约，引导居（村）民依法履行赡养、扶养义务，调解居家养老纠纷；（六）职责范围内的其他居家养老服务工作。
列举事项的分项归属
-/
def check_aa3aadd37932_7 : Rule :=
  ⟨"居（村）民委员会协助做好下列居家养老服务工作：", .candidate, ["建立居家老年人信息档案，宣传居家养老服务政策，提供居家养老服务信息", "组织定期巡访独居、高龄、特殊困难老年人", "组织开展适合老年人的群众性文化、体育、娱乐等活动", "对互助式养老给予指导和帮助", "将孝老敬老纳入社区居民公约、村规民约，引导居（村）民依法履行赡养、扶养义务，调解居家养老纠纷", "职责范围内的其他居家养老服务工作"]⟩
theorem rule_aa3aadd37932_7 (e : Evidence) :
    confirmed check_aa3aadd37932_7 e = true ↔ e.sameCase = true ∧ e.common check_aa3aadd37932_7.head = .yes ∧
      (∃ s ∈ check_aa3aadd37932_7.items, matched check_aa3aadd37932_7 e s = true) ∧
      (requiresAll check_aa3aadd37932_7.mode = true → ∀ s ∈ check_aa3aadd37932_7.items, accounted check_aa3aadd37932_7 e s = true) :=
  confirmed_iff check_aa3aadd37932_7 e
set_option maxRecDepth 4096 in
example : tests check_aa3aadd37932_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
