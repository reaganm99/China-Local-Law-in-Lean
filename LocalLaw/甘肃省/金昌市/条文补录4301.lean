import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第十三条（节选）　业主在物业服务管理活动中，享有下列权利：（一）要求物业服务人按照物业服务合同的约定提供服务；（二）提议召开业主大会，并就物业服务管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会委员，并享有被选举权；（六）监督业主大会筹备组、业主委员会或者物业管理委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对物业共用部位、共用设施设备和相关场地使用享有知情权、监督权、收益权；（九）监督建筑物及其附属设施的维修资金的管理和使用；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_376494846322_13 : Rule := ⟨.right, "业主在物业服务管理活动中，享有下列权利：", ["要求物业服务人按照物业服务合同的约定提供服务", "提议召开业主大会，并就物业服务管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会委员，并享有被选举权", "监督业主大会筹备组、业主委员会或者物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用享有知情权、监督权、收益权", "监督建筑物及其附属设施的维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_376494846322_13 (e : Evidence) (k : Nat) (s : String) (h : check_376494846322_13.items[k]? = some s) :
    (review check_376494846322_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_376494846322_13 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_376494846322_13 e k s h, applicable check_376494846322_13 e k s h⟩
example : probes check_376494846322_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
