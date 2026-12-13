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


/- 《湘西土家族苗族自治州野外用火管理若干规定》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2024-12-25
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449d3ef041060
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州野外用火管理若干规定».Extra1

/- 原文
第一条　为了有效管理野外用火行为，预防森林火灾，保护州内生态资源和人民财产安全，根据有关法律法规，制定本规定。
-/

/- 制定目的。野外用火管理制度的目的包括预防森林火灾并保护州内生态资源和人民财产安全 -/
def fitsWildfireRegulationPurpose (regulatesOutdoorFire preventsForestFire protectsEcology protectsProperty : Bool) : Bool :=
  regulatesOutdoorFire && preventsForestFire && protectsEcology && protectsProperty

theorem fitsWildfireRegulationPurposeRequiresProtectsProperty (regulatesOutdoorFire preventsForestFire protectsEcology : Bool) :
    fitsWildfireRegulationPurpose regulatesOutdoorFire preventsForestFire protectsEcology false = false := by simp [fitsWildfireRegulationPurpose]

example : fitsWildfireRegulationPurpose true true true true = true := by decide
example : fitsWildfireRegulationPurpose true true true false = false := by decide

/- 原文
第二条　本规定适用于本行政区内森林防火区、农业生产区的野外用火管理监督活动。
森林防火区，是指林地及距离林地边缘不少于三十米范围内的区域。具体范围由县（市）人民政府划定，并向社会公布。自然保护区、森林公园、地质公园、风景名胜区、湿地公园和国有林场及重点水源涵养林为重点森林防火区，实行全年森林防火，全年为森林防火期。其它区域为一般森林防火区。
农业生产区，是指城市建成区、森林防火区之外的农业生产区域。
-/

/- 监督管理地域范围。州内森林防火区或农业生产区的野外用火管理监督活动适用本规定 -/
inductive OutdoorManagementArea where
  | forestPrevention | agriculturalProduction | other

def outdoorRuleApplies (inPrefecture outdoorFireOversight : Bool)
    (area : OutdoorManagementArea) : Bool :=
  inPrefecture && outdoorFireOversight && (match area with
  | .forestPrevention | .agriculturalProduction => true
  | .other => false)

theorem outsidePrefectureExcluded (outdoorFireOversight : Bool) (area : OutdoorManagementArea) :
    outdoorRuleApplies false outdoorFireOversight area = false := by
  simp [outdoorRuleApplies]

example : outdoorRuleApplies true true .agriculturalProduction = true := by decide
example : outdoorRuleApplies true true .other = false := by decide

/- 原文
第三条　州、县（市）人民政府统一领导本行政区域内野外用火管理监督工作。
林业部门负责组织指导森林防火区的野外用火管理监督工作；农业农村部门负责农业生产区的野外农事用火安全监督和指导工作。
应急管理、公安、生态环境及其他部门在各自职责范围内负责野外用火分区、分类管理及监督等工作。
-/

/- 林业与农业农村部门的指导分工。林业部门负责森林防火区，农业农村部门负责农业生产区农事用火监督指导 -/
inductive FireOversightArea where
  | forestPrevention | agriculturalActivity

inductive FireOversightDepartment where
  | forestry | agricultureAndRuralAffairs
  deriving DecidableEq

def provinceAreaDepartment (area : FireOversightArea) : FireOversightDepartment :=
  match area with
  | .forestPrevention => .forestry
  | .agriculturalActivity => .agricultureAndRuralAffairs

theorem forestAreaAssignedToForestry :
    provinceAreaDepartment .forestPrevention = .forestry := rfl

example : provinceAreaDepartment .agriculturalActivity = .agricultureAndRuralAffairs := by decide
example : provinceAreaDepartment .agriculturalActivity ≠ .forestry := by decide

/- 原文
第四条　乡（镇）人民政府、街道办事处负责辖区内野外用火的管理监督工作，定期组织防火演练，并在春节、清明、中元等传统节日和春种秋收野外用火集中期间开展安全野外用火宣传。
村（居）民委员会负责协助做好本辖区内有关野外用火管理监督工作。
-/

/- 乡镇街道宣传职责。乡镇政府和街道办在传统节日以及春种秋收野外用火集中期间开展安全宣传 -/
def seasonalPublicityDutiesMet (traditionalFestivalPublicity springSowingPublicity autumnHarvestPublicity : Bool) : Bool :=
  traditionalFestivalPublicity && springSowingPublicity && autumnHarvestPublicity

theorem seasonalPublicityDutiesMetRequiresTraditionalFestivalPublicity (springSowingPublicity autumnHarvestPublicity : Bool) :
    seasonalPublicityDutiesMet false springSowingPublicity autumnHarvestPublicity = false := by simp [seasonalPublicityDutiesMet]

example : seasonalPublicityDutiesMet true true true = true := by decide
example : seasonalPublicityDutiesMet false true true = false := by decide

/- 原文
第五条　对限制（无）民事行为能力人负有监护责任的组织和个人，应当依法履行监护职责，加强对被监护人野外用火安全日常性教育和监督。
-/

/- 监护职责。负监护责任的组织个人应依法履责，并加强被监护人日常野外用火安全教育和监督 -/
def guardianEducationSupervisionMet (performsLawfulGuardianship dailyEducation dailySupervision : Bool) : Bool :=
  performsLawfulGuardianship && dailyEducation && dailySupervision

theorem guardianEducationSupervisionMetRequiresDailySupervision (performsLawfulGuardianship dailyEducation : Bool) :
    guardianEducationSupervisionMet performsLawfulGuardianship dailyEducation false = false := by simp [guardianEducationSupervisionMet]

example : guardianEducationSupervisionMet true true true = true := by decide
example : guardianEducationSupervisionMet true true false = false := by decide

/- 原文
第六条　单位和个人在重点森林防火区禁止野外用火，确因防治病虫鼠害、冻害、造林抚育、工程建设等特殊情况需用火的，应当经县（市）人民政府批准。
一般森林防火区在森林防火期内禁止野外用火，确因实际情况需要用火的，县（市）人民政府可以委托乡（镇）人民政府、街道办事处批准。
-/

/- 重点森林防火区行政审批。重点森林防火区所列特殊情形需用火的，应经县市人民政府批准。模型仅核验该款治理条件 -/
def keyAreaExceptionApproved (specialNeed countyApproved : Bool) : Bool :=
  specialNeed && countyApproved

theorem keyAreaRequiresCountyApproval (specialNeed : Bool) :
    keyAreaExceptionApproved specialNeed false = false := by
  simp [keyAreaExceptionApproved]

example : keyAreaExceptionApproved true true = true := by decide
example : keyAreaExceptionApproved true false = false := by decide

/- 原文
第七条　单位和个人在农业生产区进行焚烧秸秆、荒草等容易引发森林火灾的农事野外用火行为，应当提前向村（居）民委员会报告。用火过程中，遵守用火规定；用火结束后，检查清理完用火现场。
村（居）民委员会应当将收到的用火报告送乡（镇）人民政府、街道办事处备案，并组织人员现场监督用火行为。
-/

/- 村居委会收到报告后的职责。收到农业生产区农事野外用火报告后，村居委会送交乡镇政府或街道办备案，并组织现场监督 -/
def villageReportProcessingComplete (forwardedForFiling arrangedOnSiteSupervision : Bool) : Bool :=
  forwardedForFiling && arrangedOnSiteSupervision

theorem villageReportProcessingCompleteRequiresForwardedForFiling (arrangedOnSiteSupervision : Bool) :
    villageReportProcessingComplete false arrangedOnSiteSupervision = false := by simp [villageReportProcessingComplete]

example : villageReportProcessingComplete true true = true := by decide
example : villageReportProcessingComplete false true = false := by decide

/- 原文
第十条　违反本法规第六条规定，未经批准擅自野外用火的，由乡（镇）人民政府、街道办事处依法处理；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
-/

/- 未经审批的违法行为处理。违反第六条擅自野外用火，由乡镇政府或街道办依法处理，造成损失的依法承担赔偿责任 -/
def compensationTriggered (violatesArticleSix causedLoss : Bool) : Bool :=
  violatesArticleSix && causedLoss

theorem lossFromArticleSixViolationTriggersCompensation (causedLoss : Bool) :
    compensationTriggered true causedLoss = causedLoss := by simp [compensationTriggered]

example : compensationTriggered true true = true := by decide
example : compensationTriggered true false = false := by decide

/- 原文
第十一条　本规定自2024年12月25日起施行。
-/

/- 施行日。对有效民用日期使用年月日整数序，界定此归档文本的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fireEffectiveFrom (date : Nat) : Bool := decide (20241225 ≤ date)

theorem fireEffectiveFromFirstDay : fireEffectiveFrom 20241224 = false ∧ fireEffectiveFrom 20241225 = true := by
  decide

example : fireEffectiveFrom 20241225 = true := by decide
example : fireEffectiveFrom 20241224 = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州野外用火管理若干规定».Extra1
