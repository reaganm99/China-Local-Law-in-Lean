import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第三十一条（节选）　任何单位和个人不得擅自实施下列行为：（一）改变停车设施使用性质；（二）占用道路或者其他公共区域从事停车收费活动；（三）在未取得所有权或者专属使用权的停车位上设置地桩、地锁以及其他障碍物；（四）在道路设置停车泊位或者充电设施；（五）占用公共停车场或者道路停车泊位从事经营活动。
逐项禁令核对
-/
def check_1bd7a1e7e2e0_31 : Rule := ⟨.prohibition, "任何单位和个人不得擅自实施下列行为：", ["改变停车设施使用性质", "占用道路或者其他公共区域从事停车收费活动", "在未取得所有权或者专属使用权的停车位上设置地桩、地锁以及其他障碍物", "在道路设置停车泊位或者充电设施", "占用公共停车场或者道路停车泊位从事经营活动"]⟩
theorem rule_1bd7a1e7e2e0_31 (e : Evidence) (k : Nat) (s : String) (h : check_1bd7a1e7e2e0_31.items[k]? = some s) :
    (review check_1bd7a1e7e2e0_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1bd7a1e7e2e0_31 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1bd7a1e7e2e0_31 e k s h, applicable check_1bd7a1e7e2e0_31 e k s h⟩
example : probes check_1bd7a1e7e2e0_31 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
