import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第十九条（节选）　二级保护山体除下列项目外，禁止其他侵占、破坏山体的行为：（一）本条例第十八条规定可以建设的项目；（二）市人民政府依法批准的其他项目。
连续编号分项核对·列举事项的分项归属
-/
def check_0970d1bafc92_19 : Rule :=
  ⟨"二级保护山体除下列项目外，禁止其他侵占、破坏山体的行为：", .candidate, ["本条例第十八条规定可以建设的项目", "市人民政府依法批准的其他项目"]⟩
theorem rule_0970d1bafc92_19 (e : Evidence) :
    confirmed check_0970d1bafc92_19 e = true ↔ e.sameCase = true ∧ e.common check_0970d1bafc92_19.head = .yes ∧
      (∃ s ∈ check_0970d1bafc92_19.items, matched check_0970d1bafc92_19 e s = true) ∧
      (requiresAll check_0970d1bafc92_19.mode = true → ∀ s ∈ check_0970d1bafc92_19.items, accounted check_0970d1bafc92_19 e s = true) :=
  confirmed_iff check_0970d1bafc92_19 e
set_option maxRecDepth 4096 in
example : tests check_0970d1bafc92_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
