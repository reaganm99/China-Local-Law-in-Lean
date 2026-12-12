import Std

/- 《湘西土家族苗族自治州野外用火管理若干规定》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2024-12-25
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449d3ef041060
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州野外用火管理若干规定»

/- 原文
第八条　州、县（市）人民政府应当建立野外用火管理研判会商、联防联控和信息共享机制，协调责任单位、责任企业的联防联控工作。
县（市）、乡（镇）人民政府、街道办事处与相邻县（市）、乡（镇）人民政府、街道办事处之间应当建立野外用火联防联控和信息共享机制。
乡（镇）人民政府、街道办事处支持村（居）民委员会建立以户为单位的野外用火联防联控机制、组织人员开展巡林巡山巡村工作。
-/

/- 分级协同。区分州县统筹、相邻地方协同与乡镇街道支持村居。 -/
inductive GovernmentLevel where
  | prefecture | county | township | subdistrict
  deriving DecidableEq

structure CoordinationDuties where
  consultation : Bool
  jointControl : Bool
  informationSharing : Bool
  coordinateResponsibleEntities : Bool
  neighboringJointControl : Bool
  neighboringInformationSharing : Bool
  supportVillageMechanismsAndPatrols : Bool
  deriving DecidableEq

def coordinationDuties (level : GovernmentLevel) (hasNeighbor : Bool) :
    CoordinationDuties :=
  let overall := decide (level = .prefecture ∨ level = .county)
  let localSupport := decide (level = .township ∨ level = .subdistrict)
  let neighboring := hasNeighbor && (decide (level = .county) || localSupport)
  ⟨overall, overall, overall, overall, neighboring, neighboring, localSupport⟩

theorem county_coordination (hasNeighbor : Bool) :
    coordinationDuties .county hasNeighbor =
      ⟨true, true, true, true, hasNeighbor, hasNeighbor, false⟩ := by
  cases hasNeighbor <;> decide

example : (coordinationDuties .township true).supportVillageMechanismsAndPatrols =
    true := by decide
example : (coordinationDuties .prefecture true).neighboringInformationSharing =
    false := by decide

/- 原文
第九条　县（市）人民政府应当制定违规野外用火举报奖励办法。明确举报方式，对公民、法人和其他组织属实的举报行为予以奖励，对野外用火管理工作有突出表现的单位和个人予以表彰。
-/

/- 举报奖励与表彰。县级政府制定办法、明确举报方式，按举报是否属实和工作表现分别确定奖励和表彰。 -/
inductive Reporter where
  | citizen | legalPerson | otherOrganization
  deriving DecidableEq

structure AwardDuties where
  makeCountyMeasures : Bool
  specifyReportingChannels : Bool
  rewardReport : Bool
  recognizePerformance : Bool
  deriving DecidableEq

def awardDuties (report : Option Reporter) (verified outstanding : Bool) :
    AwardDuties :=
  ⟨true, true, report.isSome && verified, outstanding⟩

theorem recognition_independent_of_report (report : Option Reporter)
    (verified outstanding : Bool) :
    (awardDuties report verified outstanding).recognizePerformance = outstanding ∧
    (awardDuties report false outstanding).rewardReport = false := by
  constructor
  · rfl
  · cases report <;> rfl

example : (awardDuties (some .legalPerson) true false).rewardReport = true := by decide
example : (awardDuties (some .otherOrganization) false true).rewardReport = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州野外用火管理若干规定»
