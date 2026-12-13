import Std

/- 《武汉市人民防空条例》
武汉市人民代表大会常务委员会 · 索引公布日 2025-06-23，施行日 2025-06-23
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市人民防空条例»

/- 原文
第一条　为了促进人民防空建设，有效组织人民防空，保护人民生命财产安全，根据《中华人民共和国人民防空法》、《湖北省实施〈中华人民共和国人民防空法〉办法》，结合本市实际，制定本条例。
-/

/- 制定依据。列举人民防空法及湖北省实施办法两项制定依据。 -/
def isCitedAuthority (basis : Nat) : Bool := basis == 1 || basis == 2
theorem isCitedAuthorityRule : isCitedAuthority 2 = true := by rfl
example : isCitedAuthority 1 = true := by decide
example : isCitedAuthority 3 = false := by decide

/- 原文
第三条　市人民政府、武汉警备区领导本市人民防空工作。各区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）和同级军事机关领导本区的人民防空工作。
市、区人民防空主管部门管理本行政区域的人民防空工作。
乡镇人民政府、街道办事处按照国家、省、市的有关规定开展人民防空工作。
市、区发展改革、建设、规划、自然资源等部门在各自职责范围内做好人民防空工作。
-/

/- 行政区域管理机关。本行政区域人民防空工作由市、区主管部门管理。 -/
def isTerritorialAdministrator (level : Nat) : Bool := level == 1 || level == 2
theorem isTerritorialAdministratorRule : isTerritorialAdministrator 2 = true := by rfl
example : isTerritorialAdministrator 1 = true := by decide
example : isTerritorialAdministrator 3 = false := by decide

/- 原文
第四条　市、区人民政府应当将人民防空建设纳入同级国民经济和社会发展计划，按照适应现代战争需要、平战结合、方便群众的原则制定人民防空工程建设和通信警报建设规划，并纳入城市总体规划，同步组织实施。
-/

/- 行政规划纳入。将建设纳入同级经济社会发展计划，将有关专项规划纳入城市总体规划。 -/
def planningInclusionComplete (includedInDevelopmentPlan includedInCityPlan : Bool) : Bool := includedInDevelopmentPlan && includedInCityPlan
theorem planningInclusionCompleteRule : planningInclusionComplete true false = false := by rfl
example : planningInclusionComplete true true = true := by decide
example : planningInclusionComplete true false = false := by decide

/- 原文
第五条　人民防空经费由市、区人民政府和社会共同负担。
市、区人民政府应当将人民防空经费列入同级财政预算。
有关单位应当按照国家、省有关规定负担人民防空经费。
人民防空经费应当专款专用，任何单位和个人不得截留或者挪用。
-/

/- 财政预算与资金用途。政府经费列入同级财政预算，并专款专用。 -/
def budgetControlsMet (budgeted earmarked : Bool) : Bool := budgeted && earmarked
theorem budgetControlsMetRule : budgetControlsMet true false = false := by rfl
example : budgetControlsMet true true = true := by decide
example : budgetControlsMet true false = false := by decide

/- 原文
第六条　鼓励、支持企业事业单位、社会团体和个人，通过多种途径，投资建设人民防空工程。
-/

/- 鼓励投资的主体类别。企业事业单位、社会团体、个人均属于鼓励支持的类别。 -/
def eligibleInvestorClass (kind : Nat) : Bool := kind == 1 || kind == 2 || kind == 3
theorem eligibleInvestorClassRule : eligibleInvestorClass 2 = true := by rfl
example : eligibleInvestorClass 3 = true := by decide
example : eligibleInvestorClass 4 = false := by decide

/- 原文
第十一条　城市新建民用建筑应当按照国家和省规定同步规划、同步设计、同步建设防空地下室。
新建防空地下室的抗力等级和战时用途由市人民防空主管部门确定。
-/

/- 新建项目主管层级。原文所述等级及用途确定权归市主管部门。 -/
def cityAuthorityMakesDetermination (authorityLevel : Nat) : Bool := authorityLevel == 1
theorem cityAuthorityMakesDeterminationRule : cityAuthorityMakesDetermination 2 = false := by rfl
example : cityAuthorityMakesDetermination 1 = true := by decide
example : cityAuthorityMakesDetermination 2 = false := by decide

/- 原文
第十三条　除国家规定的减免项目外，任何部门和个人不得批准减免应建防空地下室建筑面积和人民防空工程易地建设费。
人民防空工程易地建设费的收取标准应当公布。
-/

/- 费用减免审批。不属于国家规定减免项目的，不得批准减免。 -/
def eligibleForFeeReliefApproval (nationalExemption approved : Bool) : Bool := nationalExemption && approved
theorem eligibleForFeeReliefApprovalRule : eligibleForFeeReliefApproval false true = false := by rfl
example : eligibleForFeeReliefApproval true true = true := by decide
example : eligibleForFeeReliefApproval false true = false := by decide

/- 原文
第十四条　人民防空工程易地建设费，纳入财政管理，专项用于人民防空工程建设。
-/

/- 收费财政管理。易地建设费纳入财政管理且应用于指定建设项目。 -/
def feeManagementCompliant (fiscallyManaged usedForDesignatedConstruction : Bool) : Bool := fiscallyManaged && usedForDesignatedConstruction
theorem feeManagementCompliantRule : feeManagementCompliant true false = false := by rfl
example : feeManagementCompliant true true = true := by decide
example : feeManagementCompliant true false = false := by decide

/- 原文
第二十条　人民防空工程除防空指挥所等重要工程外，在保障其防空效能的条件下，鼓励平时予以开发利用。
平时开发利用人民防空工程的，应当符合消防安全的有关规定，不得擅自改变人民防空工程结构，不得拆除、损坏设备设施，不得影响其防空效能。
人民防空工程，战时应当服从防空需要，统一调配使用。
-/

/- 平时开发利用的一般合规条件。在考察的两项条件中，需符合消防安全规定且无擅自结构变更。 -/
def hasLawfulPeacetimeUseConditions (fireCompliant noUnauthorizedStructuralChange : Bool) : Bool := fireCompliant && noUnauthorizedStructuralChange
theorem hasLawfulPeacetimeUseConditionsRule : hasLawfulPeacetimeUseConditions true false = false := by rfl
example : hasLawfulPeacetimeUseConditions true true = true := by decide
example : hasLawfulPeacetimeUseConditions true false = false := by decide

/- 原文
第二十三条　任何单位和个人不得擅自拆除人民防空指挥工程、人员掩蔽工程和疏散干道工程以及医疗救护、物资储备等专用工程；因城市经济建设、市政建设、旧城改建或者整理储备土地确需拆除的，必须报经人民防空主管部门批准，由拆除单位负责依法补建或者补偿。
-/

/- 建设确需拆除时的程序。建设确需拆除时，主管部门批准是拆除程序要求。 -/
def hasAdministrativeApproval (constructionRequiresRemoval approved : Bool) : Bool := constructionRequiresRemoval && approved
theorem hasAdministrativeApprovalRule : hasAdministrativeApproval true false = false := by rfl
example : hasAdministrativeApproval true true = true := by decide
example : hasAdministrativeApproval true false = false := by decide

/- 原文
第二十五条　人民防空通信和警报所需的电路、专用线路和使用频率，相关部门必须予以保障，其他部门和个人不得占用。通信警报免缴频率占用费。
-/

/- 频率占用费免缴。对通信警报仅模型化免缴。本条范围外的应缴性由输入给出。 -/
def frequencyFeePayable (otherwisePayable communicationAlarm : Bool) : Bool := otherwisePayable && !communicationAlarm
theorem frequencyFeePayableRule : frequencyFeePayable true true = false := by rfl
example : frequencyFeePayable true false = true := by decide
example : frequencyFeePayable true true = false := by decide

/- 原文
第二十八条　每年10月25日进行全市人民防空警报试鸣。确需改变防空警报试鸣日期的，由市人民政府另行确定。试鸣五日前应当发布公告。
通信、广播、电视系统和其他有关部门的通信系统，应当在每年的人民防空警报试鸣时优先传递、发放人民防空警报信号。供电、公安、新闻等有关单位应当配合人民防空部门做好警报试鸣其他相关工作。
-/

/- 公开公告时限。以距试鸣日期的日数检查至少五日的公告时限。 -/
def timelyPublicNotice (daysBefore : Nat) : Bool := 5 ≤ daysBefore
theorem timelyPublicNoticeRule : timelyPublicNotice 5 = true := by rfl
example : timelyPublicNotice 5 = true := by decide
example : timelyPublicNotice 4 = false := by decide

/- 原文
第二十九条　市、区、乡镇人民政府及街道办事处根据人民防空需要，按照国家规定组建群众防空组织。
群众防空组织战时承担人民防空任务，平时协助有关部门担负抢险救灾任务。
-/

/- 法定组建主体。市、区、乡镇人民政府和街道办事处为组建主体。 -/
def hasOrganizingRole (body : Nat) : Bool := body == 1 || body == 2 || body == 3 || body == 4
theorem hasOrganizingRoleRule : hasOrganizingRole 4 = true := by rfl
example : hasOrganizingRole 3 = true := by decide
example : hasOrganizingRole 5 = false := by decide

/- 原文
第三十一条　人民防空疏散由市、区人民政府统一组织。
人民防空疏散应当根据国家发布的命令实施，任何单位和个人不得擅自行动。
-/

/- 统一组织与命令依据。由市区政府统一组织，且须以国家发布的命令为依据。 -/
def hasRequiredEvacuationAuthority (organizedByCityOrDistrict nationalOrderIssued : Bool) : Bool := organizedByCityOrDistrict && nationalOrderIssued
theorem hasRequiredEvacuationAuthorityRule : hasRequiredEvacuationAuthority true false = false := by rfl
example : hasRequiredEvacuationAuthority true true = true := by decide
example : hasRequiredEvacuationAuthority true false = false := by decide

/- 原文
第三十二条　市、区人民政府应当组织有关部门制定疏散、掩蔽计划，必要时可以组织演练，指导单位和个人辨别防空袭警报音响信号，熟悉疏散路线、掩蔽场所。
-/

/- 拟订计划的组织机关。市、区人民政府负责组织有关部门制定计划。 -/
def isPlanOrganizer (level : Nat) : Bool := level == 1 || level == 2
theorem isPlanOrganizerRule : isPlanOrganizer 2 = true := by rfl
example : isPlanOrganizer 1 = true := by decide
example : isPlanOrganizer 3 = false := by decide

/- 原文
第三十五条　市、区人民防空主管部门应当加强对人民防空教育的指导和检查。
新闻、出版、广播、电视、文化等部门应当协助开展人民防空教育。
-/

/- 教育协助部门。新闻、出版、广播、电视、文化部门负有协助义务。 -/
def isEducationSupportingDepartment (kind : Nat) : Bool := kind == 1 || kind == 2 || kind == 3 || kind == 4 || kind == 5
theorem isEducationSupportingDepartmentRule : isEducationSupportingDepartment 5 = true := by rfl
example : isEducationSupportingDepartment 4 = true := by decide
example : isEducationSupportingDepartment 6 = false := by decide

/- 原文
第三十六条　新建城市民用建筑时应当修建而不修建防空地下室的，由人民防空主管部门对当事人给予警告，责令限期修建。限期内未修建的，按照应建面积和规定的收费标准全额补缴人民防空工程易地建设费，并可以按照应当修建防空地下室建筑面积每平方米三十元的标准处以罚款，罚款数额不得超过十万元。
-/

/- 罚款金额限制。每平方米三十元，并以十万元为金额上限。 -/
def fineWithinMonetaryLimit (area proposed : Nat) : Bool := proposed == min (area * 30) 100000
theorem fineWithinMonetaryLimitRule : fineWithinMonetaryLimit 4000 100000 = true := by rfl
example : fineWithinMonetaryLimit 30 900 = true := by decide
example : fineWithinMonetaryLimit 4000 120000 = false := by decide

/- 原文
第三十八条　人民防空主管部门的工作人员玩忽职守、滥用职权、徇私舞弊或者有其他违法、失职行为构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
-/

/- 处分及刑事责任的区分。工作人员存在条文所指违法失职，且尚不构成犯罪，适用处分分支。 -/
def disciplinaryBranch (misconduct crime : Bool) : Bool := misconduct && !crime
theorem disciplinaryBranchRule : disciplinaryBranch true true = false := by rfl
example : disciplinaryBranch true false = true := by decide
example : disciplinaryBranch true true = false := by decide

/- 原文
第三十九条　本条例所称重要目标，是指国民经济领域辐射范围广、战略意义大、经济价值高、作用影响深且进入重要目标目录的关键设施。
民用建筑包括除工业生产厂房及其配套设施以外的所有非生产性建筑。
-/

/- 民用建筑定义。属于非生产性建筑且排除工业生产厂房及配套设施。 -/
def withinCivilBuildingDefinition (nonproductive industrialRelated : Bool) : Bool := nonproductive && !industrialRelated
theorem withinCivilBuildingDefinitionRule : withinCivilBuildingDefinition true true = false := by rfl
example : withinCivilBuildingDefinition true false = true := by decide
example : withinCivilBuildingDefinition true true = false := by decide

/- 原文
第四十条　本条例自2004年8月1日起施行。
-/

/- 施行日。按原文与档案所示起算日，用年月日整数比较。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasReachedCommencement (date : Nat) : Bool := 20040801 ≤ date
theorem hasReachedCommencementRule (d : Nat) : hasReachedCommencement d = decide (20040801 ≤ d) := by rfl
example : hasReachedCommencement 20040801 = true := by decide
example : hasReachedCommencement 20040731 = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市人民防空条例»


/- 《武汉市人民防空条例》
武汉市人民代表大会常务委员会 · 索引公布日 2025-06-23，施行日 2025-06-23
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市人民防空条例».Extra7

/- 原文
第七条　城市的地下交通干线以及其他地下工程的规划与建设，应当兼顾人民防空的需要，其口部等关键部位和重要设施应当符合人民防空防护标准；有条件的，还应当与邻近的人民防空工程相连通，逐步形成城市地下防护空间体系。
-/

/- 地下工程规划责任。城市地下交通干线及其他地下工程须兼顾法定防护要求，符合标准并依法落实具备条件时的衔接。 -/
def undergroundProjectProtectivePlanning (coveredUndergroundProject planningAddressesProtection importantPartsMeetApplicableStandards requiredConnectionWhereFeasible : Bool) : Bool :=
  !(coveredUndergroundProject) || (planningAddressesProtection && importantPartsMeetApplicableStandards && requiredConnectionWhereFeasible)
theorem undergroundProjectProtectivePlanningRequired (planningAddressesProtection importantPartsMeetApplicableStandards requiredConnectionWhereFeasible : Bool) :
    undergroundProjectProtectivePlanning true planningAddressesProtection importantPartsMeetApplicableStandards requiredConnectionWhereFeasible = true ↔ planningAddressesProtection = true ∧ importantPartsMeetApplicableStandards = true ∧ requiredConnectionWhereFeasible = true := by
  simp [undergroundProjectProtectivePlanning, Bool.and_eq_true, and_assoc]
example : undergroundProjectProtectivePlanning true true true true = true := by decide
example : undergroundProjectProtectivePlanning true false true true = false := by decide

/- 原文
第二十四条　人民防空指挥通信、警报网络应当逐步与军队的侦察、预警系统形成一体化网络，并与地方电信网相连通，平时应当为城市防灾救灾和应急救援服务。
-/

/- 平时公共应急服务节选。平时警报网络服务于城市防灾救灾和应急救援，仅建模公共服务义务的内容。 -/
def peacetimeWarningNetworkPublicServices (civilDisasterPrevention disasterRelief emergencyRescue : Bool) : Bool :=
  civilDisasterPrevention && disasterRelief && emergencyRescue

theorem peacetimeWarningNetworkPublicServicesIff (civilDisasterPrevention disasterRelief emergencyRescue : Bool) :
    peacetimeWarningNetworkPublicServices civilDisasterPrevention disasterRelief emergencyRescue = true ↔ civilDisasterPrevention = true ∧ disasterRelief = true ∧ emergencyRescue = true := by
  simp [peacetimeWarningNetworkPublicServices, Bool.and_eq_true, and_assoc]

example : peacetimeWarningNetworkPublicServices true true true = true := by decide
example : peacetimeWarningNetworkPublicServices false true true = false := by decide
example : peacetimeWarningNetworkPublicServices true false true = false := by decide
example : peacetimeWarningNetworkPublicServices true true false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市人民防空条例».Extra7
