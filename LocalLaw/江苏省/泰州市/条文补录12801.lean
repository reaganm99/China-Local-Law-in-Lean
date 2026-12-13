import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第五十六条（节选）　下列费用不得从住宅专项维修资金中列支：（一）依法应当由建设单位或者施工单位承担的住宅物业共有部分的维修、更新和改造费用；（二）依法应当由相关专业经营单位承担的维修、养护费用；（三）应当由当事人承担的因人为损坏住宅物业共有部分所需的修复费用；（四）根据物业服务合同约定应当由物业服务人承担的维修、养护费用；（五）依法不得列支的其他费用。
列举禁令的行为命中
-/
def check_c919c7221288_56 : Rule :=
  ⟨"下列费用不得从住宅专项维修资金中列支：", .prohibited, ["依法应当由建设单位或者施工单位承担的住宅物业共有部分的维修、更新和改造费用", "依法应当由相关专业经营单位承担的维修、养护费用", "应当由当事人承担的因人为损坏住宅物业共有部分所需的修复费用", "根据物业服务合同约定应当由物业服务人承担的维修、养护费用", "依法不得列支的其他费用"]⟩
theorem rule_c919c7221288_56 (e : Evidence) :
    confirmed check_c919c7221288_56 e = true ↔ e.sameCase = true ∧ e.common check_c919c7221288_56.head = .yes ∧
      (∃ s ∈ check_c919c7221288_56.items, matched check_c919c7221288_56 e s = true) ∧
      (requiresAll check_c919c7221288_56.mode = true → ∀ s ∈ check_c919c7221288_56.items, accounted check_c919c7221288_56 e s = true) :=
  confirmed_iff check_c919c7221288_56 e
set_option maxRecDepth 4096 in
example : tests check_c919c7221288_56 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
