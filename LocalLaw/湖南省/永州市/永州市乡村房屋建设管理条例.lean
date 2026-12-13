import Std

/- 《永州市乡村房屋建设管理条例》
永州市人民代表大会常务委员会 · 索引公布日 2019-10-21，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
-/

namespace LocalLaw.«湖南省».«永州市».«永州市乡村房屋建设管理条例»

/- 原文
第二十一条　严格执行一户一宅制度，旧房应当在新建房屋竣工后六个月内，由建房户自行拆除。
-/

/- 新房竣工后的旧房拆除义务。用从竣工起按日历规则确定的相对期限与实际拆除时点比较，要求建房户自行拆除。 -/
def timelyHouseholdRemoval (byBuildingHousehold : Bool)
    (elapsed removalDeadline : Nat) : Bool :=
  byBuildingHousehold && decide (elapsed ≤ removalDeadline)

theorem householdRemovalAtDeadline (removalDeadline : Nat) :
    timelyHouseholdRemoval true removalDeadline removalDeadline = true := by
  simp [timelyHouseholdRemoval]

example : timelyHouseholdRemoval true 182 182 = true := by decide
example : timelyHouseholdRemoval true 183 182 = false := by decide
example : timelyHouseholdRemoval false 180 182 = false := by decide

end LocalLaw.«湖南省».«永州市».«永州市乡村房屋建设管理条例»
