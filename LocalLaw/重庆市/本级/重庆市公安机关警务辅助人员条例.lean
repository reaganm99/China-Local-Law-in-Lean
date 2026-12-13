import Std

/- 《重庆市公安机关警务辅助人员条例》
重庆市人民代表大会常务委员会 · 索引公布日 2021-07-29，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
-/

namespace LocalLaw.«重庆市».«本级».«重庆市公安机关警务辅助人员条例»

/- 原文
第一条　为了规范公安机关警务辅助人员管理，保障警务辅助人员依法履职，维护警务辅助人员合法权益，根据有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。规范辅警管理并维护辅警合法权益属于规定的立法目的。 -/
def ordinanceObjectives (personnelManagement rightsProtection : Bool) : Bool :=
  personnelManagement && rightsProtection

theorem ordinanceObjectivesRequiresBoth (personnelManagement rightsProtection : Bool)
    (h : ordinanceObjectives personnelManagement rightsProtection = true) : personnelManagement = true ∧ rightsProtection = true := by
  simpa [ordinanceObjectives, Bool.and_eq_true] using h

example : ordinanceObjectives true true = true := by decide
example : ordinanceObjectives true false = false := by decide

/- 原文
第二条　本市行政区域内公安机关警务辅助人员的招聘、使用、保障和监督等工作适用本条例。
-/

/- 招聘适用范围。市域内公安机关辅警招聘工作适用本条例。 -/
def recruitmentScope (inMunicipality auxiliaryRecruitment : Bool) : Bool :=
  inMunicipality && auxiliaryRecruitment

theorem recruitmentScopeRequiresBoth (inMunicipality auxiliaryRecruitment : Bool)
    (h : recruitmentScope inMunicipality auxiliaryRecruitment = true) : inMunicipality = true ∧ auxiliaryRecruitment = true := by
  simpa [recruitmentScope, Bool.and_eq_true] using h

example : recruitmentScope true true = true := by decide
example : recruitmentScope true false = false := by decide

/- 原文
第三条　本条例所称公安机关警务辅助人员（以下简称辅警），是指根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员。
辅警分为文职辅警和勤务辅警。
治安联防、治安志愿者、护村队、护校队等社会群防群治力量以及在公安机关从事膳食、保卫、保洁等后勤服务工作的人员，不属于辅警。
-/

/- 人员定义的身份要件。人员经面向社会招聘且不具人民警察身份是该定义的部分要件。 -/
def identityConditions (publicRecruitment notPeoplePolice : Bool) : Bool :=
  publicRecruitment && notPeoplePolice

theorem identityConditionsRequiresBoth (publicRecruitment notPeoplePolice : Bool)
    (h : identityConditions publicRecruitment notPeoplePolice = true) : publicRecruitment = true ∧ notPeoplePolice = true := by
  simpa [identityConditions, Bool.and_eq_true] using h

example : identityConditions true true = true := by decide
example : identityConditions true false = false := by decide

/- 原文
第六条　辅警依法履行职责的行为受法律保护，有关单位和个人应当支持和配合。
辅警履行职责行为的后果由其所在的公安机关承担。
-/

/- 履职后果归属。辅警履职行为的后果由所属公安机关承担。 -/
def attributionCompliance (actInOfficialDuties agencyBearsConsequences : Bool) : Bool :=
  !actInOfficialDuties || agencyBearsConsequences

theorem attributionComplianceRequiresAgencyBearsConsequences (agencyBearsConsequences : Bool)
    (h : attributionCompliance true agencyBearsConsequences = true) : agencyBearsConsequences = true := by
  simpa [attributionCompliance] using h

example : attributionCompliance true true = true := by decide
example : attributionCompliance true false = false := by decide

/- 原文
第七条　市、区县（自治县）公安机关会同本级机构编制、财政等部门，按照控制总量、提高质量、倾斜基层的原则，结合本地经济社会发展、社会治安情况、实有人口管理等因素，科学测算警力需求，按规定合理核定辅警用人额度，报本级人民政府批准后实施，并报上一级公安机关备案。
-/

/- 额度实施程序。本级政府批准后实施并报上一级公安机关备案。 -/
def quotaProcedure (approvedByLocalGovernment filedWithSuperiorPolice : Bool) : Bool :=
  approvedByLocalGovernment && filedWithSuperiorPolice

theorem quotaProcedureRequiresBoth (approvedByLocalGovernment filedWithSuperiorPolice : Bool)
    (h : quotaProcedure approvedByLocalGovernment filedWithSuperiorPolice = true) : approvedByLocalGovernment = true ∧ filedWithSuperiorPolice = true := by
  simpa [quotaProcedure, Bool.and_eq_true] using h

example : quotaProcedure true true = true := by decide
example : quotaProcedure true false = false := by decide

/- 原文
第十一条　招聘辅警应当统一程序，通过公开发布招聘公告、报名、资格审查、笔试、体能测试、面试、体检、考察、公示等环节，择优录取。
-/

/- 公开招聘程序。招聘须公开发布公告并进行公示。 -/
def publicationSteps (announcementPublished resultsPublicized : Bool) : Bool :=
  announcementPublished && resultsPublicized

theorem publicationStepsRequiresBoth (announcementPublished resultsPublicized : Bool)
    (h : publicationSteps announcementPublished resultsPublicized = true) : announcementPublished = true ∧ resultsPublicized = true := by
  simpa [publicationSteps, Bool.and_eq_true] using h

example : publicationSteps true true = true := by decide
example : publicationSteps true false = false := by decide

/- 原文
第十三条　对录用的辅警，应当按照招聘岗位依法建立劳动关系。
-/

/- 劳动关系。录用后依招聘岗位依法建立劳动关系。 -/
def hiringCompliance (auxiliaryHired employmentEstablishedForPost : Bool) : Bool :=
  !auxiliaryHired || employmentEstablishedForPost

theorem hiringComplianceRequiresEmploymentEstablishedForPost (employmentEstablishedForPost : Bool)
    (h : hiringCompliance true employmentEstablishedForPost = true) : employmentEstablishedForPost = true := by
  simpa [hiringCompliance] using h

example : hiringCompliance true true = true := by decide
example : hiringCompliance true false = false := by decide

/- 原文
第十四条　根据公安机关的安排，文职辅警可以从事下列警务辅助工作：
（一）文书助理，档案管理，接线查询，窗口服务，接受申请，信息采集、核对、录入等行政事务性工作；
（二）心理咨询、医疗、翻译、计算机网络维护、数据分析、软件研发、安全监测、通讯保障、资金分析、非涉密财务管理、实验室分析、现场勘查、检验鉴定、警犬训养、营房建设、新媒体运营维护等技术支持工作；
（三）除武器、警械外的警用装备的保管维护、仓储管理等警务保障工作；
（四）按照国家规定可以由文职辅警协助开展的其他工作。
-/

/- 文职档案管理。安排文职辅警从事档案管理属于行政辅助事项。 -/
def archiveSupportPermission (civilianAuxiliary assignedByPoliceAgency : Bool) : Bool :=
  civilianAuxiliary && assignedByPoliceAgency

theorem archiveSupportPermissionRequiresBoth (civilianAuxiliary assignedByPoliceAgency : Bool)
    (h : archiveSupportPermission civilianAuxiliary assignedByPoliceAgency = true) : civilianAuxiliary = true ∧ assignedByPoliceAgency = true := by
  simpa [archiveSupportPermission, Bool.and_eq_true] using h

example : archiveSupportPermission true true = true := by decide
example : archiveSupportPermission true false = false := by decide

/- 原文
第十五条　根据公安机关及人民警察的安排，勤务辅警可以从事下列警务辅助工作：
（一）巡逻、值守，预防、制止违法犯罪活动；
（二）维护案（事）件现场秩序，保护案（事）件现场，救助受伤受困人员；
（三）疏导交通，告知交通违法信息，指导当事人自行协商处置轻微交通事故；
（四）开展社会治安防范、交通安全、禁毒、出入境管理、防火等宣传教育；
（五）按照国家规定可以由勤务辅警协助开展的其他工作。
-/

/- 交通安全宣传教育。勤务辅警按安排可以开展交通安全宣传教育。 -/
def trafficEducationPermission (dutyAuxiliary assignedByPolice : Bool) : Bool :=
  dutyAuxiliary && assignedByPolice

theorem trafficEducationPermissionRequiresBoth (dutyAuxiliary assignedByPolice : Bool)
    (h : trafficEducationPermission dutyAuxiliary assignedByPolice = true) : dutyAuxiliary = true ∧ assignedByPolice = true := by
  simpa [trafficEducationPermission, Bool.and_eq_true] using h

example : trafficEducationPermission true true = true := by decide
example : trafficEducationPermission true false = false := by decide

/- 原文
第十六条　根据公安机关的安排，勤务辅警可以在人民警察带领下协助从事下列工作：
（一）接报警现场处置、受案登记、接受行政案件证据、治安调解、行政案件有关文书的送达；
（二）盘查、堵控、监控、看管违法犯罪嫌疑人；
（三）对行为举止失控的醉酒人员、实施暴力行为的精神障碍患者采取临时保护性措施；
（四）治安检查、安全监督管理以及公安机关承担的社区治理工作；
（五）执行交通管制和交通安全检查，纠正交通安全违法行为；
（六）看守所、拘留所、强制隔离戒毒所、执法办案区等场所的管理勤务；
（七）维护大型公共活动秩序；
（八）突发性、群体性事件处置；
（九）涉案财物管理；
（十）按照国家规定可以由勤务辅警协助开展的其他工作。
-/

/- 行政案件文书送达。勤务辅警依安排并在人民警察带领下协助送达文书。 -/
def documentServicePermission (agencyAssignment policeOfficerLeadership : Bool) : Bool :=
  agencyAssignment && policeOfficerLeadership

theorem documentServicePermissionRequiresBoth (agencyAssignment policeOfficerLeadership : Bool)
    (h : documentServicePermission agencyAssignment policeOfficerLeadership = true) : agencyAssignment = true ∧ policeOfficerLeadership = true := by
  simpa [documentServicePermission, Bool.and_eq_true] using h

example : documentServicePermission true true = true := by decide
example : documentServicePermission true false = false := by decide

/- 原文
第十七条　辅警开展警务辅助工作，应当遵守以下规定：
（一）着统一制式服装，携带工作证件，因特殊情况应当着便服的除外；
（二）按照规定进行全程录音录像；
（三）工作期间记录的视听资料需要作为公安机关办理案件根据的，应当经公安机关审查符合法定要求；
（四）勤务辅警工作期间遇有危害公共安全、社会秩序和公民人身、财产安全的紧急情况，需要使用必要的约束性勤务装备的，应当在人民警察指挥或者带领下进行；
（五）国家和本市开展警务辅助工作的其他规定。
-/

/- 视听资料审查。工作记录作为办案根据前应当经公安机关审查符合法定要求。 -/
def recordUseCompliance (usedAsCaseBasis reviewedForLegalCompliance : Bool) : Bool :=
  !usedAsCaseBasis || reviewedForLegalCompliance

theorem recordUseComplianceRequiresReviewedForLegalCompliance (reviewedForLegalCompliance : Bool)
    (h : recordUseCompliance true reviewedForLegalCompliance = true) : reviewedForLegalCompliance = true := by
  simpa [recordUseCompliance] using h

example : recordUseCompliance true true = true := by decide
example : recordUseCompliance true false = false := by decide

/- 原文
第十九条　辅警不得从事下列工作：
（一）国内安全保卫、技术侦察、反邪教、反恐怖等工作；
（二）办理涉及国家秘密的事项；
（三）案件调查取证、出具鉴定报告、交通事故责任认定，执行刑事强制措施，作出行政处理决定，审核案件；
（四）保管武器、警械；
（五）法律、法规规定必须由公安机关人民警察从事的工作。
辅警不得单独执法或者以个人名义执法。
-/

/- 独立执法限制。辅警执法活动不得由个人单独实施。 -/
def enforcementCompliance (auxiliaryParticipatesInEnforcement notEnforcingAlone : Bool) : Bool :=
  !auxiliaryParticipatesInEnforcement || notEnforcingAlone

theorem enforcementComplianceRequiresNotEnforcingAlone (notEnforcingAlone : Bool)
    (h : enforcementCompliance true notEnforcingAlone = true) : notEnforcingAlone = true := by
  simpa [enforcementCompliance] using h

example : enforcementCompliance true true = true := by decide
example : enforcementCompliance true false = false := by decide

/- 原文
第二十条　辅警依法享有下列权利：
（一）获得履行职责应当具备的工作条件和劳动安全、卫生保护等职业保障；
（二）获取劳动报酬，参加社会保险，享受休息休假福利待遇等；
（三）参加业务技能和理论知识培训；
（四）对所在公安机关提出意见和建议；
（五）提出申诉和控告；
（六）对劳动争议依法申请调解、仲裁或者提起诉讼；
（七）提出解除劳动关系；
（八）法律、法规规定和劳动合同约定的其他权利。
-/

/- 劳动争议处理权。辅警有权就劳动争议依法申请仲裁。 -/
def arbitrationRightCompliance (employmentDispute mayRequestArbitration : Bool) : Bool :=
  !employmentDispute || mayRequestArbitration

theorem arbitrationRightComplianceRequiresMayRequestArbitration (mayRequestArbitration : Bool)
    (h : arbitrationRightCompliance true mayRequestArbitration = true) : mayRequestArbitration = true := by
  simpa [arbitrationRightCompliance] using h

example : arbitrationRightCompliance true true = true := by decide
example : arbitrationRightCompliance true false = false := by decide

/- 原文
第二十二条　辅警在履行职责过程中，遇有下列情形之一的，应当主动申请回避，当事人或者其法定代理人有权提出回避申请：
（一）本人是案（事）件的当事人或者当事人的近亲属的；
（二）本人或者其近亲属与案（事）件有利害关系的；
（三）本人与案（事）件当事人有其他关系，可能影响公正处理的。
前款规定的回避，由辅警所在的公安机关部门负责人或者公安派出所负责人决定。
-/

/- 回避申请。辅警本人是当事人时应主动申请回避。 -/
def recusalCompliance (auxiliaryIsParty requestsRecusal : Bool) : Bool :=
  !auxiliaryIsParty || requestsRecusal

theorem recusalComplianceRequiresRequestsRecusal (requestsRecusal : Bool)
    (h : recusalCompliance true requestsRecusal = true) : requestsRecusal = true := by
  simpa [recusalCompliance] using h

example : recusalCompliance true true = true := by decide
example : recusalCompliance true false = false := by decide

/- 原文
第二十三条　市、区县（自治县）人民政府应当根据本地区上年度城镇单位就业人员平均工资，结合当地经济社会发展状况及财力水平等因素，科学合理核定辅警的薪酬保障标准，并结合辅警的职业特点和工作实际，核定相应的公用经费保障标准。
-/

/- 薪酬标准核定依据。核定保障标准以本地区上年度城镇单位就业人员平均工资为依据之一。 -/
def payStandardCompliance (localPayStandardSet considersPriorYearUrbanWages : Bool) : Bool :=
  !localPayStandardSet || considersPriorYearUrbanWages

theorem payStandardComplianceRequiresConsidersPriorYearUrbanWages (considersPriorYearUrbanWages : Bool)
    (h : payStandardCompliance true considersPriorYearUrbanWages = true) : considersPriorYearUrbanWages = true := by
  simpa [payStandardCompliance] using h

example : payStandardCompliance true true = true := by decide
example : payStandardCompliance true false = false := by decide

/- 原文
第二十五条　辅警工资根据其岗位性质、层级管理、从事警务辅助工作年限、考核结果等情况确定，并实行动态调整。
辅警从事高危险、有毒有害等特殊岗位工作的，其工资标准应当与所从事的工作相适应。
-/

/- 工资调整。辅警工资实行动态调整。 -/
def payAdjustmentCompliance (auxiliaryPay dynamicallyAdjusted : Bool) : Bool :=
  !auxiliaryPay || dynamicallyAdjusted

theorem payAdjustmentComplianceRequiresDynamicallyAdjusted (dynamicallyAdjusted : Bool)
    (h : payAdjustmentCompliance true dynamicallyAdjusted = true) : dynamicallyAdjusted = true := by
  simpa [payAdjustmentCompliance] using h

example : payAdjustmentCompliance true true = true := by decide
example : payAdjustmentCompliance true false = false := by decide

/- 原文
第二十八条　因公（工）死亡辅警符合烈士评定条件的，依法评定为烈士，其家属依法享受相关待遇。
-/

/- 烈士评定。因公死亡且符合评定条件的依法评定。 -/
def martyrAssessmentConditions (diedInOfficialDuty meetsAssessmentRequirements : Bool) : Bool :=
  diedInOfficialDuty && meetsAssessmentRequirements

theorem martyrAssessmentConditionsRequiresBoth (diedInOfficialDuty meetsAssessmentRequirements : Bool)
    (h : martyrAssessmentConditions diedInOfficialDuty meetsAssessmentRequirements = true) : diedInOfficialDuty = true ∧ meetsAssessmentRequirements = true := by
  simpa [martyrAssessmentConditions, Bool.and_eq_true] using h

example : martyrAssessmentConditions true true = true := by decide
example : martyrAssessmentConditions true false = false := by decide

/- 原文
第二十九条　公安机关面向特别优秀的辅警招录人民警察的，按照国家有关规定执行。
-/

/- 优秀辅警招录。面向特别优秀辅警招录人民警察按国家规定执行。 -/
def recruitmentCompliance (recruitmentFromOutstandingAuxiliaries followsNationalRules : Bool) : Bool :=
  !recruitmentFromOutstandingAuxiliaries || followsNationalRules

theorem recruitmentComplianceRequiresFollowsNationalRules (followsNationalRules : Bool)
    (h : recruitmentCompliance true followsNationalRules = true) : followsNationalRules = true := by
  simpa [recruitmentCompliance] using h

example : recruitmentCompliance true true = true := by decide
example : recruitmentCompliance true false = false := by decide

/- 原文
第三十六条　对工作表现突出、有显著成绩和贡献，或者有其他突出事迹的辅警，公安机关按照国家有关规定给予表扬和奖励。
-/

/- 表扬和奖励。具突出事迹的辅警由公安机关按国家规定给予表扬和奖励。 -/
def recognitionCompliance (outstandingAuxiliary recognizedUnderNationalRules : Bool) : Bool :=
  !outstandingAuxiliary || recognizedUnderNationalRules

theorem recognitionComplianceRequiresRecognizedUnderNationalRules (recognizedUnderNationalRules : Bool)
    (h : recognitionCompliance true recognizedUnderNationalRules = true) : recognizedUnderNationalRules = true := by
  simpa [recognitionCompliance] using h

example : recognitionCompliance true true = true := by decide
example : recognitionCompliance true false = false := by decide

/- 原文
第三十七条　辅警具有以下情形之一的，可以依法解除劳动关系：
（一）在试用期间被证明不符合录用条件的；
（二）不能胜任工作，经过培训或者调整工作岗位，仍不能胜任工作的；
（三）严重违反公安机关管理规定和纪律要求的，或者因为工作失职、不履行职责造成严重后果或者不良影响的；
（四）具有本条例第十条规定情形的；
（五）法律、法规规定和合同约定可以解除劳动关系的其他情形。
-/

/- 不胜任工作的解除事由。在经过培训或者调整岗位后仍不胜任工作时，可依法解除劳动关系。 -/
def dismissalGround (trainingOrReassignmentCompleted stillUnableToPerform : Bool) : Bool :=
  trainingOrReassignmentCompleted && stillUnableToPerform

theorem dismissalGroundRequiresBoth (trainingOrReassignmentCompleted stillUnableToPerform : Bool)
    (h : dismissalGround trainingOrReassignmentCompleted stillUnableToPerform = true) : trainingOrReassignmentCompleted = true ∧ stillUnableToPerform = true := by
  simpa [dismissalGround, Bool.and_eq_true] using h

example : dismissalGround true true = true := by decide
example : dismissalGround true false = false := by decide

/- 原文
第四十二条　公安机关及其工作人员违反有关辅警管理规定的，对直接负责的主管人员和其他直接责任人员，视情节给予组织处理、处分；构成违法犯罪的，依法追究法律责任。
-/

/- 直接责任人员问责。违反辅警管理规定的直接责任人员视情节组织处理或处分。 -/
def accountabilityCompliance (directlyResponsibleForBreach dispositionAccordingToCircumstances : Bool) : Bool :=
  !directlyResponsibleForBreach || dispositionAccordingToCircumstances

theorem accountabilityComplianceRequiresDispositionAccordingToCircumstances (dispositionAccordingToCircumstances : Bool)
    (h : accountabilityCompliance true dispositionAccordingToCircumstances = true) : dispositionAccordingToCircumstances = true := by
  simpa [accountabilityCompliance] using h

example : accountabilityCompliance true true = true := by decide
example : accountabilityCompliance true false = false := by decide

/- 原文
第四十三条　本市审判机关、检察机关从事司法警察辅助工作的人员，以及监狱、司法行政戒毒机关警务辅助人员的招聘、管理和保障，可以参照本条例执行。
-/

/- 司法警察辅助人员管理参照。审判机关司法警察辅助人员的管理可参照条例执行。 -/
def analogousManagementCompliance (courtJudicialPoliceAuxiliaryManagement referencePermitted : Bool) : Bool :=
  !courtJudicialPoliceAuxiliaryManagement || referencePermitted

theorem analogousManagementComplianceRequiresReferencePermitted (referencePermitted : Bool)
    (h : analogousManagementCompliance true referencePermitted = true) : referencePermitted = true := by
  simpa [analogousManagementCompliance] using h

example : analogousManagementCompliance true true = true := by decide
example : analogousManagementCompliance true false = false := by decide

/- 原文
第四十四条　本条例自2021年9月1日起施行。
— 2 —
— 13 —
-/

/- 施行日。以年月日整数比较表述原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveOn (date : Nat) : Bool := 20210901 ≤ date

theorem effectiveAtStart : effectiveOn 20210901 = true := by decide

example : effectiveOn 20210901 = true := by decide
example : effectiveOn 20210831 = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市公安机关警务辅助人员条例»
