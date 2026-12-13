import Std

/- 《盘锦市城乡容貌和环境卫生管理条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2021-04-16，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市城乡容貌和环境卫生管理条例»

/- 原文
第四十二条　镇人民政府和街道办事处负责本区域的乡村容貌和环境卫生专项规划的实施，指导村民自治组织制定符合乡村容貌和环境卫生标准的村规民约。
-/

/- 乡村专项规划和村规民约指导。镇政府和街道办须在本区域实施专项规划，并指导村民自治组织制定符合标准的村规民约 -/
def ruralPlanningDutiesSatisfied (townGovernment streetOffice inJurisdiction
    implementedPlan guidedStandardConformingRules : Bool) : Prop :=
  (townGovernment = true ∨ streetOffice = true) → inJurisdiction = true →
    implementedPlan = true ∧ guidedStandardConformingRules = true

theorem planningAloneDoesNotSatisfyDuties (townGovernment streetOffice : Bool)
    (localAuthority : townGovernment = true ∨ streetOffice = true) :
    ¬ ruralPlanningDutiesSatisfied townGovernment streetOffice true true false := by
  intro satisfied
  have impossible := (satisfied localAuthority rfl).2
  cases impossible

example : ruralPlanningDutiesSatisfied false true true true true := by
  unfold ruralPlanningDutiesSatisfied
  decide
example : ¬ ruralPlanningDutiesSatisfied true false true true false := by
  unfold ruralPlanningDutiesSatisfied
  decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市城乡容貌和环境卫生管理条例»
