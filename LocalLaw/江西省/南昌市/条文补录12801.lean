import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第十一条（节选）　工会劳动法律监督员职责为：（一）宣传劳动法律、法规、规章和政策；（二）接受工会劳动法律监督委员会或者基层工会的委派，对用人单位违反劳动法律、法规和规章的情况进行调查，并提出处理意见和建议；（三）对用人单位违反劳动法律、法规和规章行为，向工会劳动法律监督委员会或者基层工会报告。
职责清单中适用项目的记录
-/
def check_e02a24ca1f51_11 : Rule :=
  ⟨"工会劳动法律监督员职责为：", .role, ["宣传劳动法律、法规、规章和政策", "接受工会劳动法律监督委员会或者基层工会的委派，对用人单位违反劳动法律、法规和规章的情况进行调查，并提出处理意见和建议", "对用人单位违反劳动法律、法规和规章行为，向工会劳动法律监督委员会或者基层工会报告"]⟩
theorem rule_e02a24ca1f51_11 (e : Evidence) :
    confirmed check_e02a24ca1f51_11 e = true ↔ e.sameCase = true ∧ e.common check_e02a24ca1f51_11.head = .yes ∧
      (∃ s ∈ check_e02a24ca1f51_11.items, matched check_e02a24ca1f51_11 e s = true) ∧
      (requiresAll check_e02a24ca1f51_11.mode = true → ∀ s ∈ check_e02a24ca1f51_11.items, accounted check_e02a24ca1f51_11 e s = true) :=
  confirmed_iff check_e02a24ca1f51_11 e
set_option maxRecDepth 4096 in
example : tests check_e02a24ca1f51_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
