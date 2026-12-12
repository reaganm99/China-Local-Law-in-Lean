import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第三十四条（节选）　物业服务人享有下列权利：（一）根据法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理；（二）制止损害物业或者妨碍物业管理的行为；（三）依照物业服务合同约定收取物业服务费用；（四）法律、法规规定和物业服务合同约定的其他权利。
逐项权利核对
-/
def check_f5f9713e0230_34 : Rule := ⟨.right, "物业服务人享有下列权利：", ["根据法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理", "制止损害物业或者妨碍物业管理的行为", "依照物业服务合同约定收取物业服务费用", "法律、法规规定和物业服务合同约定的其他权利"]⟩
theorem rule_f5f9713e0230_34 (e : Evidence) (k : Nat) (s : String) (h : check_f5f9713e0230_34.items[k]? = some s) :
    (review check_f5f9713e0230_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5f9713e0230_34 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_f5f9713e0230_34 e k s h, applicable check_f5f9713e0230_34 e k s h⟩
example : probes check_f5f9713e0230_34 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第十条（节选）　社会团体依法享有下列权利：（一）名称权、名誉权和财产权；（二）按其章程开展活动和管理内部事务，不受任何组织和个人的非法干涉；（三）取得合法收入；（四）对国家机关提出咨询意见和建议；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_9c37f08165b3_10 : Rule := ⟨.right, "社会团体依法享有下列权利：", ["名称权、名誉权和财产权", "按其章程开展活动和管理内部事务，不受任何组织和个人的非法干涉", "取得合法收入", "对国家机关提出咨询意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_9c37f08165b3_10 (e : Evidence) (k : Nat) (s : String) (h : check_9c37f08165b3_10.items[k]? = some s) :
    (review check_9c37f08165b3_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9c37f08165b3_10 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_9c37f08165b3_10 e k s h, applicable check_9c37f08165b3_10 e k s h⟩
example : probes check_9c37f08165b3_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
