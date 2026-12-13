import Std

/- 《娄底市农村人居环境治理条例》
娄底市人民代表大会常务委员会 · 索引公布日 2026-10-22，施行日 2026-10-22
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
-/

namespace LocalLaw.«湖南省».«娄底市».«娄底市农村人居环境治理条例»

/- 原文
第十三条　任何单位和个人不得违反市、县（市、区）人民政府有关限制或者禁止的时间、地点和种类的规定燃放烟花爆竹。在非禁止区域内，村民委员会可以通过村规民约规范烟花爆竹燃放。
-/

/- 第二句所规定的村民委员会制定村规民约的区域条件。村民委员会通过村规民约对本条所涉事项作出规范的授权，以该区域属于非禁止区域为条件。 -/
def villageRulePermitted (areaProhibited usesVillageCovenant : Bool) : Bool :=
  !areaProhibited && usesVillageCovenant

theorem villageRulePermissionRequiresNonProhibitedArea
    (areaProhibited usesVillageCovenant : Bool)
    (h : villageRulePermitted areaProhibited usesVillageCovenant = true) :
    areaProhibited = false := by
  cases areaProhibited
  · rfl
  · simp [villageRulePermitted] at h

example : villageRulePermitted false true = true := by decide
example : villageRulePermitted true true = false := by decide
example : villageRulePermitted false false = false := by decide

end LocalLaw.«湖南省».«娄底市».«娄底市农村人居环境治理条例»
