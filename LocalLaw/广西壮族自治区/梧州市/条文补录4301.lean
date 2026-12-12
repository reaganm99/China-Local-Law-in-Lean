import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第二十四条（节选）　任何单位和个人不得有下列影响道路停车泊位使用的行为：（一）擅自设置或者撤除道路停车泊位；（二）擅自设置地桩、地锁或者其他障碍物影响道路停车泊位使用；（三）占用道路停车泊位从事机动车保洁、装饰、维修、摆卖等经营活动；（四）其他影响道路停车泊位使用的行为。
逐项禁令核对
-/
def check_7425016024ba_24 : Rule := ⟨.prohibition, "任何单位和个人不得有下列影响道路停车泊位使用的行为：", ["擅自设置或者撤除道路停车泊位", "擅自设置地桩、地锁或者其他障碍物影响道路停车泊位使用", "占用道路停车泊位从事机动车保洁、装饰、维修、摆卖等经营活动", "其他影响道路停车泊位使用的行为"]⟩
theorem rule_7425016024ba_24 (e : Evidence) (k : Nat) (s : String) (h : check_7425016024ba_24.items[k]? = some s) :
    (review check_7425016024ba_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7425016024ba_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_7425016024ba_24 e k s h, applicable check_7425016024ba_24 e k s h⟩
example : probes check_7425016024ba_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
