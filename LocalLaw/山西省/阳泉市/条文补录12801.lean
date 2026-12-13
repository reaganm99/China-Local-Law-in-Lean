import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第二十四条（节选）　禁止从住宅专项维修资金中列支下列费用：（一）应当由建设单位或者施工单位承担的住宅共用部位、共用设施设备维修和更新、改造费用；（二）应当由相关单位承担的供水、供电、供气、供热、通讯、有线电视等管线和设施设备的维修、养护费用；（三）根据物业服务合同约定，应当由物业服务企业承担的住宅共用部位、共用设施设备的维修和养护费用；（四）应当由当事人承担的因人为损坏住宅共用部位、共用设施设备所需的修复费用；（五）房屋买卖合同中约定由单个或者部分业主专属的露台、庭院等部位和设施设备的维修和更新、改造费用；（六）新增、新建配套设施、设备所需的费用；（七）住宅专项维修资金管理机构和物业服务企业、业主委员会的管理工作经费。
列举禁令的行为命中
-/
def check_28d1f0f418bf_24 : Rule :=
  ⟨"禁止从住宅专项维修资金中列支下列费用：", .prohibited, ["应当由建设单位或者施工单位承担的住宅共用部位、共用设施设备维修和更新、改造费用", "应当由相关单位承担的供水、供电、供气、供热、通讯、有线电视等管线和设施设备的维修、养护费用", "根据物业服务合同约定，应当由物业服务企业承担的住宅共用部位、共用设施设备的维修和养护费用", "应当由当事人承担的因人为损坏住宅共用部位、共用设施设备所需的修复费用", "房屋买卖合同中约定由单个或者部分业主专属的露台、庭院等部位和设施设备的维修和更新、改造费用", "新增、新建配套设施、设备所需的费用", "住宅专项维修资金管理机构和物业服务企业、业主委员会的管理工作经费"]⟩
theorem rule_28d1f0f418bf_24 (e : Evidence) :
    confirmed check_28d1f0f418bf_24 e = true ↔ e.sameCase = true ∧ e.common check_28d1f0f418bf_24.head = .yes ∧
      (∃ s ∈ check_28d1f0f418bf_24.items, matched check_28d1f0f418bf_24 e s = true) ∧
      (requiresAll check_28d1f0f418bf_24.mode = true → ∀ s ∈ check_28d1f0f418bf_24.items, accounted check_28d1f0f418bf_24 e s = true) :=
  confirmed_iff check_28d1f0f418bf_24 e
set_option maxRecDepth 4096 in
example : tests check_28d1f0f418bf_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
