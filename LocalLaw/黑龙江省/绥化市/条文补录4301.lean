import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第三十四条（节选）　用户享有下列权利：（一）安全、连续用水；（二）知悉用水相关信息；（三）对供水服务有异议的，可以向供水单位或者城市供水行政主管部门投诉；（四）法律法规规定的其他权利。
逐项权利核对
-/
def check_d8e0969f6ada_34 : Rule := ⟨.right, "用户享有下列权利：", ["安全、连续用水", "知悉用水相关信息", "对供水服务有异议的，可以向供水单位或者城市供水行政主管部门投诉", "法律法规规定的其他权利"]⟩
theorem rule_d8e0969f6ada_34 (e : Evidence) (k : Nat) (s : String) (h : check_d8e0969f6ada_34.items[k]? = some s) :
    (review check_d8e0969f6ada_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d8e0969f6ada_34 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_d8e0969f6ada_34 e k s h, applicable check_d8e0969f6ada_34 e k s h⟩
example : probes check_d8e0969f6ada_34 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第二十三条（节选）　禁止任何单位和个人从事下列活动：（一）擅自从事餐厨废弃物经营性收集、运输、处置活动；（二）利用餐厨废弃物提炼加工食用油脂；（三）以餐厨废弃物及其加工物作为原料加工制作食品；（四）利用未经无害化处理的餐厨废弃物饲喂畜禽。
逐项禁令核对
-/
def check_da97ba154304_23 : Rule := ⟨.prohibition, "禁止任何单位和个人从事下列活动：", ["擅自从事餐厨废弃物经营性收集、运输、处置活动", "利用餐厨废弃物提炼加工食用油脂", "以餐厨废弃物及其加工物作为原料加工制作食品", "利用未经无害化处理的餐厨废弃物饲喂畜禽"]⟩
theorem rule_da97ba154304_23 (e : Evidence) (k : Nat) (s : String) (h : check_da97ba154304_23.items[k]? = some s) :
    (review check_da97ba154304_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_da97ba154304_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_da97ba154304_23 e k s h, applicable check_da97ba154304_23 e k s h⟩
example : probes check_da97ba154304_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
