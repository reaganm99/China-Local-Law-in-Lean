import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第三十条（节选）　停放在道路临时停车泊位的车辆不得有下列情形：（一）破损严重或者失去行驶功能；（二）不按停车泊位标线及道路顺行方向停放；（三）连续停放超过二十四小时；（四）法律法规规定的其他情形。
逐项禁令核对
-/
def check_32942594e3c1_30 : Rule := ⟨.prohibition, "停放在道路临时停车泊位的车辆不得有下列情形：", ["破损严重或者失去行驶功能", "不按停车泊位标线及道路顺行方向停放", "连续停放超过二十四小时", "法律法规规定的其他情形"]⟩
theorem rule_32942594e3c1_30 (e : Evidence) (k : Nat) (s : String) (h : check_32942594e3c1_30.items[k]? = some s) :
    (review check_32942594e3c1_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_32942594e3c1_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_32942594e3c1_30 e k s h, applicable check_32942594e3c1_30 e k s h⟩
example : probes check_32942594e3c1_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
