import Std

/- 《德州市文明行为促进条例》
德州市人民代表大会常务委员会 · 索引公布日 2021-01-29，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
-/

namespace LocalLaw.«山东省».«德州市».«德州市文明行为促进条例»

/- 原文
第三十二条　市、县（市、区）精神文明建设工作机构应当根据本区域文明行为促进工作的现状和目标，提出重点治理工作方案，经本级精神文明建设委员会同意后组织实施。 
-/

/- 重点治理方案实施。市、县级精神文明建设工作机构依据当地现状和目标提出方案，经本级委员会同意后组织实施 -/
def governancePlanImplementationReady (coveredBody preparedFromLocalConditions
    preparedFromLocalGoals approvedBySameLevelCommittee : Bool) : Bool :=
  coveredBody && preparedFromLocalConditions && preparedFromLocalGoals && approvedBySameLevelCommittee

theorem implementationRequiresCommitteeConsent (body conditions goals approved : Bool)
    (ready : governancePlanImplementationReady body conditions goals approved = true) :
    approved = true := by
  cases approved <;> simp_all [governancePlanImplementationReady]

example : governancePlanImplementationReady true true true true = true := by decide
example : governancePlanImplementationReady true true true false = false := by decide

/- 原文
第三十五条　市、县（市、区）人民政府和乡镇人民政府、街道办事处，可以从热心公益的人员中聘请市民文明巡访员，协助做好文明行为宣传教育、公共秩序维护和不文明行为劝阻、制止、纠正等工作。 
-/

/- 市民文明巡访员聘请。所列层级政府和街道办事处可以从热心公益人员中聘请市民文明巡访员 -/
def patrolAppointmentPermitted (cityOrCountyGovernment townshipGovernment streetOffice civicMinded : Bool) : Bool :=
  (cityOrCountyGovernment || townshipGovernment || streetOffice) && civicMinded

theorem eligibleCivilPatrolAppointment (cityCounty township street candidate : Bool)
    (actor : cityCounty = true ∨ township = true ∨ street = true)
    (publicSpirited : candidate = true) :
    patrolAppointmentPermitted cityCounty township street candidate = true := by
  rcases actor with hc | ht | hs <;> simp [patrolAppointmentPermitted, *]

example : patrolAppointmentPermitted false true false true = true := by decide
example : patrolAppointmentPermitted false true false false = false := by decide
example : patrolAppointmentPermitted false false false true = false := by decide

end LocalLaw.«山东省».«德州市».«德州市文明行为促进条例»
