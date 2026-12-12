import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第二十五条（节选）　业主委员会应当在物业管理区域显著位置向业主公布下列情况和资料：（一）管理规约、业主大会议事规则；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）物业专项维修资金筹集、使用情况；（五）物业共有部分使用和收益情况；（六）物业共用部位、共用设施设备和相关场地使用情况；（七）业主大会和业主委员会工作经费收支情况；（八）其他应当向业主公开的情况和资料。
逐项履行核对
-/
def check_5f4a28452e50_25 : Rule := ⟨.duty, "业主委员会应当在物业管理区域显著位置向业主公布下列情况和资料：", ["管理规约、业主大会议事规则", "业主大会和业主委员会的决定", "物业服务合同", "物业专项维修资金筹集、使用情况", "物业共有部分使用和收益情况", "物业共用部位、共用设施设备和相关场地使用情况", "业主大会和业主委员会工作经费收支情况", "其他应当向业主公开的情况和资料"]⟩
theorem rule_5f4a28452e50_25 (e : Evidence) (k : Nat) (s : String) (h : check_5f4a28452e50_25.items[k]? = some s) :
    (review check_5f4a28452e50_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5f4a28452e50_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_5f4a28452e50_25 e k s h, applicable check_5f4a28452e50_25 e k s h⟩
example : probes check_5f4a28452e50_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
