import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第三十九条（节选）　物业服务企业在物业服务活动中享有下列权利：（一）根据法律、法规规定和物业服务合同约定，对物业及物业服务区域内的环境、秩序进行管理；（二）依照物业服务合同约定收取物业服务费用；（三）劝阻、制止损害物业、妨碍物业服务区域秩序和其他损害业主利益的行为；（四）法律、法规规定和物业服务合同约定以及业主大会授予的其他权利。
逐项权利核对
-/
def check_a557d4ea7abe_39 : Rule := ⟨.right, "物业服务企业在物业服务活动中享有下列权利：", ["根据法律、法规规定和物业服务合同约定，对物业及物业服务区域内的环境、秩序进行管理", "依照物业服务合同约定收取物业服务费用", "劝阻、制止损害物业、妨碍物业服务区域秩序和其他损害业主利益的行为", "法律、法规规定和物业服务合同约定以及业主大会授予的其他权利"]⟩
theorem rule_a557d4ea7abe_39 (e : Evidence) (k : Nat) (s : String) (h : check_a557d4ea7abe_39.items[k]? = some s) :
    (review check_a557d4ea7abe_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a557d4ea7abe_39 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a557d4ea7abe_39 e k s h, applicable check_a557d4ea7abe_39 e k s h⟩
example : probes check_a557d4ea7abe_39 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
