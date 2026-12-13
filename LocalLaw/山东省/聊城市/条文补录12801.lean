import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第五十条（节选）　下列费用不得从专项维修资金中列支：（一）依法应当由建设单位或者施工单位承担的物业共用部位、共用设施设备维修、更新和改造费用；（二）依法应当由相关专业性服务组织承担的供水、供电、供气、供热、通讯、有线电视、宽带数据传输等设施设备和相关管线的维修、养护费用；（三）依法应当由侵权人承担的人为损坏物业共用部位、共用设施设备所需的修复费用；（四）根据物业服务合同约定，应当由物业服务人承担的物业共用部位、共用设施设备的维修和养护费用。
列举禁令的行为命中
-/
def check_1d5ed61d42c6_50 : Rule :=
  ⟨"下列费用不得从专项维修资金中列支：", .prohibited, ["依法应当由建设单位或者施工单位承担的物业共用部位、共用设施设备维修、更新和改造费用", "依法应当由相关专业性服务组织承担的供水、供电、供气、供热、通讯、有线电视、宽带数据传输等设施设备和相关管线的维修、养护费用", "依法应当由侵权人承担的人为损坏物业共用部位、共用设施设备所需的修复费用", "根据物业服务合同约定，应当由物业服务人承担的物业共用部位、共用设施设备的维修和养护费用"]⟩
theorem rule_1d5ed61d42c6_50 (e : Evidence) :
    confirmed check_1d5ed61d42c6_50 e = true ↔ e.sameCase = true ∧ e.common check_1d5ed61d42c6_50.head = .yes ∧
      (∃ s ∈ check_1d5ed61d42c6_50.items, matched check_1d5ed61d42c6_50 e s = true) ∧
      (requiresAll check_1d5ed61d42c6_50.mode = true → ∀ s ∈ check_1d5ed61d42c6_50.items, accounted check_1d5ed61d42c6_50 e s = true) :=
  confirmed_iff check_1d5ed61d42c6_50 e
set_option maxRecDepth 4096 in
example : tests check_1d5ed61d42c6_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
