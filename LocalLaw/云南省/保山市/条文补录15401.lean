import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第三十条（节选）　卫生健康部门应当完善基层医疗卫生服务网络，指导、督促和支持基层医疗卫生机构为老年人提供下列服务：（一）建立和完善老年人健康档案，提供相关健康医疗服务；（二）建立和完善家庭医生签约制度；（三）通过远程医疗会诊等方式为老年人提供延伸性医疗服务和康复保健服务；（四）老年人中医药健康指导及服务；（五）国家、省规定的其他公共卫生服务。
连续编号分项核对·列举事项的分项归属
-/
def check_a71f237d9f2d_30 : Rule :=
  ⟨"卫生健康部门应当完善基层医疗卫生服务网络，指导、督促和支持基层医疗卫生机构为老年人提供下列服务：", .candidate, ["建立和完善老年人健康档案，提供相关健康医疗服务", "建立和完善家庭医生签约制度", "通过远程医疗会诊等方式为老年人提供延伸性医疗服务和康复保健服务", "老年人中医药健康指导及服务", "国家、省规定的其他公共卫生服务"]⟩
theorem rule_a71f237d9f2d_30 (e : Evidence) :
    confirmed check_a71f237d9f2d_30 e = true ↔ e.sameCase = true ∧ e.common check_a71f237d9f2d_30.head = .yes ∧
      (∃ s ∈ check_a71f237d9f2d_30.items, matched check_a71f237d9f2d_30 e s = true) ∧
      (requiresAll check_a71f237d9f2d_30.mode = true → ∀ s ∈ check_a71f237d9f2d_30.items, accounted check_a71f237d9f2d_30 e s = true) :=
  confirmed_iff check_a71f237d9f2d_30 e
set_option maxRecDepth 4096 in
example : tests check_a71f237d9f2d_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
