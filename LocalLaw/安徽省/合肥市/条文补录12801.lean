import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第十三条（节选）　预算草案的初审内容：（一）预算编制的指导思想、方针、原则；（二）预算收支平衡情况；（三）预算收支规模与经济、社会发展实际相适应的情况；（四）本级预算收入和支出；（五）上一年度结余用于本年度安排的支出；（六）上级返还或者补助的收入和返还或者补助下级的支出；（七）上解上级的支出和下级上解的收入；（八）预备费和预算周转金设置的合法性；（九）编制程序的合法性；（十）为实现预算拟采取措施的合法性、可行性；（十一）需要初审的其他内容。
列举事项的分项归属
-/
def check_b0a200cd1d0b_13 : Rule :=
  ⟨"预算草案的初审内容：", .candidate, ["预算编制的指导思想、方针、原则", "预算收支平衡情况", "预算收支规模与经济、社会发展实际相适应的情况", "本级预算收入和支出", "上一年度结余用于本年度安排的支出", "上级返还或者补助的收入和返还或者补助下级的支出", "上解上级的支出和下级上解的收入", "预备费和预算周转金设置的合法性", "编制程序的合法性", "为实现预算拟采取措施的合法性、可行性", "需要初审的其他内容"]⟩
theorem rule_b0a200cd1d0b_13 (e : Evidence) :
    confirmed check_b0a200cd1d0b_13 e = true ↔ e.sameCase = true ∧ e.common check_b0a200cd1d0b_13.head = .yes ∧
      (∃ s ∈ check_b0a200cd1d0b_13.items, matched check_b0a200cd1d0b_13 e s = true) ∧
      (requiresAll check_b0a200cd1d0b_13.mode = true → ∀ s ∈ check_b0a200cd1d0b_13.items, accounted check_b0a200cd1d0b_13 e s = true) :=
  confirmed_iff check_b0a200cd1d0b_13 e
set_option maxRecDepth 4096 in
example : tests check_b0a200cd1d0b_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
