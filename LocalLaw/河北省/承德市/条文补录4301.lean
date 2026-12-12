import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第十三条（节选）　任何单位或个人在村庄规划区域内禁止下列行为：（一）擅自在临街的庭院围墙外搭建厕所、畜禽圈舍等;（二）临街搭建堆放杂物的其他设施;（三）擅自占用道路及两侧和村庄其他公共场所堆放物品、加工原料、晾晒农产品和从事其他经营等活动;（四）其他影响村容村貌的行为。
逐项禁令核对
-/
def check_463ffca66613_13 : Rule := ⟨.prohibition, "任何单位或个人在村庄规划区域内禁止下列行为：", ["擅自在临街的庭院围墙外搭建厕所、畜禽圈舍等", "临街搭建堆放杂物的其他设施", "擅自占用道路及两侧和村庄其他公共场所堆放物品、加工原料、晾晒农产品和从事其他经营等活动", "其他影响村容村貌的行为"]⟩
theorem rule_463ffca66613_13 (e : Evidence) (k : Nat) (s : String) (h : check_463ffca66613_13.items[k]? = some s) :
    (review check_463ffca66613_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_463ffca66613_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_463ffca66613_13 e k s h, applicable check_463ffca66613_13 e k s h⟩
example : probes check_463ffca66613_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
