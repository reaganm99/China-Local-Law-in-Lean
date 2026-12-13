import Std

/- 《晋中市左权县红色文化遗址保护利用条例》
晋中市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市左权县红色文化遗址保护利用条例»

/- 原文
第十二条　县人民政府文物行政主管部门会同退役军人事务、规划和自然资源等主管部门根据县国土空间总体规划和省红色文化遗址保护总体规划，编制县红色文化遗址保护专项规划，征求宣传部门、史志研究机构意见后，报县人民政府批准后实施，并报送市人民政府文物行政主管部门。
县红色文化遗址保护专项规划应当自本条例施行之日起二年内编制完成。
-/

/- 县红色文化遗址保护专项规划。建模规划编制的依据、意见征求、报批报送和完成期限。 -/
def planRequirements (countyGeneral provincialGeneral publicityConsulted historyConsulted countyApproved citySubmitted : Bool) (elapsedYears : Nat) : Bool :=
  countyGeneral && provincialGeneral && publicityConsulted && historyConsulted &&
  countyApproved && citySubmitted && decide (elapsedYears ≤ 2)

theorem planFailsWithoutHistoryConsultationOrAfterTwoYears (years : Nat) (late : 2 < years) :
    planRequirements true true true false true true years = false ∧
    planRequirements true true true true true true years = false := by
  have beyond : ¬ years ≤ 2 := Nat.not_le_of_gt late
  simp [planRequirements, beyond]

example : planRequirements true true true true true true 2 = true := by decide
example : planRequirements true true true true true true 3 = false := by decide

/- 原文
第二十九条　利用红色文化遗址拍摄电影、电视或者举办大型文化活动的，拍摄单位或者举办者应当事先征求县人民政府文物或者退役军人事务行政主管部门的意见，并征得保护责任人的同意，提出拍摄方案或者活动计划，制定保护预案，不得使用危害红色文化遗址安全的设备和手段。
-/

/- 利用遗址拍摄影视或举办大型文化活动。建模事先征求任一相应行政主管部门意见、保护责任人同意、方案或计划、保护预案及设备和手段要求。 -/
def activityRequirements (heritageConsulted veteransConsulted consent proposal contingency safeMethods : Bool) : Bool :=
  (heritageConsulted || veteransConsulted) && consent && proposal && contingency && safeMethods

theorem eitherDepartmentConsultationSuffices :
    activityRequirements true false true true true true = true ∧
    activityRequirements false true true true true true = true := by decide

example : activityRequirements true false true true true true = true := by decide
example : activityRequirements true false false true true true = false := by decide
example : activityRequirements false true true true true false = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市左权县红色文化遗址保护利用条例»
