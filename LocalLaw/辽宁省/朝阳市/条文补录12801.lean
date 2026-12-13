import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第五条（节选）　市人民代表大会常务委员会（以下简称常务委员会）可以就本条例第三条规定范围内的下列事项制定地方性法规：（一）为了执行法律、行政法规和辽宁省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的；（二）属于地方性事务需要作出规定的；（三）除《立法法》第八条规定的事项外，国家尚未制定法律、行政法规的；（四）其他应当由常务委员会作出规定的。
列举事项的分项归属
-/
def check_a4c7a87c16d3_5 : Rule :=
  ⟨"市人民代表大会常务委员会（以下简称常务委员会）可以就本条例第三条规定范围内的下列事项制定地方性法规：", .candidate, ["为了执行法律、行政法规和辽宁省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的", "属于地方性事务需要作出规定的", "除《立法法》第八条规定的事项外，国家尚未制定法律、行政法规的", "其他应当由常务委员会作出规定的"]⟩
theorem rule_a4c7a87c16d3_5 (e : Evidence) :
    confirmed check_a4c7a87c16d3_5 e = true ↔ e.sameCase = true ∧ e.common check_a4c7a87c16d3_5.head = .yes ∧
      (∃ s ∈ check_a4c7a87c16d3_5.items, matched check_a4c7a87c16d3_5 e s = true) ∧
      (requiresAll check_a4c7a87c16d3_5.mode = true → ∀ s ∈ check_a4c7a87c16d3_5.items, accounted check_a4c7a87c16d3_5 e s = true) :=
  confirmed_iff check_a4c7a87c16d3_5 e
set_option maxRecDepth 4096 in
example : tests check_a4c7a87c16d3_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
