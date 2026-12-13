import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第六条（节选）　古镇保护经费通过下列渠道筹集：（一）财政拨款；（二）社会捐赠；（三）景区（点）门票收入；（四）其他渠道筹集的款项。
连续编号分项核对·列举事项的分项归属
-/
def check_ce885d2d1320_6 : Rule :=
  ⟨"古镇保护经费通过下列渠道筹集：", .candidate, ["财政拨款", "社会捐赠", "景区（点）门票收入", "其他渠道筹集的款项"]⟩
theorem rule_ce885d2d1320_6 (e : Evidence) :
    confirmed check_ce885d2d1320_6 e = true ↔ e.sameCase = true ∧ e.common check_ce885d2d1320_6.head = .yes ∧
      (∃ s ∈ check_ce885d2d1320_6.items, matched check_ce885d2d1320_6 e s = true) ∧
      (requiresAll check_ce885d2d1320_6.mode = true → ∀ s ∈ check_ce885d2d1320_6.items, accounted check_ce885d2d1320_6 e s = true) :=
  confirmed_iff check_ce885d2d1320_6 e
set_option maxRecDepth 4096 in
example : tests check_ce885d2d1320_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
