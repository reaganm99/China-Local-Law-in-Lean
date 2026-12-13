import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第十二条（节选）　重点治理以下影响社区生活的不文明行为：（一）违法搭建、改建建筑物和构筑物；（二）在住宅小区，违反用电安全要求私拉电线和插座给车辆等充电；（三）在楼道等公共空间堆放杂物；（四）违反规定装修作业或者室内发出噪声，严重干扰他人生活。
列举事项的分项归属
-/
def check_7526da03158f_12 : Rule :=
  ⟨"重点治理以下影响社区生活的不文明行为：", .candidate, ["违法搭建、改建建筑物和构筑物", "在住宅小区，违反用电安全要求私拉电线和插座给车辆等充电", "在楼道等公共空间堆放杂物", "违反规定装修作业或者室内发出噪声，严重干扰他人生活"]⟩
theorem rule_7526da03158f_12 (e : Evidence) :
    confirmed check_7526da03158f_12 e = true ↔ e.sameCase = true ∧ e.common check_7526da03158f_12.head = .yes ∧
      (∃ s ∈ check_7526da03158f_12.items, matched check_7526da03158f_12 e s = true) ∧
      (requiresAll check_7526da03158f_12.mode = true → ∀ s ∈ check_7526da03158f_12.items, accounted check_7526da03158f_12 e s = true) :=
  confirmed_iff check_7526da03158f_12 e
set_option maxRecDepth 4096 in
example : tests check_7526da03158f_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第五十二条（节选）　下列费用不得从物业专项维修资金中列支：（一）依法应当由建设单位或者施工单位承担的住宅共用部位、共用设施设备维修、更新和改造费用；（二）依法应当由相关单位承担的供水、供电、供气、供热、通讯、有线电视等管线和设施设备的维修、养护费用；（三）应当由当事人承担的因人为损坏等原因造成的修复费用；（四）根据物业服务合同应当由物业服务人承担的维修养护费用；（五）国家和省规定应当由有关单位和个人承担的费用。
列举禁令的行为命中
-/
def check_515ba591fc22_52 : Rule :=
  ⟨"下列费用不得从物业专项维修资金中列支：", .prohibited, ["依法应当由建设单位或者施工单位承担的住宅共用部位、共用设施设备维修、更新和改造费用", "依法应当由相关单位承担的供水、供电、供气、供热、通讯、有线电视等管线和设施设备的维修、养护费用", "应当由当事人承担的因人为损坏等原因造成的修复费用", "根据物业服务合同应当由物业服务人承担的维修养护费用", "国家和省规定应当由有关单位和个人承担的费用"]⟩
theorem rule_515ba591fc22_52 (e : Evidence) :
    confirmed check_515ba591fc22_52 e = true ↔ e.sameCase = true ∧ e.common check_515ba591fc22_52.head = .yes ∧
      (∃ s ∈ check_515ba591fc22_52.items, matched check_515ba591fc22_52 e s = true) ∧
      (requiresAll check_515ba591fc22_52.mode = true → ∀ s ∈ check_515ba591fc22_52.items, accounted check_515ba591fc22_52 e s = true) :=
  confirmed_iff check_515ba591fc22_52 e
set_option maxRecDepth 4096 in
example : tests check_515ba591fc22_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
