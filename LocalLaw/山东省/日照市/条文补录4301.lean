import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第四十九条（节选）　物业服务人未经业主大会或者业主委员会同意，不得擅自在物业服务区域内进行下列活动：（一）改变物业共用部位、共用设施设备规划用途；（二）设置营业摊点；（三）允许他人利用共用部位、共用设施设备从事广告宣传等；（四）收取或者提高占用业主共有道路或者其他场地施划车位的场地占用费；（五）应当由业主大会或者业主委员会决定的其他事项。
逐项禁令核对
-/
def check_72c390d7a7aa_49 : Rule := ⟨.prohibition, "物业服务人未经业主大会或者业主委员会同意，不得擅自在物业服务区域内进行下列活动：", ["改变物业共用部位、共用设施设备规划用途", "设置营业摊点", "允许他人利用共用部位、共用设施设备从事广告宣传等", "收取或者提高占用业主共有道路或者其他场地施划车位的场地占用费", "应当由业主大会或者业主委员会决定的其他事项"]⟩
theorem rule_72c390d7a7aa_49 (e : Evidence) (k : Nat) (s : String) (h : check_72c390d7a7aa_49.items[k]? = some s) :
    (review check_72c390d7a7aa_49 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_72c390d7a7aa_49 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_72c390d7a7aa_49 e k s h, applicable check_72c390d7a7aa_49 e k s h⟩
example : probes check_72c390d7a7aa_49 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
