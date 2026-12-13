import Std

/- 《北京市实验动物管理条例》
国家库镜像公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实验动物管理条例»

/- 原文 · 第三十五条
第三十五条　违反本条例第六条第三款规定，未取得实验动物生产许可证、实验动物使用许可证或者许可证已过期，从事实验动物工作的，由市科学技术部门责令停止违法行为，处五万元以上十万元以下的罚款；对责任人员由其所在单位或者上级主管部门给予处分。
-/

/-- 1 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount35 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset35 (fen : Nat) :
    (amount35 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount35, decide_eq_true_eq] <;> omega

example : (amount35 1 4999999, amount35 1 5000000, amount35 1 10000000, amount35 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十八条
第三十八条　违反本条例第二十九条第三款规定，将使用后的实验动物流入市场的，由市科学技术部门责令改正，处三万元以上五万元以下的罚款；情节严重的，吊销实验动物生产许可证、实验动物使用许可证。法律、法规另有规定的，从其规定。
-/

/-- 1 号「三万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 2999999, amount38 1 3000000, amount38 1 5000000, amount38 1 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实验动物管理条例»


/- 《北京市实验动物管理条例》
北京市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
-/

namespace LocalLaw.«北京市».«本级».«北京市实验动物管理条例».Extra1

/- 原文
第一条　为了加强实验动物的管理工作，保证实验动物和动物实验的质量，适应科学研究、经济建设与社会发展需要，维护生物安全和公共卫生安全，根据有关法律、行政法规，结合本市实际情况，制定本条例。
-/

/- 管理和质量目的。加强实验动物管理，保证实验动物及动物实验质量并维护公共卫生安全 -/
def animalRegulationAims (strongerGovernance animalAndExperimentQuality publicHealthProtection : Bool) : Bool :=
  strongerGovernance && animalAndExperimentQuality && publicHealthProtection

theorem animalRegulationAimsBoundary :
    animalRegulationAims true true true = true ∧ animalRegulationAims true true false = false := by decide

example : animalRegulationAims true true true = true := by decide
example : animalRegulationAims true true false = false := by decide

/- 原文
第二条　本条例所称实验动物，是指经人工饲养、繁育，对其携带的微生物及寄生虫实行控制，遗传背景明确或者来源清楚的，应用于科学研究、教学、生产和检定以及其他科学实验的动物。
根据对微生物和寄生虫的控制，实验动物分为普通级、无特定病原体级和无菌级。
-/

/- 法定定义的用途与来源条件。用于列明科研教学生产检定等活动，人工饲养繁育并满足法定管控及来源要求 -/
def regulatedAnimalScope (captiveBred statutoryControlCondition knownGeneticBackground clearProvenance listedScientificUse : Bool) : Bool :=
  captiveBred && statutoryControlCondition && (knownGeneticBackground || clearProvenance) && listedScientificUse

theorem regulatedAnimalScopeBoundary :
    regulatedAnimalScope true true true true true = true ∧ regulatedAnimalScope true true true true false = false := by decide

example : regulatedAnimalScope true true true true true = true := by decide
example : regulatedAnimalScope true true true true false = false := by decide

/- 原文
第四条　实验动物的管理工作，应当协调统一，加强规划，合理分工，资源共享，有利于市场规范，促进实验动物的科学研究、生产和使用。
-/

/- 行政管理原则。协调统一、加强规划、合理分工和资源共享 -/
def animalManagementPrinciples (coordinatedManagement planned dutiesDistributed resourcesShared : Bool) : Bool :=
  coordinatedManagement && planned && dutiesDistributed && resourcesShared

theorem animalManagementPrinciplesBoundary :
    animalManagementPrinciples true true true true = true ∧ animalManagementPrinciples true true true false = false := by decide

example : animalManagementPrinciples true true true true = true := by decide
example : animalManagementPrinciples true true true false = false := by decide

/- 原文
第七条　从事实验动物工作的单位和个人，应当维护动物福利，保障生物安全，防止环境污染。
-/

/- 单位和个人的福利和环保职责。从事实验动物工作者履行维护动物福利和防止环境污染等义务 -/
def animalWelfareAndEnvironment (performsAnimalWork protectsWelfare preventsPollution : Bool) : Bool :=
  performsAnimalWork && protectsWelfare && preventsPollution

theorem animalWelfareAndEnvironmentBoundary :
    animalWelfareAndEnvironment true true true = true ∧ animalWelfareAndEnvironment true true false = false := by decide

example : animalWelfareAndEnvironment true true true = true := by decide
example : animalWelfareAndEnvironment true true false = false := by decide

/- 原文
第八条　管理实验动物工作的部门，应当对在实验动物工作中做出突出贡献的单位和个人，给予表彰和奖励。
-/

/- 表彰和奖励条件。管理部门给予作出突出贡献的单位个人表彰奖励 -/
def animalWorkAwardEligibility (responsibleDepartment unitOrPerson outstandingContribution : Bool) : Bool :=
  responsibleDepartment && unitOrPerson && outstandingContribution

theorem animalWorkAwardEligibilityBoundary :
    animalWorkAwardEligibility true true true = true ∧ animalWorkAwardEligibility true true false = false := by decide

example : animalWorkAwardEligibility true true true = true := by decide
example : animalWorkAwardEligibility true true false = false := by decide

/- 原文
第九条　从事实验动物工作的单位，应当配备科技人员，有实验动物管理机构负责涉及实验动物项目的管理；成立实验动物福利伦理委员会，对涉及实验动物的项目进行独立、公正、科学的福利伦理审查。
涉及实验动物的项目应当通过实验动物福利伦理委员会的审查，并接受其监督。
-/

/- 机构和伦理审查。单位设管理机构与福利伦理委员会，涉及实验动物项目通过委员会审查并受其监督 -/
def ethicalApprovalRequired (coveredProject reviewPassed subjectToCommitteeOversight : Bool) : Bool :=
  coveredProject && reviewPassed && subjectToCommitteeOversight

theorem ethicalApprovalRequiredBoundary :
    ethicalApprovalRequired true true true = true ∧ ethicalApprovalRequired true true false = false := by decide

example : ethicalApprovalRequired true true true = true := by decide
example : ethicalApprovalRequired true true false = false := by decide

/- 原文
第十一条　从事实验动物工作的单位，应当组织技术工人参加技术等级考核；对从事实验动物工作的专业技术人员，根据其岗位特点和专业水平评定、晋升专业技术职务。
-/

/- 技术工人等级考核。从事实验动物工作单位组织技术工人参加技术等级考核 -/
def workerAssessment (animalWorkUnit technicalWorker organizedGradeAssessment : Bool) : Bool :=
  animalWorkUnit && technicalWorker && organizedGradeAssessment

theorem workerAssessmentBoundary :
    workerAssessment true true true = true ∧ workerAssessment true true false = false := by decide

example : workerAssessment true true true = true := by decide
example : workerAssessment true true false = false := by decide

/- 原文
第十二条　从事实验动物工作的单位，应当采取防护措施，保证从业人员的健康与安全，组织从业人员每年进行身体检查，及时调整健康状况不宜从事实验动物工作的人员。
-/

/- 工作人员健康管理。单位组织从业人员每年体检，健康不适宜人员及时调整 -/
def annualWorkerHealthCheck (animalWorkUnit yearlyCheck unfitForWork timelyReassigned : Bool) : Bool :=
  animalWorkUnit && yearlyCheck && (!unfitForWork || timelyReassigned)

theorem annualWorkerHealthCheckBoundary :
    annualWorkerHealthCheck true true true true = true ∧ annualWorkerHealthCheck true true true false = false := by decide

example : annualWorkerHealthCheck true true true true = true := by decide
example : annualWorkerHealthCheck true true true false = false := by decide

/- 原文
第十三条　从事实验动物工作的人员，应当遵守实验动物管理的各项规定。
-/

/- 从业人员适用的规章。从事实验动物工作人员应遵守管理规定 -/
def workerAdministrativeCompliance (worker performingAnimalWork : Bool) : Bool :=
  worker && performingAnimalWork

theorem workerAdministrativeComplianceBoundary :
    workerAdministrativeCompliance true true = true ∧ workerAdministrativeCompliance true false = false := by decide

example : workerAdministrativeCompliance true true = true := by decide
example : workerAdministrativeCompliance true false = false := by decide

/- 原文
第十四条　取得实验动物许可证的单位和个人，生产或者使用实验用犬的，免交管理服务费。
-/

/- 管理服务费豁免。持证单位或个人生产或使用实验用犬免管理服务费 -/
def dogServiceFeeWaiver (holdsLaboratoryAnimalLicense producesLabDogs usesLabDogs : Bool) : Bool :=
  holdsLaboratoryAnimalLicense && (producesLabDogs || usesLabDogs)

theorem dogServiceFeeWaiverBoundary :
    dogServiceFeeWaiver true true true = true ∧ dogServiceFeeWaiver false true true = false := by decide

example : dogServiceFeeWaiver true true true = true := by decide
example : dogServiceFeeWaiver false true true = false := by decide

/- 原文
第十五条　从事实验动物保种、繁育、供应、运输、经营以及实验动物相关产品生产、供应的单位和个人，应当按照实验动物生产许可证许可范围开展活动，提供合格的实验动物及相关产品。
-/

/- 生产许可活动范围。列明活动在生产许可证范围内进行，供应合格动物及相关产品 -/
def productionLicenseCompliance (coveredActivity withinProductionLicense qualifiedSupply : Bool) : Bool :=
  coveredActivity && withinProductionLicense && qualifiedSupply

theorem productionLicenseComplianceBoundary :
    productionLicenseCompliance true true true = true ∧ productionLicenseCompliance true true false = false := by decide

example : productionLicenseCompliance true true true = true := by decide
example : productionLicenseCompliance true true false = false := by decide

/- 原文
第十六条　实验动物生产环境设施应当符合相应等级实验动物标准要求。
不同等级、不同品种的实验动物，应当按照相应的标准，在不同的环境设施中分别管理，使用合格的饲料、笼具、垫料等用品。
-/

/- 生产设施等级要求。实验动物生产环境设施符合相应等级标准 -/
def animalFacilityStandardsApply (productionFacility meetsCorrespondingStandard : Bool) : Bool :=
  productionFacility && meetsCorrespondingStandard

theorem animalFacilityStandardsApplyBoundary :
    animalFacilityStandardsApply true true = true ∧ animalFacilityStandardsApply true false = false := by decide

example : animalFacilityStandardsApply true true = true := by decide
example : animalFacilityStandardsApply true false = false := by decide

/- 原文
第十七条　从事实验动物保种、繁育的单位和个人，应当采用国内、国际公认的品种、品系和标准的繁育方法。
为补充种源、开发实验动物新品种或者科学研究需要捕捉野生动物的，应当按照有关法律、行政法规的规定办理。
-/

/- 捕捉野生动物依法办理。因种源补充、开发品种或科研需要捕捉野生动物须依法办理 -/
def wildCaptureLegalProcedure (capturesWildAnimals replenishesSources developsVariety scientificResearch : Bool) : Bool :=
  capturesWildAnimals && (replenishesSources || developsVariety || scientificResearch)

theorem wildCaptureLegalProcedureBoundary :
    wildCaptureLegalProcedure true true true true = true ∧ wildCaptureLegalProcedure false true true true = false := by decide

example : wildCaptureLegalProcedure true true true true = true := by decide
example : wildCaptureLegalProcedure false true true true = false := by decide

/- 原文
第十九条　从事实验动物及相关产品生产的单位和个人，供应实验动物及相关产品时，应当提供质量合格证明。合格证明应当标明实验动物或者相关产品的确切名称、等级、数量、质量检测情况、购买单位名称、使用单位名称、供应日期、许可证编号等内容，由供应单位负责人签字并加盖公章。
-/

/- 合格证明随附及签章。供货应随附质量合格证明，供应单位负责人签字并加盖公章 -/
def supplyCertificateRequired (suppliesAnimalsOrProducts certificateProvided signedBySupplierHead officialSeal : Bool) : Bool :=
  suppliesAnimalsOrProducts && certificateProvided && signedBySupplierHead && officialSeal

theorem supplyCertificateRequiredBoundary :
    supplyCertificateRequired true true true true = true ∧ supplyCertificateRequired true true true false = false := by decide

example : supplyCertificateRequired true true true true = true := by decide
example : supplyCertificateRequired true true true false = false := by decide

/- 原文
第二十条　实验动物的进口与出口管理，按照国家有关规定办理。
-/

/- 进出口规范适用。实验动物的进口或出口按照国家规定办理 -/
def nationalTradeRulesApply (laboratoryAnimal importing exporting : Bool) : Bool :=
  laboratoryAnimal && (importing || exporting)

theorem nationalTradeRulesApplyBoundary :
    nationalTradeRulesApply true true true = true ∧ nationalTradeRulesApply false true true = false := by decide

example : nationalTradeRulesApply true true true = true := by decide
example : nationalTradeRulesApply false true true = false := by decide

/- 原文
第二十一条　利用实验动物从事科研、检定、检验等活动，以及以实验动物为原料或者载体进行相关产品生产或者经营的单位和个人，应当按照实验动物使用许可证许可范围开展活动，使用合格的实验动物。
利用实验动物从事教学示教活动，应当使用合格的实验动物。
-/

/- 使用许可及教学合格条件。科研检定检验及特定生产经营依使用许可证并使用合格动物，教学也须使用合格动物 -/
def animalUseLicenseCompliance (qualifiedAnimal coveredCommercialOrResearchUse withinUseLicense teaching : Bool) : Bool :=
  qualifiedAnimal && ((coveredCommercialOrResearchUse && withinUseLicense) || teaching)

theorem animalUseLicenseComplianceBoundary :
    animalUseLicenseCompliance true true true true = true ∧ animalUseLicenseCompliance false true true true = false := by decide

example : animalUseLicenseCompliance true true true true = true := by decide
example : animalUseLicenseCompliance false true true true = false := by decide

/- 原文
第二十二条　动物实验环境设施应当符合相应等级实验动物标准要求，使用合格的饲料、笼具、垫料等用品。
涉及病原微生物、放射性物质和有毒有害化学品等有特殊要求的动物实验室，除符合实验动物管理规定外，还应当符合国家关于病原微生物、放射性物质、有毒有害化学品的相关管理要求。
-/

/- 实验室额外管理要求。涉及条列特殊要求的实验室除实验动物管理规定外还须符合国家相关规定 -/
def additionalNationalManagementApplies (animalLaboratory subjectToSpecialLegalRequirements : Bool) : Bool :=
  animalLaboratory && subjectToSpecialLegalRequirements

theorem additionalNationalManagementAppliesBoundary :
    additionalNationalManagementApplies true true = true ∧ additionalNationalManagementApplies true false = false := by decide

example : additionalNationalManagementApplies true true = true := by decide
example : additionalNationalManagementApplies true false = false := by decide

/- 原文
第二十三条　进行动物实验应当根据实验目的，使用相应等级标准的实验动物。
不同品种、不同等级和互有干扰的动物实验，不得在同一试验间进行。
-/

/- 实验目的与等级标准的法律要求。动物实验按目的使用相应等级标准的实验动物 -/
def gradeSelectionRequirement (animalExperiment meetsPurposeApplicableGrade : Bool) : Bool :=
  animalExperiment && meetsPurposeApplicableGrade

theorem gradeSelectionRequirementBoundary :
    gradeSelectionRequirement true true = true ∧ gradeSelectionRequirement true false = false := by decide

example : gradeSelectionRequirement true true = true := by decide
example : gradeSelectionRequirement true false = false := by decide

/- 原文
第二十四条　申报科研课题、鉴定科研成果、进行检定检验和以实验动物为原料或者载体生产相关产品，应当把使用合格的实验动物和使用相应等级的动物实验环境设施作为基本条件。
使用不合格的实验动物或者在不合格的动物实验环境设施内取得的动物实验结果无效，生产的相关产品不得出售。
-/

/- 结果无效及禁止出售。使用不合格动物或不合格设施使实验结果无效，相关产品不得出售 -/
def animalResearchResultInvalid (coveredExperiment qualifiedAnimal qualifiedFacility : Bool) : Bool :=
  coveredExperiment && (!qualifiedAnimal || !qualifiedFacility)

theorem animalResearchResultInvalidBoundary :
    animalResearchResultInvalid true true false = true ∧ animalResearchResultInvalid true true true = false := by decide

example : animalResearchResultInvalid true true false = true := by decide
example : animalResearchResultInvalid true true true = false := by decide

/- 原文
第二十五条　从事动物实验的人员应当遵循替代、减少和优化的原则进行实验设计，使用正确的方法处理实验动物。
-/

/- 动物实验的福利原则。设计应遵循替代、减少和优化原则 -/
def animalWelfareDesignPrinciples (replacesWhereAppropriate reducesUse refinesDesign : Bool) : Bool :=
  replacesWhereAppropriate && reducesUse && refinesDesign

theorem animalWelfareDesignPrinciplesBoundary :
    animalWelfareDesignPrinciples true true true = true ∧ animalWelfareDesignPrinciples true true false = false := by decide

example : animalWelfareDesignPrinciples true true true = true := by decide
example : animalWelfareDesignPrinciples true true false = false := by decide

/- 原文
第二十九条　从事实验动物工作的单位和个人，应当建立实验动物安全管理制度，对实验动物进出生产、实验环境设施进行登记；采取有效措施防止实验动物逃逸，防止无关动物进入生产、实验环境设施；利用信息技术等手段确保实验动物可追溯。
发现实验动物未经登记被带出生产、实验环境设施或者逃逸的，应当及时采取有效措施进行处置，并向市实验动物管理办公室报告。
禁止将使用后的实验动物流入市场。
-/

/- 事件报告和禁止流入市场。未经登记带出或逃逸，及时处置并向市实验动物管理办公室报告 -/
def incidentReportDue (laboratoryAnimal unregisteredRemoval escape : Bool) : Bool :=
  laboratoryAnimal && (unregisteredRemoval || escape)

theorem incidentReportDueBoundary :
    incidentReportDue true true true = true ∧ incidentReportDue false true true = false := by decide

example : incidentReportDue true true true = true := by decide
example : incidentReportDue false true true = false := by decide

/- 原文
第三十条　从事实验动物工作的单位和个人对实验动物尸体、组织和其他废物应当分类进行无害化处理。
无害化处理的具体办法由市科学技术部门会同生态环境、城市管理、农业农村、卫生健康部门制定。
-/

/- 分类无害化处理规则的制定权限。市科学技术部门会同生态环境、城市管理、农业农村及卫生健康部门制定具体办法 -/
def wasteRulemakingCompetence (municipalScienceDepartment ecologyEnvironment urbanManagement agriculture health : Bool) : Bool :=
  municipalScienceDepartment && ecologyEnvironment && urbanManagement && agriculture && health

theorem wasteRulemakingCompetenceBoundary :
    wasteRulemakingCompetence true true true true true = true ∧ wasteRulemakingCompetence true true true true false = false := by decide

example : wasteRulemakingCompetence true true true true true = true := by decide
example : wasteRulemakingCompetence true true true true false = false := by decide

/- 原文
第三十一条　从事基因修饰实验动物的研究和应用，应当符合国家有关基因修饰安全管理的要求，保证生物安全。
-/

/- 国家安全管理要求的适用范围。研究或应用基因修饰实验动物须符合国家有关安全管理要求 -/
def nationalModificationGovernanceApplies (geneticallyModifiedLabAnimal research application : Bool) : Bool :=
  geneticallyModifiedLabAnimal && (research || application)

theorem nationalModificationGovernanceAppliesBoundary :
    nationalModificationGovernanceApplies true true true = true ∧ nationalModificationGovernanceApplies false true true = false := by decide

example : nationalModificationGovernanceApplies true true true = true := by decide
example : nationalModificationGovernanceApplies false true true = false := by decide

/- 原文
第三十二条　市科学技术部门对本市从事实验动物工作的单位和个人进行监督检查，监督检查结果应当公示。
-/

/- 检查和公示义务。市科学技术部门监督检查本市从业主体并公示结果 -/
def inspectionResultsPublication (municipalScienceAuthority cityAnimalWorkUnitOrPerson resultsPublished : Bool) : Bool :=
  municipalScienceAuthority && cityAnimalWorkUnitOrPerson && resultsPublished

theorem inspectionResultsPublicationBoundary :
    inspectionResultsPublication true true true = true ∧ inspectionResultsPublication true true false = false := by decide

example : inspectionResultsPublication true true true = true := by decide
example : inspectionResultsPublication true true false = false := by decide

/- 原文
第三十三条　市科学技术部门聘请专家成立实验动物专家委员会，为实验动物监督管理工作提供咨询和服务。
市科学技术部门聘请实验动物质量监督员，协助其对本市实验动物生产和使用活动进行监督检查。
-/

/- 聘请专家和监督员的行政分工。市科技部门成立专家委员会提供咨询，并聘请质量监督员协助检查 -/
def qualitySupervisorAssistance (municipalScienceAuthority advisoryExpertCommittee appointedQualityInspectors : Bool) : Bool :=
  municipalScienceAuthority && advisoryExpertCommittee && appointedQualityInspectors

theorem qualitySupervisorAssistanceBoundary :
    qualitySupervisorAssistance true true true = true ∧ qualitySupervisorAssistance true true false = false := by decide

example : qualitySupervisorAssistance true true true = true := by decide
example : qualitySupervisorAssistance true true false = false := by decide

/- 原文
第三十四条　本市对从事实验动物工作的单位和个人建立信用管理制度。市科学技术部门应当公布实验动物许可单位和个人的信用信息。
鼓励公民向市科学技术部门举报违法从事实验动物生产和使用的行为。
-/

/- 信用信息公布范围和主管机关。市科学技术部门公布获许可单位和个人的信用信息 -/
def licenseCreditInformationPublication (municipalScienceAuthority licensedUnitOrPerson publicCreditRecord : Bool) : Bool :=
  municipalScienceAuthority && licensedUnitOrPerson && publicCreditRecord

theorem licenseCreditInformationPublicationBoundary :
    licenseCreditInformationPublication true true true = true ∧ licenseCreditInformationPublication true true false = false := by decide

example : licenseCreditInformationPublication true true true = true := by decide
example : licenseCreditInformationPublication true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市实验动物管理条例».Extra1
