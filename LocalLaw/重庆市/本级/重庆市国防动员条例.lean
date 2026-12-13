import Std

/- 《重庆市国防动员条例》
重庆市人民代表大会常务委员会 · 索引公布日 2015-07-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
-/

namespace LocalLaw.«重庆市».«本级».«重庆市国防动员条例»

/- 原文
第一条　 为了加强国防动员建设，提高国防动员能力，保障国防动员工作顺利进行，根据《中华人民共和国国防动员法》等法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法依据和目的。依据国防动员法等并结合本市实际，立法目的包括保障工作顺利进行 -/
def mobilizationLegislativeBasis (higherLawBasis localContext workContinuity : Bool) : Bool :=
  higherLawBasis && localContext && workContinuity

theorem mobilizationLegislativeBasisRequiresWorkcontinuity (workContinuity : Bool) :
    mobilizationLegislativeBasis true true workContinuity = workContinuity := by
  cases workContinuity <;> rfl

example : mobilizationLegislativeBasis true true true = true := by decide
example : mobilizationLegislativeBasis true true false = false := by decide

/- 原文
第四条　 国防动员经费由市、区县（自治县）人民政府按照事权划分的原则列入本级财政预算。
-/

/- 本级预算。市、区县政府按照事权划分将有关经费列入本级财政预算 -/
def mobilizationBudget (responsibilityAssigned listedInOwnBudget : Bool) : Bool :=
  responsibilityAssigned && listedInOwnBudget

theorem mobilizationBudgetRequiresListedinownbudget (listedInOwnBudget : Bool) :
    mobilizationBudget true listedInOwnBudget = listedInOwnBudget := by
  cases listedInOwnBudget <;> rfl

example : mobilizationBudget true true = true := by decide
example : mobilizationBudget true false = false := by decide

/- 原文
第六条　市、区县（自治县）人民政府依照法律规定的权限管理本行政区域内的国防动员工作。军事机关依照职责开展有关的国防动员工作。
市、区县（自治县）人民政府有关部门在各自的职责范围内负责国防动员的有关工作。
乡（镇）人民政府、街道办事处在上级国防动员委员会的指导下完成相应的国防动员任务。
-/

/- 政府管理权限。市、区县政府依照法定权限管理其行政区域内的有关工作 -/
def governmentMobilizationJurisdiction (insideAdministrativeArea withinLegalAuthority : Bool) : Bool :=
  insideAdministrativeArea && withinLegalAuthority

theorem governmentMobilizationJurisdictionRequiresWithinlegalauthority (withinLegalAuthority : Bool) :
    governmentMobilizationJurisdiction true withinLegalAuthority = withinLegalAuthority := by
  cases withinLegalAuthority <;> rfl

example : governmentMobilizationJurisdiction true true = true := by decide
example : governmentMobilizationJurisdiction true false = false := by decide

/- 原文
第八条　 市、区县（自治县）国防动员委员会的办事机构由综合办公室和人民武装动员、国民经济动员、人民防空等专业办公室组成，承担本级国防动员委员会的日常工作，依法履行有关的国防动员职责，配备必要的专（兼）职工作人员。
综合办公室在本级国防动员委员会的领导下，负责国防动员的综合计划、组织协调等日常工作。
专业办公室在本级国防动员委员会的领导下，负责相应的国防动员工作。
-/

/- 综合办公室日常机构职责。综合办公室在本级委员会领导下负责综合计划、组织协调等日常工作 -/
def generalOfficeDailyWork (ledBySameLevelCommittee responsibleForGeneralPlan responsibleForCoordination : Bool) : Bool :=
  ledBySameLevelCommittee && responsibleForGeneralPlan && responsibleForCoordination

theorem generalOfficeDailyWorkRequiresResponsibleforcoordination (responsibleForCoordination : Bool) :
    generalOfficeDailyWork true true responsibleForCoordination = responsibleForCoordination := by
  cases responsibleForCoordination <;> rfl

example : generalOfficeDailyWork true true true = true := by decide
example : generalOfficeDailyWork true true false = false := by decide

/- 原文
第十条　 国防动员计划和实施预案，应当根据国防动员的方针、原则、军事需求和国防动员潜力状况，以及上级国防动员计划和实施预案进行编制。
国防动员计划包括总体建设发展计划和专项建设发展计划。国防动员计划应当明确国防动员建设的目标、任务和措施，并与国民经济和社会发展计划相协调。
国防动员实施预案包括综合性实施预案和专项实施预案。国防动员实施预案应当明确国防动员实施的条件、程序和措施，并与未来战争和多样化军事行动需要相适应。
-/

/- 发展计划的协调性。建设发展计划明确目标、任务和措施并与国民经济及社会发展计划协调 -/
def mobilizationDevelopmentPlan (goalsSpecified tasksSpecified measuresSpecified coordinatedWithDevelopmentPlan : Bool) : Bool :=
  goalsSpecified && tasksSpecified && measuresSpecified && coordinatedWithDevelopmentPlan

theorem mobilizationDevelopmentPlanRequiresCoordinatedwithdevelopmentplan (coordinatedWithDevelopmentPlan : Bool) :
    mobilizationDevelopmentPlan true true true coordinatedWithDevelopmentPlan = coordinatedWithDevelopmentPlan := by
  cases coordinatedWithDevelopmentPlan <;> rfl

example : mobilizationDevelopmentPlan true true true true = true := by decide
example : mobilizationDevelopmentPlan true true true false = false := by decide

/- 原文
第十一条　 国防动员总体建设发展计划和综合性实施预案，由市、区县（自治县）国防动员委员会组织有关部门每五年编制一次，报本级人民政府和军事机关批准，并报上一级国防动员委员会备案。
专项建设发展计划和专项实施预案，由市、区县（自治县）国防动员委员会专业办公室会同有关部门每五年编制一次，报本级国防动员委员会批准，并报上一级国防动员委员会相应的专业办公室备案。
国防动员计划和实施预案确需调整的，应当按照前两款规定程序报批。
-/

/- 总体计划批准备案。总体计划和综合预案报同级政府和军事机关批准，另报上级委员会备案 -/
def generalPlanApproval (ownGovernmentApproval ownMilitaryApproval superiorCommitteeFiling : Bool) : Bool :=
  ownGovernmentApproval && ownMilitaryApproval && superiorCommitteeFiling

theorem generalPlanApprovalRequiresSuperiorcommitteefiling (superiorCommitteeFiling : Bool) :
    generalPlanApproval true true superiorCommitteeFiling = superiorCommitteeFiling := by
  cases superiorCommitteeFiling <;> rfl

example : generalPlanApproval true true true = true := by decide
example : generalPlanApproval true true false = false := by decide

/- 原文
第十二条　 市、区县（自治县）国防动员委员会应当根据国防动员实施预案，组织开展国防动员演练，提高组织指挥和快速反应能力。
国防动员委员会至少每五年组织一次国防动员综合性演练；结合军队演习和抢险救灾、维护社会稳定等重大突发事件，每年组织一次专项演练。
-/

/- 综合性演练组织频次。市、区县国防动员委员会至少每五年组织一次综合性演练。 -/
def generalExerciseInterval (years : Nat) : Prop :=
  years ≤ 5

theorem generalExerciseIntervalBoundary :
    generalExerciseInterval 5 ∧ ¬ generalExerciseInterval 6 := by
  unfold generalExerciseInterval
  decide

example : generalExerciseInterval 4 := by unfold generalExerciseInterval; decide
example : ¬ generalExerciseInterval 7 := by unfold generalExerciseInterval; decide

/- 原文
第十四条　 市、区县（自治县）国防动员委员会负责组织本行政区域国防动员潜力统计调查工作。
市国防动员委员会专业办公室根据各自职责负责特大型企业和军事保密单位的国防动员潜力统计调查工作。特大型企业和军事保密单位的范围由市国防动员委员会确定。
区县（自治县）国防动员委员会专业办公室按照属地原则负责本行政区域相应行业的国防动员潜力统计调查工作。
-/

/- 统计调查的组织机关。市、区县委员会负责组织本行政区域的统计调查工作 -/
def surveyOrganizationResponsibility (municipalOrDistrictCommittee withinItsArea : Bool) : Bool :=
  municipalOrDistrictCommittee && withinItsArea

theorem surveyOrganizationResponsibilityRequiresWithinitsarea (withinItsArea : Bool) :
    surveyOrganizationResponsibility true withinItsArea = withinItsArea := by
  cases withinItsArea <;> rfl

example : surveyOrganizationResponsibility true true = true := by decide
example : surveyOrganizationResponsibility true false = false := by decide

/- 原文
第十九条　 对列入与国防密切相关的建设项目和重要产品目录的建设项目和产品，市、区县（自治县）人民政府及其有关部门、相关企业事业单位应当保障其符合国防要求。
-/

/- 目录内事项责任归属。市区县政府及有关部门、相关企事业单位对列入目录的项目与产品承担保障责任 -/
def listedItemResponsibility (coveredPublicOrPrivateBody listedProjectOrProduct : Bool) : Bool :=
  coveredPublicOrPrivateBody && listedProjectOrProduct

theorem listedItemResponsibilityRequiresListedprojectorproduct (listedProjectOrProduct : Bool) :
    listedItemResponsibility true listedProjectOrProduct = listedProjectOrProduct := by
  cases listedProjectOrProduct <;> rfl

example : listedItemResponsibility true true = true := by decide
example : listedItemResponsibility true false = false := by decide

/- 原文
第二十一条　 承担列入目录的建设项目和重要产品研究、开发、生产和管理任务的企业事业单位，应当按照贯彻国防要求的技术规范以及标准进行设计、生产、施工、监理、验收和维护保养，保证建设项目和重要产品的质量。
市、区县（自治县）人民政府有关部门应当按照职责对承担列入目录的建设项目和重要产品研究、开发、生产和管理任务的企业事业单位加强监督检查，督促列入目录的建设项目和重要产品贯彻落实国防要求。
-/

/- 监督检查责任。市、区县政府有关部门对承担目录事项任务的企业事业单位按职责进行监督检查 -/
def listedItemSupervision (competentLocalDepartment coveredEnterpriseTask : Bool) : Bool :=
  competentLocalDepartment && coveredEnterpriseTask

theorem listedItemSupervisionRequiresCoveredenterprisetask (coveredEnterpriseTask : Bool) :
    listedItemSupervision true coveredEnterpriseTask = coveredEnterpriseTask := by
  cases coveredEnterpriseTask <;> rfl

example : listedItemSupervision true true = true := by decide
example : listedItemSupervision true false = false := by decide

/- 原文
第二十七条　 被征用的民用资源需要进行改造的，市、区县（自治县）人民政府应当告知被征用人，并由市、区县（自治县）人民政府会同军事机关共同组织实施。
被征用人应当向承担改造任务的单位提供被征用民用资源的相关原始数据和情况。承担改造任务的单位应当与使用单位共同研究改造实施方案，并按照方案进行改造，按期保质保量交付使用。
任何组织和个人不得阻碍对被征用的民用资源的改造。
-/

/- 征用后改造的告知程序。征用民用资源需要改造时，市、区县政府应当告知被征用人 -/
def noticeOfResourceModification (civilResourceRequisitioned modificationNeeded noticeToAffectedParty : Bool) : Bool :=
  civilResourceRequisitioned && modificationNeeded && noticeToAffectedParty

theorem noticeOfResourceModificationRequiresNoticetoaffectedparty (noticeToAffectedParty : Bool) :
    noticeOfResourceModification true true noticeToAffectedParty = noticeToAffectedParty := by
  cases noticeToAffectedParty <;> rfl

example : noticeOfResourceModification true true true = true := by decide
example : noticeOfResourceModification true true false = false := by decide

/- 原文
第二十九条　 
市、区县（自治县）人民政府兵役机关负责组织实施本行政区域预备役人员的储备工作，做好预备役人员的登记、编组工作，建立教育、训练和管理等制度，为军队战时扩编储备后备兵员和专业技术人员。
-/

/- 预备役登记职责主体。选取登记职责归属，由市、区县政府兵役机关负责本行政区域 -/
def reserveRegistrationResponsibility (competentLocalServiceOffice withinLocalArea : Bool) : Bool :=
  competentLocalServiceOffice && withinLocalArea

theorem reserveRegistrationResponsibilityRequiresWithinlocalarea (withinLocalArea : Bool) :
    reserveRegistrationResponsibility true withinLocalArea = withinLocalArea := by
  cases withinLocalArea <;> rfl

example : reserveRegistrationResponsibility true true = true := by decide
example : reserveRegistrationResponsibility true false = false := by decide

/- 原文
第三十四条　 国家决定实施国防动员后，市、区县（自治县）人民政府应当根据国防动员实施的需要，动员符合法定条件的公民和组织担负支援保障军队作战、参加预防与救助战争灾害，以及协助维护社会秩序等国防勤务。
-/

/- 战争灾害救助勤务的法定条件。选取战争灾害救助勤务，国家决定实施国防动员后，市、区县政府按动员需要动员符合法定条件的公民和组织。 -/
def disasterReliefService
    (nationalDecision reliefNeed legallyEligible : Bool) : Bool :=
  nationalDecision && reliefNeed && legallyEligible

theorem disasterReliefServiceNeedsDecision (reliefNeed legallyEligible : Bool) :
    disasterReliefService false reliefNeed legallyEligible = false := rfl

example : disasterReliefService true true true = true := by decide
example : disasterReliefService true true false = false := by decide

/- 原文
第三十五条　 交通运输、邮政、电信、医药卫生、食品和粮食供应、工程建筑、能源化工、大型水利设施、民用核设施、新闻媒体、国防科研生产和市政设施保障等单位，应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，并进行必要的训练和物资、技术准备，提高专业保障队伍快速动员和完成国防勤务的能力。
专业保障队伍应当与预备役部队、民兵组织分开组建，避免人员重复交叉。
-/

/- 专业保障队伍的组织关系。专业保障队伍与预备役部队、民兵组织分开组建，避免人员交叉 -/
def responseTeamOrganization (separatelyFormed noDuplicateMembership : Bool) : Bool :=
  separatelyFormed && noDuplicateMembership

theorem responseTeamOrganizationRequiresNoduplicatemembership (noDuplicateMembership : Bool) :
    responseTeamOrganization true noDuplicateMembership = noDuplicateMembership := by
  cases noDuplicateMembership <;> rfl

example : responseTeamOrganization true true = true := by decide
example : responseTeamOrganization true false = false := by decide

/- 原文
第三十七条　 市、区县（自治县）人民政府应当组织开展国防动员的宣传教育，普及国防动员知识，增强公民的国防观念和国防动员责任意识。
市、区县（自治县）军事机关应当配合、支持国防动员的宣传教育工作。
-/

/- 政府宣传教育责任。市、区县政府组织宣传教育并普及有关知识 -/
def mobilizationPublicEducation (localGovernmentOrganizer promotesPublicKnowledge : Bool) : Bool :=
  localGovernmentOrganizer && promotesPublicKnowledge

theorem mobilizationPublicEducationRequiresPromotespublicknowledge (promotesPublicKnowledge : Bool) :
    mobilizationPublicEducation true promotesPublicKnowledge = promotesPublicKnowledge := by
  cases promotesPublicKnowledge <;> rfl

example : mobilizationPublicEducation true true = true := by decide
example : mobilizationPublicEducation true false = false := by decide

/- 原文
第三十八条　 国家机关、社会团体、企业事业单位和基层群众性自治组织，应当通过知识讲座、形势报告会、军事训练等方式，加强对所属人员国防动员的宣传教育，使其掌握必要的国防动员知识与技能。
-/

/- 所属人员教育责任。所列机关组织应加强对所属人员的宣传教育 -/
def organizationEducationDuty (coveredBody ownPersonnel : Bool) : Bool :=
  coveredBody && ownPersonnel

theorem organizationEducationDutyRequiresOwnpersonnel (ownPersonnel : Bool) :
    organizationEducationDuty true ownPersonnel = ownPersonnel := by
  cases ownPersonnel <;> rfl

example : organizationEducationDuty true true = true := by decide
example : organizationEducationDuty true false = false := by decide

/- 原文
第四十三条　 市、区县（自治县）人民政府应当按照优势互补的原则，整合国防动员和应急管理系统各类应急队伍，避免交叉编组、重复建设和多头指挥。
市、区县（自治县）人民政府和军事机关应当定期组织国防动员和应急管理系统应急队伍开展联训联演，采取联考联评的方式，定期对应急队伍联合指挥、联合行动、联合保障的能力进行轮考。
-/

/- 应急队伍整合的行政要求。市、区县政府整合应急队伍，避免交叉编组、重复建设与多头指挥 -/
def responseTeamIntegration (noOverlappingFormation noDuplicatedConstruction noMultipleCommand : Bool) : Bool :=
  noOverlappingFormation && noDuplicatedConstruction && noMultipleCommand

theorem responseTeamIntegrationRequiresNomultiplecommand (noMultipleCommand : Bool) :
    responseTeamIntegration true true noMultipleCommand = noMultipleCommand := by
  cases noMultipleCommand <;> rfl

example : responseTeamIntegration true true true = true := by decide
example : responseTeamIntegration true true false = false := by decide

/- 原文
第四十九条　 本条例自2015年10月1日起施行。
-/

/- 施行日。条例规定自2015年10月1日起施行，日期以年月日数字编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def mobilizationAppliesFrom (day : Nat) : Prop :=
  20151001 ≤ day

theorem mobilizationAppliesFromBoundary : mobilizationAppliesFrom 20151001 ∧ ¬ mobilizationAppliesFrom 20150930 := by
  unfold mobilizationAppliesFrom
  decide

example : mobilizationAppliesFrom 20151001 := by unfold mobilizationAppliesFrom; decide
example : ¬ mobilizationAppliesFrom 20150930 := by unfold mobilizationAppliesFrom; decide

end LocalLaw.«重庆市».«本级».«重庆市国防动员条例»


/- 《重庆市国防动员条例》
重庆市人民代表大会常务委员会 · 索引公布日 2015-07-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
-/

namespace LocalLaw.«重庆市».«本级».«重庆市国防动员条例».Extra24

/- 原文
第二十四条　 国家决定实施国防动员后，承担转产、扩大生产军品和维修保障任务的单位，应当由动员准备状态转入动员实施状态，根据国家军事订货合同和转产、扩大生产军品的要求，组织军品科研、生产，按时交付订货，并协助军队完成维修保障任务。
-/

/- 动员决定后的行政合同责任节选。国家决定动员后，承担任务单位按规定转入实施阶段并履行合同、交付与协作责任。仅建模行政义务。 -/
def mobilizationContractAdministration (nationalMobilizationDecision assignedOrganization transitionsToImplementation followsApplicableContracts timelyDelivery requiredInteragencyCooperation : Bool) : Bool :=
  !(nationalMobilizationDecision && assignedOrganization) || (transitionsToImplementation && followsApplicableContracts && timelyDelivery && requiredInteragencyCooperation)
theorem mobilizationContractAdministrationRequired (transitionsToImplementation followsApplicableContracts timelyDelivery requiredInteragencyCooperation : Bool) :
    mobilizationContractAdministration true true transitionsToImplementation followsApplicableContracts timelyDelivery requiredInteragencyCooperation = true ↔ transitionsToImplementation = true ∧ followsApplicableContracts = true ∧ timelyDelivery = true ∧ requiredInteragencyCooperation = true := by
  simp [mobilizationContractAdministration, Bool.and_eq_true, and_assoc]
example : mobilizationContractAdministration true true true true true true = true := by decide
example : mobilizationContractAdministration true true false true true true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市国防动员条例».Extra24
