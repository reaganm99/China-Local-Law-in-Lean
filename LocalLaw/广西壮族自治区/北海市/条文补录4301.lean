import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第十七条（节选）　合浦县人民政府应当组织合浦汉墓群管理机构和相关单位采取下列保护措施：（一）加强日常巡查，建立监测系统进行实时监测；（二）完善文物记录档案，建立文物信息数据库，配置保护设施，加强对出土文物和需要保存的已发掘墓葬的保护；（三）结合地形做好保护范围排水，清理墓葬封土上的树木，消除树木根系对墓葬本体的破坏，完善墓葬封土保护措施；（四）打击盗掘、破坏墓葬行为；（五）落实合浦汉墓群保护总体规划规定的其他保护措施。
逐项履行核对
-/
def check_8db319d20e08_17 : Rule := ⟨.duty, "合浦县人民政府应当组织合浦汉墓群管理机构和相关单位采取下列保护措施：", ["加强日常巡查，建立监测系统进行实时监测", "完善文物记录档案，建立文物信息数据库，配置保护设施，加强对出土文物和需要保存的已发掘墓葬的保护", "结合地形做好保护范围排水，清理墓葬封土上的树木，消除树木根系对墓葬本体的破坏，完善墓葬封土保护措施", "打击盗掘、破坏墓葬行为", "落实合浦汉墓群保护总体规划规定的其他保护措施"]⟩
theorem rule_8db319d20e08_17 (e : Evidence) (k : Nat) (s : String) (h : check_8db319d20e08_17.items[k]? = some s) :
    (review check_8db319d20e08_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8db319d20e08_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8db319d20e08_17 e k s h, applicable check_8db319d20e08_17 e k s h⟩
example : probes check_8db319d20e08_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
