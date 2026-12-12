import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第三十四条（节选）　税务、社保、医保、住房公积金等部门和机构在确保信息安全的前提下，应当为市场主体缴纳税费提供下列便利措施：（一）推动社保、医保、住房公积金等税费合并申报及缴纳，减少市场主体缴纳次数和办理时间；（二）大力推进税费事项网上办、掌上办，拓展非接触式办税缴费服务；（三）简化增值税等税收优惠政策申报程序，在法定要求外原则上不再设置流转环节；（四）充分运用信息化手段，及时对市场主体进行纳税提醒和风险提示；（五）推行区块链发票和缴费凭证、增值税电子专用发票以及其他电子票据、凭证的广泛使用；（六）推动智慧税收大数据建设，探索涉税服务事项异地通办。
逐项履行核对
-/
def check_0935029951d5_34 : Rule := ⟨.duty, "税务、社保、医保、住房公积金等部门和机构在确保信息安全的前提下，应当为市场主体缴纳税费提供下列便利措施：", ["推动社保、医保、住房公积金等税费合并申报及缴纳，减少市场主体缴纳次数和办理时间", "大力推进税费事项网上办、掌上办，拓展非接触式办税缴费服务", "简化增值税等税收优惠政策申报程序，在法定要求外原则上不再设置流转环节", "充分运用信息化手段，及时对市场主体进行纳税提醒和风险提示", "推行区块链发票和缴费凭证、增值税电子专用发票以及其他电子票据、凭证的广泛使用", "推动智慧税收大数据建设，探索涉税服务事项异地通办"]⟩
theorem rule_0935029951d5_34 (e : Evidence) (k : Nat) (s : String) (h : check_0935029951d5_34.items[k]? = some s) :
    (review check_0935029951d5_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0935029951d5_34 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0935029951d5_34 e k s h, applicable check_0935029951d5_34 e k s h⟩
example : probes check_0935029951d5_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第十三条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务企业提供的服务；（二）提议召开业主大会，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主大会筹备组、业主委员会或者物业管理委员会的工作；（七）监督物业服务企业履行物业服务合同；（八）对物业共用部位、共用设施设备和相关场地使用情况享有知情权、监督权和收益权；（九）监督专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_88c5a80c8c16_13 : Rule := ⟨.right, "业主在物业管理活动中，享有下列权利：", ["按照物业服务合同的约定，接受物业服务企业提供的服务", "提议召开业主大会，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主大会筹备组、业主委员会或者物业管理委员会的工作", "监督物业服务企业履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权、监督权和收益权", "监督专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_88c5a80c8c16_13 (e : Evidence) (k : Nat) (s : String) (h : check_88c5a80c8c16_13.items[k]? = some s) :
    (review check_88c5a80c8c16_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_88c5a80c8c16_13 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_88c5a80c8c16_13 e k s h, applicable check_88c5a80c8c16_13 e k s h⟩
example : probes check_88c5a80c8c16_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
