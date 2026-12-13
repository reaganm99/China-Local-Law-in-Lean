import Std

/- 《山西省地质灾害防治条例》
山西省人民代表大会常务委员会 · 索引公布日 2011-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
-/

namespace LocalLaw.«山西省».«本级».«山西省地质灾害防治条例»

/- 原文
第九条　编制地质灾害易发区的城市和镇总体规划、乡规划、村庄规划，应当对规划区进行地质灾害危险性评估。
-/

/- 地质灾害易发区内规定种类的规划编制。易发区与规划种类同时满足时，必须对规划区进行地质灾害危险性评估。 -/
inductive PlanKind where
  | cityMaster | townMaster | township | village | other

def requiresHazardAssessment (proneArea : Bool) (kind : PlanKind) : Bool :=
  proneArea && match kind with
  | .cityMaster | .townMaster | .township | .village => true
  | .other => false

theorem villagePlanInProneAreaRequiresAssessment :
    requiresHazardAssessment true .village = true := by decide

example : requiresHazardAssessment true .townMaster = true := by decide
example : requiresHazardAssessment false .cityMaster = false := by decide
example : requiresHazardAssessment true .other = false := by decide

/- 原文
第二十七条　县级人民政府或者其委托的乡（镇）人民政府、街道办事处应当事先与避让搬迁的村（居）民签订搬迁安置协议，就搬迁安置补助金额、安置用房面积、搬迁过渡方式和过渡期限、村民原有宅基地的处置、解决争议的方法等作出明确约定。
-/

/- 避让搬迁居民与县级政府或受委托机关之间的搬迁安置协议。要求由规定主体事先签约，并逐项检查条文明列的安置约定。 -/
inductive ResettlementOffice where
  | county | townshipOrTown | subdistrict | other

def canSignResettlementAgreement (office : ResettlementOffice) (delegated : Bool) : Bool :=
  match office with
  | .county => true
  | .townshipOrTown | .subdistrict => delegated
  | .other => false

structure ResettlementAgreement where
  office : ResettlementOffice
  delegated : Bool
  signedInAdvance : Bool
  subsidyAmount : Bool
  housingArea : Bool
  transitionMethod : Bool
  transitionDuration : Bool
  villageHomesteadDisposition : Bool
  disputeMethod : Bool

def meetsResettlementRequirements (a : ResettlementAgreement) (villageHomesteadApplies : Bool) : Bool :=
  canSignResettlementAgreement a.office a.delegated &&
    a.signedInAdvance && a.subsidyAmount && a.housingArea &&
    a.transitionMethod && a.transitionDuration &&
    (!villageHomesteadApplies || a.villageHomesteadDisposition) && a.disputeMethod

theorem missingDisputeMethodFails (a : ResettlementAgreement) (applies : Bool)
    (missing : a.disputeMethod = false) :
    meetsResettlementRequirements a applies = false := by
  simp [meetsResettlementRequirements, missing]

example : meetsResettlementRequirements
    ⟨.subdistrict, true, true, true, true, true, true, false, true⟩ false = true := by decide
example : meetsResettlementRequirements
    ⟨.subdistrict, true, true, true, true, true, true, false, true⟩ true = false := by decide
example : meetsResettlementRequirements
    ⟨.townshipOrTown, false, true, true, true, true, true, true, true⟩ true = false := by decide

end LocalLaw.«山西省».«本级».«山西省地质灾害防治条例»
