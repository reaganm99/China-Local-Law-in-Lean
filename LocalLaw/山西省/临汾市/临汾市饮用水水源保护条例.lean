import Std

/- 《临汾市饮用水水源保护条例》
临汾市人民代表大会常务委员会 · 索引公布日 2026-08-08，施行日 2026-08-08
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市饮用水水源保护条例»

/- 原文
第二条　本条例适用于本市行政区域内集中式饮用水水源的保护和监督管理。
本条例所称集中式饮用水水源，是指通过输水管网集中提供饮用水，且供水人口在一千人以上的取水地，包括现用、备用的饮用水水源。
-/

/- 集中式饮用水水源认定。市域内通过输水管网集中供水且服务至少一千人的取水地，现用和备用均可纳入。 -/
inductive SourceStatus where
  | current | backup | neither

def coveredSource (inCity pipedSupply : Bool) (population : Nat)
    (status : SourceStatus) : Bool :=
  inCity && pipedSupply && decide (1000 ≤ population) &&
    (match status with
    | .current | .backup => true
    | .neither => false)

theorem backupSourceAtPopulationThreshold :
    coveredSource true true 1000 .backup = true := by decide

example : coveredSource true true 1200 .current = true := by decide
example : coveredSource true true 999 .backup = false := by decide
example : coveredSource true false 1200 .current = false := by decide

/- 原文
第四条　市、县（市、区）人民政府对本行政区域的饮用水水源保护负责，将饮用水水源保护纳入国民经济和社会发展规划、国土空间规划、生态生态环境规划、水生态生态环境规划、相关专项规划。
市、县（市、区）人民政府应当建立饮用水水源保护投入和生态补偿机制，将饮用水水源保护经费纳入本级财政预算。
-/

/- 保护经费与机制。市、县级人民政府应建立保护投入和生态补偿机制，并将保护经费纳入本级财政预算。 -/
def financingDutiesMet (investmentMechanism compensationMechanism
    includedInLocalBudget : Bool) : Bool :=
  investmentMechanism && compensationMechanism && includedInLocalBudget

theorem mechanismsRequireBudgetProvision :
    financingDutiesMet true true false = false := rfl

example : financingDutiesMet true true true = true := rfl
example : financingDutiesMet true false true = false := rfl

/- 原文
第十二条　划定饮用水水源保护区，应当进行充分论证，并公开征求所在地有关单位和村（居）民代表的意见。
-/

/- 保护区划定程序。划定应充分论证，并公开征求所在地有关单位和村居代表的意见。 -/
def designationProcedureMet (fullyReviewed publicConsultationWithUnits
    publicConsultationWithRepresentatives : Bool) : Bool :=
  fullyReviewed && publicConsultationWithUnits && publicConsultationWithRepresentatives

theorem consultationRequiresResidentRepresentatives :
    designationProcedureMet true true false = false := rfl

example : designationProcedureMet true true true = true := rfl
example : designationProcedureMet false true true = false := rfl

/- 原文
第二十三条　在饮用水水源保护区划定前已经依法批准设置的建设项目，因饮用水水源保护区划定或者保护区范围调整需要拆除或者关闭，导致所有者或者经营者的合法权益受到损害的，有关人民政府应当依法予以补偿。
-/

/- 既有项目的补偿条件。保护区划定前已依法批准设置的项目，因划定或范围调整需要拆除或关闭并致所有者或经营者合法权益受损时，有关政府应依法补偿。 -/
def compensationRequired (lawfullyApprovedBeforeDesignation dueToDesignation
    dueToBoundaryAdjustment demolitionRequired closureRequired
    ownerRightsHarmed operatorRightsHarmed : Bool) : Bool :=
  lawfullyApprovedBeforeDesignation && (dueToDesignation || dueToBoundaryAdjustment) &&
    (demolitionRequired || closureRequired) && (ownerRightsHarmed || operatorRightsHarmed)

theorem eitherAffectedPartyCanTriggerCompensation (owner operator : Bool) :
    compensationRequired true true false true false owner operator =
      (owner || operator) := rfl

example : compensationRequired true false true false true false true = true := rfl
example : compensationRequired false true false true false true false = false := rfl
example : compensationRequired true true false false true false false = false := rfl

end LocalLaw.«山西省».«临汾市».«临汾市饮用水水源保护条例»
