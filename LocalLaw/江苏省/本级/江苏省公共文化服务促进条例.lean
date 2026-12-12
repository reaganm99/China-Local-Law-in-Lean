import Std

/- 《江苏省公共文化服务促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2015-12-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
-/

namespace LocalLaw.«江苏省».«本级».«江苏省公共文化服务促进条例»

/- 原文
第二十八条　公共文化设施的建设用地，依法纳入土地利用总体规划和城乡规划，按照节约集约原则，依据法定程序审批。
因特殊情况需要调整公共文化设施建设预留地的，应当依法调整城乡规划，并依照前款规定重新确定建设预留地，重新确定的公共文化设施建设预留地不得少于原有面积。
新建、改建、扩建居民住宅区，应当按照国家和省有关规定，规划和建设配套的公共文化设施。
-/

/- 公共文化设施建设预留地调整。特殊情况需要调整时依法调整城乡规划，依法重新确定预留地且不得减少面积。 -/
def compliesWithReserveAdjustment (specialNeed lawfulPlanChange lawfulRedesignation : Bool)
    (originalArea revisedArea : Nat) : Bool :=
  specialNeed && lawfulPlanChange && lawfulRedesignation && decide (originalArea ≤ revisedArea)

theorem adjustment_preserves_reserved_area {specialNeed lawfulPlanChange lawfulRedesignation : Bool}
    {originalArea revisedArea : Nat}
    (h : compliesWithReserveAdjustment specialNeed lawfulPlanChange lawfulRedesignation originalArea revisedArea = true) :
    originalArea ≤ revisedArea := by
  simp [compliesWithReserveAdjustment] at h
  exact h.2

example : compliesWithReserveAdjustment true true true 100 100 = true := by decide
example : compliesWithReserveAdjustment true true true 100 99 = false := by decide
example : compliesWithReserveAdjustment true false true 100 101 = false := by decide

/- 原文
第四十五条　县级以上地方人民政府牵头建立由文化等有关部门参加的公共文化服务体系建设协调机制，协调推进公共文化服务政策、标准的制定、实施和考核，统筹实施公共文化服务重大工程，推动基层公共文化资源共建共享，促进公共文化服务均等化发展。
-/

/- 公共文化服务体系建设协调机制。县级以上地方人民政府牵头建立协调机制，文化等有关部门参加。 -/
def hasRequiredCultureCoordination (ledByCountyOrHigherLocalGovernment cultureDepartmentParticipates : Bool) : Bool :=
  ledByCountyOrHigherLocalGovernment && cultureDepartmentParticipates

theorem coordination_requires_culture_department {governmentLead cultureDepartmentParticipates : Bool}
    (h : hasRequiredCultureCoordination governmentLead cultureDepartmentParticipates = true) :
    cultureDepartmentParticipates = true := by
  simp [hasRequiredCultureCoordination] at h
  exact h.2

example : hasRequiredCultureCoordination true true = true := by decide
example : hasRequiredCultureCoordination true false = false := by decide
example : hasRequiredCultureCoordination false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省公共文化服务促进条例»
