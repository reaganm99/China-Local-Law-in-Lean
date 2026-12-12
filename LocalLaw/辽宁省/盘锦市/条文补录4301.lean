import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第十九条（节选）　任何单位和个人不得在道路、广场等公共区域实施下列行为：（一）超过规定时段长时间停放机动车；（二）停放机动车用于出售货物、仓储物品、商业宣传等用途；（三）擅自设置地桩、地锁或者其他障碍物；（四）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_0fe9c2265cb7_19 : Rule := ⟨.prohibition, "任何单位和个人不得在道路、广场等公共区域实施下列行为：", ["超过规定时段长时间停放机动车", "停放机动车用于出售货物、仓储物品、商业宣传等用途", "擅自设置地桩、地锁或者其他障碍物", "法律、法规禁止的其他行为"]⟩
theorem rule_0fe9c2265cb7_19 (e : Evidence) (k : Nat) (s : String) (h : check_0fe9c2265cb7_19.items[k]? = some s) :
    (review check_0fe9c2265cb7_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0fe9c2265cb7_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0fe9c2265cb7_19 e k s h, applicable check_0fe9c2265cb7_19 e k s h⟩
example : probes check_0fe9c2265cb7_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
