import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第三十条（节选）　物业服务人应当建立、保存下列档案和资料：（一）小区共有部分经营管理档案；（二）小区监控系统、电梯、有限空间等共用部位、共用设施设备档案及其管理、运行、维修、养护记录；（三）业主名册；（四）物业服务活动中形成的与业主利益相关的其他资料。
逐项履行核对
-/
def check_c3302dcfc62a_30 : Rule := ⟨.duty, "物业服务人应当建立、保存下列档案和资料：", ["小区共有部分经营管理档案", "小区监控系统、电梯、有限空间等共用部位、共用设施设备档案及其管理、运行、维修、养护记录", "业主名册", "物业服务活动中形成的与业主利益相关的其他资料"]⟩
theorem rule_c3302dcfc62a_30 (e : Evidence) (k : Nat) (s : String) (h : check_c3302dcfc62a_30.items[k]? = some s) :
    (review check_c3302dcfc62a_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c3302dcfc62a_30 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c3302dcfc62a_30 e k s h, applicable check_c3302dcfc62a_30 e k s h⟩
example : probes check_c3302dcfc62a_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
