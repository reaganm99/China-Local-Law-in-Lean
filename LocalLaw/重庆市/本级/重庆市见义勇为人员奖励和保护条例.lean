import Std

/- 《重庆市见义勇为人员奖励和保护条例》
重庆市人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
-/

namespace LocalLaw.«重庆市».«本级».«重庆市见义勇为人员奖励和保护条例»

/- 原文
第二十二条　符合住房保障条件的城市见义勇为人员家庭，优先纳入住房保障，优先配租、配售保障性住房或者发放住房租赁补贴。符合农村危房改造条件的见义勇为人员家庭给予优先安排。
-/

/- 城乡住房保障优先。符合条件的见义勇为家庭在城市住房保障或农村危房改造中优先办理。 -/
def rescueHouseholdHousingPriority (recognizedGoodSamaritanHousehold qualifiesForApplicableHousingProgram priorityInApplicableHousingProgram : Bool) : Bool :=
  !(recognizedGoodSamaritanHousehold && qualifiesForApplicableHousingProgram) || (priorityInApplicableHousingProgram)
theorem rescueHouseholdHousingPriorityRequired (priorityInApplicableHousingProgram : Bool) :
    rescueHouseholdHousingPriority true true priorityInApplicableHousingProgram = true ↔ priorityInApplicableHousingProgram = true := by
  simp [rescueHouseholdHousingPriority]
example : rescueHouseholdHousingPriority true true true = true := by decide
example : rescueHouseholdHousingPriority true true false = false := by decide

/- 原文
第三十三条　见义勇为人员实施紧急救助造成受助人损害的，依法不承担民事责任。
-/

/- 民事责任豁免的条件。见义勇为实施紧急救助而造成受助人损害的，依法不承担该民事责任。 -/
def emergencyRescuerCivilImmunity (coveredGoodSamaritan performedEmergencyRescue harmWasToRescueRecipient causedByRescue : Bool) : Bool :=
  coveredGoodSamaritan && performedEmergencyRescue && harmWasToRescueRecipient && causedByRescue

theorem emergencyRescuerCivilImmunityIff (coveredGoodSamaritan performedEmergencyRescue harmWasToRescueRecipient causedByRescue : Bool) :
    emergencyRescuerCivilImmunity coveredGoodSamaritan performedEmergencyRescue harmWasToRescueRecipient causedByRescue = true ↔ coveredGoodSamaritan = true ∧ performedEmergencyRescue = true ∧ harmWasToRescueRecipient = true ∧ causedByRescue = true := by
  simp [emergencyRescuerCivilImmunity, Bool.and_eq_true, and_assoc]

example : emergencyRescuerCivilImmunity true true true true = true := by decide
example : emergencyRescuerCivilImmunity false true true true = false := by decide
example : emergencyRescuerCivilImmunity true false true true = false := by decide
example : emergencyRescuerCivilImmunity true true false true = false := by decide
example : emergencyRescuerCivilImmunity true true true false = false := by decide

/- 原文
第四十一条　见义勇为人员因故意犯罪被依法判处有期徒刑以上刑罚的，取消其相关待遇。
-/

/- 取消相关待遇的条件。见义勇为人员因故意犯罪被依法判处有期徒刑以上刑罚，取消相关待遇。 -/
def goodSamaritanBenefitRevocation (receivesRelevantBenefits intentionalCrime lawfullySentenced atLeastFixedTermImprisonment : Bool) : Bool :=
  receivesRelevantBenefits && intentionalCrime && lawfullySentenced && atLeastFixedTermImprisonment

theorem goodSamaritanBenefitRevocationIff (receivesRelevantBenefits intentionalCrime lawfullySentenced atLeastFixedTermImprisonment : Bool) :
    goodSamaritanBenefitRevocation receivesRelevantBenefits intentionalCrime lawfullySentenced atLeastFixedTermImprisonment = true ↔ receivesRelevantBenefits = true ∧ intentionalCrime = true ∧ lawfullySentenced = true ∧ atLeastFixedTermImprisonment = true := by
  simp [goodSamaritanBenefitRevocation, Bool.and_eq_true, and_assoc]

example : goodSamaritanBenefitRevocation true true true true = true := by decide
example : goodSamaritanBenefitRevocation false true true true = false := by decide
example : goodSamaritanBenefitRevocation true false true true = false := by decide
example : goodSamaritanBenefitRevocation true true false true = false := by decide
example : goodSamaritanBenefitRevocation true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市见义勇为人员奖励和保护条例»
