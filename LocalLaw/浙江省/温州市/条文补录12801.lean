import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第十八条（节选）　全民阅读设施管理单位承担下列阅读设施使用和管理职责:(一)建立全民阅读设施管理制度和服务规范;(二)公示管理单位和场馆型全民阅读设施的服务项目、开放时间等阅读服务基本信息;(三)开展与全民阅读设施功能、特点相适应的阅读推广服务;(四)全民阅读设施安全管理;(五)法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_880459fb8959_18 : Rule :=
  ⟨"全民阅读设施管理单位承担下列阅读设施使用和管理职责:", .role, ["建立全民阅读设施管理制度和服务规范", "公示管理单位和场馆型全民阅读设施的服务项目、开放时间等阅读服务基本信息", "开展与全民阅读设施功能、特点相适应的阅读推广服务", "全民阅读设施安全管理", "法律、法规规定的其他职责"]⟩
theorem rule_880459fb8959_18 (e : Evidence) :
    confirmed check_880459fb8959_18 e = true ↔ e.sameCase = true ∧ e.common check_880459fb8959_18.head = .yes ∧
      (∃ s ∈ check_880459fb8959_18.items, matched check_880459fb8959_18 e s = true) ∧
      (requiresAll check_880459fb8959_18.mode = true → ∀ s ∈ check_880459fb8959_18.items, accounted check_880459fb8959_18 e s = true) :=
  confirmed_iff check_880459fb8959_18 e
set_option maxRecDepth 4096 in
example : tests check_880459fb8959_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第五十九条（节选）　下列费用不得从物业专项维修资金中列支：（一）依法应当由建设单位或者施工单位承担的共用部位、共用设施设备维修、更新和改造费用；（二）依法应当由相关专业经营单位承担的供水、供电、供气、供热、通信、有线电视等管线和设施设备的维修、养护费用；（三）因人为损坏及其他原因应当由当事人承担的修复费用；（四）根据物业服务合同应当由物业服务人承担的维修养护费用；（五）国家和省规定应当由有关单位和个人承担的费用。
列举禁令的行为命中
-/
def check_a02c5e47175c_59 : Rule :=
  ⟨"下列费用不得从物业专项维修资金中列支：", .prohibited, ["依法应当由建设单位或者施工单位承担的共用部位、共用设施设备维修、更新和改造费用", "依法应当由相关专业经营单位承担的供水、供电、供气、供热、通信、有线电视等管线和设施设备的维修、养护费用", "因人为损坏及其他原因应当由当事人承担的修复费用", "根据物业服务合同应当由物业服务人承担的维修养护费用", "国家和省规定应当由有关单位和个人承担的费用"]⟩
theorem rule_a02c5e47175c_59 (e : Evidence) :
    confirmed check_a02c5e47175c_59 e = true ↔ e.sameCase = true ∧ e.common check_a02c5e47175c_59.head = .yes ∧
      (∃ s ∈ check_a02c5e47175c_59.items, matched check_a02c5e47175c_59 e s = true) ∧
      (requiresAll check_a02c5e47175c_59.mode = true → ∀ s ∈ check_a02c5e47175c_59.items, accounted check_a02c5e47175c_59 e s = true) :=
  confirmed_iff check_a02c5e47175c_59 e
set_option maxRecDepth 4096 in
example : tests check_a02c5e47175c_59 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
