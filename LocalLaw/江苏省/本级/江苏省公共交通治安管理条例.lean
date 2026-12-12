import Std

/- 《江苏省公共交通治安管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-01-14，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
-/

namespace LocalLaw.«江苏省».«本级».«江苏省公共交通治安管理条例»

/- 原文
第四条　县级以上地方人民政府应当加强对本行政区域内公共交通治安管理工作的领导，统筹推进城乡公共交通治安防控体系建设，将应当由政府承担的公共交通治安管理经费列入本级财政预算。
-/

/- 第四条的财政预算义务。县级以上地方人民政府应将应由政府承担的相关管理经费列入本级财政预算。 -/
def transitBudgetApplies (countyLevelOrAbove governmentBears : Bool) : Bool :=
  countyLevelOrAbove && governmentBears

theorem transitBudgetApplies_iff (countyLevelOrAbove governmentBears : Bool) :
    transitBudgetApplies countyLevelOrAbove governmentBears = true ↔
      countyLevelOrAbove = true ∧ governmentBears = true := by
  simp [transitBudgetApplies]

example : transitBudgetApplies true true = true := rfl
example : transitBudgetApplies true false = false := rfl

/- 原文
第二十六条　乘客乘坐公共交通工具时，不得抢占、霸占为老年人、残疾人、孕妇、携带婴幼儿乘客等设置的专座，或者以其他方式扰乱公共交通工具内的秩序。
-/

/- 第二十六条的专座保护。乘客乘坐公共交通工具期间，不得抢占或霸占为有关乘客群体设置的专座。 -/
def prioritySeatProhibited (riding prioritySeat seizing occupying : Bool) : Bool :=
  riding && prioritySeat && (seizing || occupying)

theorem prioritySeatProhibited_iff (riding prioritySeat seizing occupying : Bool) :
    prioritySeatProhibited riding prioritySeat seizing occupying = true ↔
      (riding = true ∧ prioritySeat = true) ∧ (seizing = true ∨ occupying = true) := by
  simp [prioritySeatProhibited]

example : prioritySeatProhibited true true false true = true := rfl
example : prioritySeatProhibited true false true false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省公共交通治安管理条例»
