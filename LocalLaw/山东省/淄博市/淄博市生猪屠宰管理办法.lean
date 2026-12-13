import Std

/- 《淄博市生猪屠宰管理办法》
淄博市人民代表大会常务委员会 · 索引公布日 2018-09-25，施行日 2018-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市生猪屠宰管理办法»

/- 原文
第八条　定点屠宰厂（场）应当建立健全生猪屠宰加工、检疫检验、定期消毒、财务、统计制度。
-/

/- 定点屠宰厂制度管理。定点屠宰厂应健全屠宰加工、检疫检验、定期消毒、财务和统计制度 -/
def slaughterSystemsBreach (designated processing inspection sanitation accounts statistics : Bool) : Bool :=
  designated && !(processing && inspection && sanitation && accounts && statistics)

theorem missingStatisticsSystemViolatesDesignatedFacilityDuty :
    slaughterSystemsBreach true true true true true false = true := by decide

example : slaughterSystemsBreach true true false true true true = true := by decide
example : slaughterSystemsBreach true true true true true true = false := by decide

/- 原文
第十一条　定点屠宰厂（场）屠宰的生猪，必须具有生猪产地动物卫生监督机构出具的检疫证明。
定点屠宰厂（场）的屠宰检疫，由动物卫生监督机构负责，其中国家确定实行自行检疫的肉联厂、屠宰厂的检疫，由厂方自行负责，并接受动物卫生监督机构的监督。经检疫合格的的生猪产品，必须出具动物卫生监督机构统一的检疫证明，并加盖验讫标志。
-/

/- 检疫证明和职责。定点屠宰的生猪须有产地动物卫生监督机构的检疫证明；自行检疫须经国家确定并接受监督；检疫合格产品须有统一证明和验讫标志 -/
inductive SlaughterInspectionParty where
  | animalHealthAgency | plantUnderAgencyOversight
  deriving DecidableEq

def slaughterInspectionParty (nationallyDesignatedSelfInspection : Bool) : SlaughterInspectionParty :=
  if nationallyDesignatedSelfInspection then .plantUnderAgencyOversight else .animalHealthAgency

def slaughterCertificateBreach (designated originCertificate passed uniformCertificate inspectionMark : Bool) : Bool :=
  designated && (!originCertificate || (passed && !(uniformCertificate && inspectionMark)))

theorem designatedSelfInspectionRemainsUnderOversight :
    slaughterInspectionParty true = .plantUnderAgencyOversight := by decide

example : slaughterInspectionParty false = .animalHealthAgency := by decide
example : slaughterCertificateBreach true true true true false = true := by decide
example : slaughterCertificateBreach true true true true true = false := by decide

/- 原文
第十四条　国家确定实行自行检疫、检验的单位应当根据检疫、检验任务，配备相应的检疫、检验人员和必要的检疫、检验设施。
-/

/- 自行检疫检验的人员设施。国家确定自行检疫检验的单位须配备任务对应人员和必要设施 -/
def selfInspectionStaffingBreach (nationallyDesignated assignedStaff necessaryFacilities : Bool) : Bool :=
  nationallyDesignated && !(assignedStaff && necessaryFacilities)

theorem missingFacilitiesViolatesSelfInspectionDuty :
    selfInspectionStaffingBreach true true false = true := by decide

example : selfInspectionStaffingBreach true false true = true := by decide
example : selfInspectionStaffingBreach true true true = false := by decide

/- 原文
第二十三条　市场销售的生猪产品未按规定进行检疫或者检疫不合格的，或者未经肉品品质检验或者经检验不合格的，由食品药品监督管理部门依法给予处罚。
-/

/- 生猪产品销售处罚条件。市场销售的生猪产品检疫不符合规定或不合格，或未经肉品品质检验或检验不合格，由食品药品监督管理部门依法处罚 -/
def porkMarketPenaltyApplies (marketSale properQuarantine quarantinePassed qualityInspected qualityPassed : Bool) : Bool :=
  marketSale && !(properQuarantine && quarantinePassed && qualityInspected && qualityPassed)

theorem saleWithoutQualityInspectionTriggersPenalty :
    porkMarketPenaltyApplies true true true false false = true := by decide

example : porkMarketPenaltyApplies true false true true true = true := by decide
example : porkMarketPenaltyApplies true true true true true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市生猪屠宰管理办法»
