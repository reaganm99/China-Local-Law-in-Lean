import Std

/- 《江苏省禁毒条例》
江苏省人民代表大会常务委员会 · 索引公布日 2019-03-29，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
-/

namespace LocalLaw.«江苏省».«本级».«江苏省禁毒条例»

/- 原文
第十二条　司法行政部门负责组织、指导、检查禁毒法律、法规的宣传教育工作，将其纳入法制宣传教育规划。
公安、民政、司法行政等部门应当指导基层组织将禁毒宣传教育纳入社区建设和管理内容。
-/

/- 第一款普法宣传。司法行政部门负责组织、指导、检查相关法律法规宣传教育，并将其纳入法制宣传教育规划 -/
def publicityDutiesFulfilled
    (organized guided inspected includedInPlan : Bool) : Bool :=
  organized && guided && inspected && includedInPlan

theorem planningIsRequired (organized guided inspected : Bool) :
    publicityDutiesFulfilled organized guided inspected false = false := by
  simp [publicityDutiesFulfilled]

example : publicityDutiesFulfilled true true true true = true := rfl
example : publicityDutiesFulfilled true false true true = false := rfl

/- 原文
第四十八条　戒毒人员在强制隔离戒毒期间的生活费用、医疗费用等，按照国家和省有关规定执行。
县级以上地方人民政府应当对戒毒药物维持治疗工作所需费用给予补助。
-/

/- 第二款财政补助。县级以上地方人民政府对条文所列工作所需费用负有补助义务 -/
def subsidyDuty (localGovernment atLeastCountyLevel necessaryExpense : Bool) : Bool :=
  localGovernment && atLeastCountyLevel && necessaryExpense

theorem subsidyForRequiredCosts (necessaryExpense : Bool) :
    subsidyDuty true true necessaryExpense = necessaryExpense := rfl

example : subsidyDuty true true true = true := rfl
example : subsidyDuty true false true = false := rfl
example : subsidyDuty true true false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省禁毒条例»
