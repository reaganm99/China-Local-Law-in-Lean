import Std

/- 《江苏省水库管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-03-30，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
-/

namespace LocalLaw.«江苏省».«本级».«江苏省水库管理条例»

/- 原文
第十六条　已建水库未注册登记的，管理单位应当在本条例实施后六个月内向水行政主管部门申报注册登记；新建水库的管理单位应当在工程竣工验收后三个月内向水行政主管部门申报注册登记。
-/

/- 注册登记申报期限。已建且未注册登记的水库自条例实施起六个月内申报，新建水库自竣工验收起三个月内申报。 -/
def filingWithinDeadline (newlyBuilt : Bool) (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ if newlyBuilt then 3 else 6

theorem new_reservoir_filing_late (months : Nat) (late : 3 < months) :
    ¬ filingWithinDeadline true months := by
  exact Nat.not_le_of_gt late

example : filingWithinDeadline false 6 := by
  unfold filingWithinDeadline
  decide
example : ¬ filingWithinDeadline true 4 := by
  unfold filingWithinDeadline
  decide

end LocalLaw.«江苏省».«本级».«江苏省水库管理条例»
