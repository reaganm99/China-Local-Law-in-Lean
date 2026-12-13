import Std

/- 《长春市市政设施管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2021-10-15，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
-/

namespace LocalLaw.«吉林省».«长春市».«长春市市政设施管理条例»

/- 原文
第十三条　市、县（市）区市政设施主管部门管理的市政设施，其管理、维修养护、应急处置经费应当按照国家有关规定和标准列入财政预算。
-/

/- 主管部门管理的市政设施经费。设施由市、县（市）区市政设施主管部门管理的，管理、维修养护、应急处置经费应按国家有关规定和标准列入财政预算。 -/
def budgetDutyMet (departmentManaged management maintenance emergency : Bool) : Prop :=
  departmentManaged = true →
    management = true ∧ maintenance = true ∧ emergency = true

theorem maintenanceOmissionFailsBudgetDuty (management emergency : Bool) :
    ¬ budgetDutyMet true management false emergency := by
  intro h
  have missing := (h rfl).2.1
  cases missing

example : budgetDutyMet true true true true := by
  intro _
  exact ⟨rfl, rfl, rfl⟩

example : ¬ budgetDutyMet true true false true :=
  maintenanceOmissionFailsBudgetDuty true true

/- 原文
第四十六条　城市道路两侧符合城市照明设施使用条件的电力杆，在不影响其功能的前提下，应当允许其与城市照明设施共用。
-/

/- 道路两侧电力杆共用。符合城市照明设施使用条件且共用不影响功能的道路两侧电力杆，应允许共用。 -/
def mustAllowPoleSharing (roadside meetsLightingConditions preservesFunction : Bool) : Bool :=
  roadside && meetsLightingConditions && preservesFunction

theorem impairedFunctionDoesNotTriggerSharing (roadside : Bool) :
    mustAllowPoleSharing roadside true false = false := by
  cases roadside <;> rfl

example : mustAllowPoleSharing true true true = true := rfl

example : mustAllowPoleSharing true false true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市市政设施管理条例»
