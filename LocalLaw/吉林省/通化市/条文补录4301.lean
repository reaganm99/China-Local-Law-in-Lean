import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第十六条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同约定，接受物业服务人提供的服务；（二）提议成立业主大会，提议召开业主大会会议，并就物业管理的相关事项提出建议；（三）提出制定和修改业主大会议事规则、管理规约的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督首次业主大会会议筹备组、业主委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（九）监督专项维修资金的管理和使用；（十）法律法规规定的其他权利。
逐项权利核对
-/
def check_60b93c32470a_16 : Rule := ⟨.right, "业主在物业管理活动中，享有下列权利：", ["按照物业服务合同约定，接受物业服务人提供的服务", "提议成立业主大会，提议召开业主大会会议，并就物业管理的相关事项提出建议", "提出制定和修改业主大会议事规则、管理规约的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督首次业主大会会议筹备组、业主委员会的工作", "监督物业服务人履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权", "监督专项维修资金的管理和使用", "法律法规规定的其他权利"]⟩
theorem rule_60b93c32470a_16 (e : Evidence) (k : Nat) (s : String) (h : check_60b93c32470a_16.items[k]? = some s) :
    (review check_60b93c32470a_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_60b93c32470a_16 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_60b93c32470a_16 e k s h, applicable check_60b93c32470a_16 e k s h⟩
example : probes check_60b93c32470a_16 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第十八条（节选）　禁止携带犬只进入下列场所：（一）机关、医院、学校、幼儿园、老年和少年儿童活动场所；（二）体育场馆、博物馆、图书馆、影剧院、封闭管理公园、游乐场、KTV等文化娱乐场所；（三）餐饮、商场、宾馆等场所；（四）烈士陵园、文物保护单位；（五）候车（机、船）室、公共交通工具；（六）法律法规规定的其他场所。
逐项禁令核对
-/
def check_d1a1f976935f_18 : Rule := ⟨.prohibition, "禁止携带犬只进入下列场所：", ["机关、医院、学校、幼儿园、老年和少年儿童活动场所", "体育场馆、博物馆、图书馆、影剧院、封闭管理公园、游乐场、KTV等文化娱乐场所", "餐饮、商场、宾馆等场所", "烈士陵园、文物保护单位", "候车（机、船）室、公共交通工具", "法律法规规定的其他场所"]⟩
theorem rule_d1a1f976935f_18 (e : Evidence) (k : Nat) (s : String) (h : check_d1a1f976935f_18.items[k]? = some s) :
    (review check_d1a1f976935f_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d1a1f976935f_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_d1a1f976935f_18 e k s h, applicable check_d1a1f976935f_18 e k s h⟩
example : probes check_d1a1f976935f_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
