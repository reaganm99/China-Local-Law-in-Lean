import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第十七条（节选）　卫生健康部门应当完善基层医疗卫生服务网络，指导督促基层医疗卫生机构为居家老年人提供下列服务:（一）建立健康档案，提供健康咨询、康复护理、药事指导等基本医疗服务；（二）开展家庭医生签约服务，为患有常见病、慢性病的老年人开展基本医疗、双向转诊和个性化防治服务；（三）支持有条件的医疗卫生机构为居家失能、失智、慢性病、高龄、残疾等行动不便或者确有困难的老年人提供家庭病床、上门巡诊等居家医疗服务，可以适当收取上门服务费；（四）为老年人就医提供方便和优先优惠服务，通过开设专用窗口或者快速通道、提供导医服务等方式，为老年人挂号、就诊、转诊等提供便利条件。
连续编号分项核对·列举事项的分项归属
-/
def check_422c45febc0c_17 : Rule :=
  ⟨"卫生健康部门应当完善基层医疗卫生服务网络，指导督促基层医疗卫生机构为居家老年人提供下列服务:", .candidate, ["建立健康档案，提供健康咨询、康复护理、药事指导等基本医疗服务", "开展家庭医生签约服务，为患有常见病、慢性病的老年人开展基本医疗、双向转诊和个性化防治服务", "支持有条件的医疗卫生机构为居家失能、失智、慢性病、高龄、残疾等行动不便或者确有困难的老年人提供家庭病床、上门巡诊等居家医疗服务，可以适当收取上门服务费", "为老年人就医提供方便和优先优惠服务，通过开设专用窗口或者快速通道、提供导医服务等方式，为老年人挂号、就诊、转诊等提供便利条件"]⟩
theorem rule_422c45febc0c_17 (e : Evidence) :
    confirmed check_422c45febc0c_17 e = true ↔ e.sameCase = true ∧ e.common check_422c45febc0c_17.head = .yes ∧
      (∃ s ∈ check_422c45febc0c_17.items, matched check_422c45febc0c_17 e s = true) ∧
      (requiresAll check_422c45febc0c_17.mode = true → ∀ s ∈ check_422c45febc0c_17.items, accounted check_422c45febc0c_17 e s = true) :=
  confirmed_iff check_422c45febc0c_17 e
set_option maxRecDepth 4096 in
example : tests check_422c45febc0c_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
