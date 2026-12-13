import Std

/- 《防城港市公共汽车客运管理条例》
防城港市人民代表大会常务委员会 · 索引公布日 2018-12-12，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«防城港市公共汽车客运管理条例»

/- 原文
第九条　公共汽车客运发展规划，按照属地管理原则，由市、县（市）交通运输主管部门会同发展和改革、规划、公安、国土资源、工信、城市管理等主管部门根据城市发展和社会公众基本出行需求统一编制，报本级人民政府批准后实施。
-/

/- 公交客运发展规划编制及实施。交通运输主管部门按属地会同相关部门，依据城市发展和公众基本出行需求统一编制，经本级政府批准后实施。 -/
def planningImplementationProcessCheck (territorialJointPreparation basedOnCityDevelopment basedOnBasicTravelNeeds approvedBySameLevelGovernmentBeforeImplementation : Bool) : Bool :=
  territorialJointPreparation && basedOnCityDevelopment && basedOnBasicTravelNeeds && approvedBySameLevelGovernmentBeforeImplementation

theorem planningImplementationProcess (territorialJointPreparation basedOnCityDevelopment basedOnBasicTravelNeeds approvedBySameLevelGovernmentBeforeImplementation : Bool) :
    planningImplementationProcessCheck territorialJointPreparation basedOnCityDevelopment basedOnBasicTravelNeeds approvedBySameLevelGovernmentBeforeImplementation = true ↔ territorialJointPreparation = true ∧ basedOnCityDevelopment = true ∧ basedOnBasicTravelNeeds = true ∧ approvedBySameLevelGovernmentBeforeImplementation = true := by
  simp [planningImplementationProcessCheck, Bool.and_eq_true, and_assoc]

example : planningImplementationProcessCheck true true true true = true := by decide
example : planningImplementationProcessCheck true true true false = false := by decide

/- 原文
第三十八条　交通运输主管部门开展监督检查，不得妨碍运营企业正常的运营活动，不得滥用职权、徇私舞弊、乱收费和乱罚款。
-/

/- 交通运输监督检查行为约束。检查不得妨碍正常运营、滥用职权、徇私舞弊、乱收费或者乱罚款。 -/
def inspectionConductMeetsLimitsCheck (normalOperationsUnobstructed noAbuseOfPower noFavoritismOrFraud noImproperFees noImproperFines : Bool) : Bool :=
  normalOperationsUnobstructed && noAbuseOfPower && noFavoritismOrFraud && noImproperFees && noImproperFines

theorem inspectionConductMeetsLimits (normalOperationsUnobstructed noAbuseOfPower noFavoritismOrFraud noImproperFees noImproperFines : Bool) :
    inspectionConductMeetsLimitsCheck normalOperationsUnobstructed noAbuseOfPower noFavoritismOrFraud noImproperFees noImproperFines = true ↔ normalOperationsUnobstructed = true ∧ noAbuseOfPower = true ∧ noFavoritismOrFraud = true ∧ noImproperFees = true ∧ noImproperFines = true := by
  simp [inspectionConductMeetsLimitsCheck, Bool.and_eq_true, and_assoc]

example : inspectionConductMeetsLimitsCheck true true true true true = true := by decide
example : inspectionConductMeetsLimitsCheck true true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«防城港市公共汽车客运管理条例»
