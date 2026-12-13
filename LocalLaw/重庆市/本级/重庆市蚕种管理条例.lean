import Std

/- 《重庆市蚕种管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2010-07-30，施行日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
-/

namespace LocalLaw.«重庆市».«本级».«重庆市蚕种管理条例»

/- 原文
第十条　加强原蚕种繁育体系的建设，确保推广品种的优良特性。育种单位应负责自育品种原原母种的保纯繁殖，以满足原种生产单位定期更换的需要。
-/

/- 蚕种繁育责任的行政层面。完善繁育体系，育种单位负责自育品种的原种保纯并保障生产单位定期更换。 -/
def silkwormBreederResponsibilities (maintainsBreedingSystem preservesPromotedTraits breederResponsibleForOwnVarieties providesRegularReplacement : Bool) : Bool :=
  maintainsBreedingSystem && preservesPromotedTraits && breederResponsibleForOwnVarieties && providesRegularReplacement

theorem silkwormBreederResponsibilitiesIff (maintainsBreedingSystem preservesPromotedTraits breederResponsibleForOwnVarieties providesRegularReplacement : Bool) :
    silkwormBreederResponsibilities maintainsBreedingSystem preservesPromotedTraits breederResponsibleForOwnVarieties providesRegularReplacement = true ↔ maintainsBreedingSystem = true ∧ preservesPromotedTraits = true ∧ breederResponsibleForOwnVarieties = true ∧ providesRegularReplacement = true := by
  simp [silkwormBreederResponsibilities, Bool.and_eq_true, and_assoc]

example : silkwormBreederResponsibilities true true true true = true := by decide
example : silkwormBreederResponsibilities false true true true = false := by decide
example : silkwormBreederResponsibilities true false true true = false := by decide
example : silkwormBreederResponsibilities true true false true = false := by decide
example : silkwormBreederResponsibilities true true true false = false := by decide

/- 原文
第十一条　育种单位选育的新品种，需要在市内布点试繁、试养的，应当在市蚕种管理机构指定的区域进行。
-/

/- 品种市内试繁试养区域。新品种需要市内布点试繁试养时须依蚕种管理机构指定区域。 -/
def silkwormTrialAreaCompliance (newVariety inCityTrialNeeded inAuthorityDesignatedArea : Bool) : Bool :=
  !(newVariety && inCityTrialNeeded) || (inAuthorityDesignatedArea)
theorem silkwormTrialAreaComplianceRequired (inAuthorityDesignatedArea : Bool) :
    silkwormTrialAreaCompliance true true inAuthorityDesignatedArea = true ↔ inAuthorityDesignatedArea = true := by
  simp [silkwormTrialAreaCompliance]
example : silkwormTrialAreaCompliance true true true = true := by decide
example : silkwormTrialAreaCompliance true true false = false := by decide

/- 原文
第二十条　原蚕种由市蚕种管理机构选择具备条件的蚕种生产、科研、教学单位，严格按市统一计划繁殖生产。
-/

/- 原蚕种生产行政安排。由市蚕种机构选择具备条件的生产、科研、教学单位，统一计划生产。 -/
def silkwormParentStockGovernance (selectedByMunicipalAgency qualifiedOrganization productionResearchOrTeachingOrganization followsUnifiedMunicipalPlan : Bool) : Bool :=
  selectedByMunicipalAgency && qualifiedOrganization && productionResearchOrTeachingOrganization && followsUnifiedMunicipalPlan

theorem silkwormParentStockGovernanceIff (selectedByMunicipalAgency qualifiedOrganization productionResearchOrTeachingOrganization followsUnifiedMunicipalPlan : Bool) :
    silkwormParentStockGovernance selectedByMunicipalAgency qualifiedOrganization productionResearchOrTeachingOrganization followsUnifiedMunicipalPlan = true ↔ selectedByMunicipalAgency = true ∧ qualifiedOrganization = true ∧ productionResearchOrTeachingOrganization = true ∧ followsUnifiedMunicipalPlan = true := by
  simp [silkwormParentStockGovernance, Bool.and_eq_true, and_assoc]

example : silkwormParentStockGovernance true true true true = true := by decide
example : silkwormParentStockGovernance false true true true = false := by decide
example : silkwormParentStockGovernance true false true true = false := by decide
example : silkwormParentStockGovernance true true false true = false := by decide
example : silkwormParentStockGovernance true true true false = false := by decide

/- 原文
第二十四条　蚕种生产单位和蚕种冷库应严格执行《重庆市蚕种质量标准》和《重庆市蚕种生产技术操作规程》，确保蚕种质量。
-/

/- 蚕种质量的管理要求。生产单位及冷库遵循质量标准和技术规程，保证质量。 -/
def silkwormQualityGovernance (appliesToCoveredProductionOrStorageUnit followsMunicipalQualityStandard followsMunicipalProceduralRules ensuresQuality : Bool) : Bool :=
  appliesToCoveredProductionOrStorageUnit && followsMunicipalQualityStandard && followsMunicipalProceduralRules && ensuresQuality

theorem silkwormQualityGovernanceIff (appliesToCoveredProductionOrStorageUnit followsMunicipalQualityStandard followsMunicipalProceduralRules ensuresQuality : Bool) :
    silkwormQualityGovernance appliesToCoveredProductionOrStorageUnit followsMunicipalQualityStandard followsMunicipalProceduralRules ensuresQuality = true ↔ appliesToCoveredProductionOrStorageUnit = true ∧ followsMunicipalQualityStandard = true ∧ followsMunicipalProceduralRules = true ∧ ensuresQuality = true := by
  simp [silkwormQualityGovernance, Bool.and_eq_true, and_assoc]

example : silkwormQualityGovernance true true true true = true := by decide
example : silkwormQualityGovernance false true true true = false := by decide
example : silkwormQualityGovernance true false true true = false := by decide
example : silkwormQualityGovernance true true false true = false := by decide
example : silkwormQualityGovernance true true true false = false := by decide

/- 原文
第三十二条　市蚕种检验机构负责组织全市原种、普通蚕种及运输进出本市蚕种的质量检验、检疫和蚕种质量纠纷的仲裁检验。
-/

/- 市检验机构质量职责。负责原种普通种、市际运输种检验检疫以及质量纠纷仲裁检验。 -/
def silkwormInspectionMandate (parentStockInspection ordinaryStockInspection shipmentsInspected performsQuarantine qualityDisputeArbitrationTesting : Bool) : Bool :=
  parentStockInspection && ordinaryStockInspection && shipmentsInspected && performsQuarantine && qualityDisputeArbitrationTesting

theorem silkwormInspectionMandateIff (parentStockInspection ordinaryStockInspection shipmentsInspected performsQuarantine qualityDisputeArbitrationTesting : Bool) :
    silkwormInspectionMandate parentStockInspection ordinaryStockInspection shipmentsInspected performsQuarantine qualityDisputeArbitrationTesting = true ↔ parentStockInspection = true ∧ ordinaryStockInspection = true ∧ shipmentsInspected = true ∧ performsQuarantine = true ∧ qualityDisputeArbitrationTesting = true := by
  simp [silkwormInspectionMandate, Bool.and_eq_true, and_assoc]

example : silkwormInspectionMandate true true true true true = true := by decide
example : silkwormInspectionMandate false true true true true = false := by decide
example : silkwormInspectionMandate true false true true true = false := by decide
example : silkwormInspectionMandate true true false true true = false := by decide
example : silkwormInspectionMandate true true true false true = false := by decide
example : silkwormInspectionMandate true true true true false = false := by decide

/- 原文
第三十三条　凡生产供应的蚕种，必须经市蚕种检验机构按照《重庆市蚕种质量标准》进行检验、检疫。检验、检疫合格的，发给《蚕种质量合格证》。
检验、检疫不合格的蚕种不得调运、入库、出库、供应。市蚕种质量检验机构或市蚕种管理机构应监督蚕种生产、冷藏、供应单位就地销毁不合格蚕种。
进出口蚕种的检疫，按《中华人民共和国进出境动植物检疫法》的规定执行。
-/

/- 检验及调运管理。本地生产供应须经市检验机构依法检验检疫，合格发证；不合格不得调运、入库、出库或供应并由主管机构监督依法处置，进出口依国家检疫法。 -/
def eligibleSilkwormCertificate (municipalInspection qualityPass quarantinePass : Bool) : Bool :=
  municipalInspection && qualityPass && quarantinePass
def blockedSilkwormMovement (qualityPass quarantinePass : Bool) : Bool := !(qualityPass && quarantinePass)
theorem silkwormCertificateRequirements (municipalInspection qualityPass quarantinePass : Bool) :
    eligibleSilkwormCertificate municipalInspection qualityPass quarantinePass = true ↔
    municipalInspection = true ∧ qualityPass = true ∧ quarantinePass = true := by
  simp [eligibleSilkwormCertificate, Bool.and_eq_true, and_assoc]
example : eligibleSilkwormCertificate true true true = true := by decide
example : eligibleSilkwormCertificate true true false = false := by decide
example : blockedSilkwormMovement true false = true := by decide

/- 原文
第三十四条　蚕种质量检验员应当具备以下条件：
（一）具有中专以上的文化水平；
（二）从事蚕种专职检验、检疫工作三年以上；
（三）经市蚕种质量检验机构专业技术培训、考试合格。
市蚕种质量检验员，由市蚕种行政主管部门发给蚕种质量检验员证，依法从事蚕种质量检验。
蚕种生产、供应、冷藏单位的检验人员，由市蚕种质量检验机构发给蚕种质量检验员上岗证，对本单位蚕种进行质量控制。
-/

/- 检验员资格与发证。资格要求达到中专、至少三年专职检验检疫经历及培训考试合格；市级证和单位上岗证分别由相应机关发放。 -/
def silkwormInspectorQualified (secondaryVocationalEducation trainingAndExamPassed : Bool)
    (years : Nat) : Bool := secondaryVocationalEducation && trainingAndExamPassed && decide (3 ≤ years)
inductive InspectorCredentialIssuer where
  | municipalAdministrativeAuthority | municipalInspectionInstitution
  deriving DecidableEq
def silkwormCredentialIssuer (municipalInspector : Bool) : InspectorCredentialIssuer :=
  if municipalInspector then .municipalAdministrativeAuthority else .municipalInspectionInstitution
theorem minimumSilkwormInspectionExperience (years : Nat) :
    silkwormInspectorQualified true true years = true ↔ 3 ≤ years := by simp [silkwormInspectorQualified]
example : silkwormInspectorQualified true true 3 = true := by decide
example : silkwormInspectorQualified true true 2 = false := by decide
example : silkwormCredentialIssuer false = .municipalInspectionInstitution := by decide

end LocalLaw.«重庆市».«本级».«重庆市蚕种管理条例»
