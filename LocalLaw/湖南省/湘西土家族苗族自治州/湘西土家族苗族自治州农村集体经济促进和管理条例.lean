import Std

/- 《湘西土家族苗族自治州农村集体经济促进和管理条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2022-01-18，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081818225814401828fd3444e1069
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州农村集体经济促进和管理条例»

/- 原文
第二十五条　乡镇人民政府（街道办事处）应当加强农村集体经济组织财务管理的指导和服务。农村集体经济组织可以采取村账乡代管、代理记账，也可以委托有资质的会计专业机构代理会计业务，委托代理不得改变资产所有权、使用权、审批权和监督权。
农村集体经济组织的支出，按照其财务会计制度要求，由集体经济组织监事会审查，由集体经济组织负责人审批。
-/

/- 集体经济组织支出的审查与审批。支出须遵循财务会计制度，并经监事会审查、负责人审批。 -/
def expenditureProcedure (followsAccounting reviewedBySupervisors approvedByHead : Bool) : Bool :=
  followsAccounting && reviewedBySupervisors && approvedByHead

theorem expenditureNeedsHeadApproval (approvedByHead : Bool) :
    expenditureProcedure true true approvedByHead = approvedByHead := by
  rfl

example : expenditureProcedure true true true = true := by decide
example : expenditureProcedure true false true = false := by decide

/- 原文
第二十六条　农村集体经济组织应当实行财务公开制度，下列内容按季度在固定公开栏公开，也可以采取广播、会议、网络等形式辅助公开，并报乡镇人民政府（街道办事处）备案。
（一）财务计划；
（二）各项收入和支出；
（三）债权和债务；
（四）收益分配；
（五）各项资产资源；
（六）其他需要公开的事项。
-/

/- 集体经济组织财务公开和备案。规定事项须每季度在固定公开栏公开并报乡镇人民政府或街道办事处备案。广播等形式可作为辅助。 -/
def financialDisclosure (itemsComplete quarterlyOnNoticeboard filed : Bool)
    (_auxiliaryDisclosure : Bool) : Bool :=
  itemsComplete && quarterlyOnNoticeboard && filed

theorem auxiliaryDisclosureDoesNotReplaceNoticeboard (itemsComplete filed : Bool) :
    financialDisclosure itemsComplete false filed true = false := by
  cases itemsComplete <;> rfl

example : financialDisclosure true true true false = true := by decide
example : financialDisclosure true true false true = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州农村集体经济促进和管理条例»


/- 《湘西土家族苗族自治州农村集体经济促进和管理条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2022-01-18，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081818225814401828fd3444e1069
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州农村集体经济促进和管理条例».Extra1

/- 原文
第一条　为了促进农村集体经济健康发展，规范农村集体经济组织管理，保障农村集体经济组织及其成员的合法权益，巩固脱贫攻坚成果，推进乡村振兴，实现共同富裕，根据《中华人民共和国乡村振兴促进法》和相关法律、法规，结合本州实际，制定本条例。
-/

/- 制定目的中的制度保障。归档立法目标包括促进集体经济健康发展、规范组织管理及保障组织和成员合法权益 -/
def servesInstitutionalPurposes (promotesDevelopment regulatesManagement protectsOrganization protectsMembers : Bool) : Bool :=
  promotesDevelopment && regulatesManagement && protectsOrganization && protectsMembers

theorem servesInstitutionalPurposesRequiresProtectsMembers (promotesDevelopment regulatesManagement protectsOrganization : Bool) :
    servesInstitutionalPurposes promotesDevelopment regulatesManagement protectsOrganization false = false := by simp [servesInstitutionalPurposes]

example : servesInstitutionalPurposes true true true true = true := by decide
example : servesInstitutionalPurposes true true true false = false := by decide

/- 原文
第二条　湘西土家族苗族自治州（以下简称州）行政区域内农村集体经济促进和管理活动，适用于本条例。
-/

/- 地域及事项适用范围。本州内农村集体经济促进或管理活动适用本条例，ruralCollectiveWork 表示该两类活动之一 -/
def ordinanceApplies (withinPrefecture ruralCollectiveWork : Bool) : Bool :=
  withinPrefecture && ruralCollectiveWork

theorem ordinanceAppliesRequiresWithinPrefecture (ruralCollectiveWork : Bool) :
    ordinanceApplies false ruralCollectiveWork = false := by simp [ordinanceApplies]

example : ordinanceApplies true true = true := by decide
example : ordinanceApplies false true = false := by decide

/- 原文
第三条　本条例所称农村集体经济，是指农村集体经济组织成员利用集体所有的资源要素，通过合作与联合实现共同发展的一种经济形态。
本条例所称农村集体经济组织，是指依法在农业农村行政主管部门注册登记赋码设立的具有公有制性质和特别法人资格的
乡（镇、街道办事处）股份经济合作总社（经济联合总社）、村（社区）股份经济合作联合社（经济联合社）、村民小组股份经
济合作社（经济合作社）。
-/

/- 农村集体经济组织的定义。以对应层级合作组织类别、农业农村主管部门依法登记赋码、公有制性质及特别法人资格共同限定 -/
inductive CooperativeLevel where
  | townshipGeneral | villageUnion | groupCooperative | other

def qualifiesAsRuralOrganization (level : CooperativeLevel)
    (registeredWithCode publicOwnership specialLegalPerson : Bool) : Bool :=
  match level with
  | .other => false
  | _ => registeredWithCode && publicOwnership && specialLegalPerson

theorem noOrganizationWithoutRegistration (level : CooperativeLevel)
    (publicOwnership specialLegalPerson : Bool) :
    qualifiesAsRuralOrganization level false publicOwnership specialLegalPerson = false := by
  cases level <;> simp [qualifiesAsRuralOrganization]

example : qualifiesAsRuralOrganization .villageUnion true true true = true := by decide
example : qualifiesAsRuralOrganization .other true true true = false := by decide

/- 原文
第四条　农村集体经济促进和管理应当遵循政府推动、集体所有、因地制宜、民主管理、科学发展的原则。
-/

/- 农村集体经济促进和管理原则。同时考察政府推动、集体所有、因地制宜、民主管理和科学发展 -/
def followsDevelopmentPrinciples (governmentPromotion collectiveOwnership localAdaptation democraticManagement scientificDevelopment : Bool) : Bool :=
  governmentPromotion && collectiveOwnership && localAdaptation && democraticManagement && scientificDevelopment

theorem followsDevelopmentPrinciplesRequiresDemocraticManagement (governmentPromotion collectiveOwnership localAdaptation scientificDevelopment : Bool) :
    followsDevelopmentPrinciples governmentPromotion collectiveOwnership localAdaptation false scientificDevelopment = false := by simp [followsDevelopmentPrinciples]

example : followsDevelopmentPrinciples true true true true true = true := by decide
example : followsDevelopmentPrinciples true true true false true = false := by decide

/- 原文
第五条　州人民政府负责农村集体经济工作的组织和领导。
县（市）人民政府负责农村集体经济工作的统筹协调、指导服务和监督检查。
乡镇人民政府（街道办事处）负责农村集体经济工作的指导、服务和监督管理工作，明确专门机构和人员承担具体工作。
村（居）民委员会支持引导村（居）民积极发展本村（社区）
集体经济，为农村集体济发展提供生产条件。
-/

/- 乡镇政府和街道办事处职责。在指导服务、监督管理之外，应明确承担具体工作的专门机构与人员 -/
def townshipManagementComplete (guides serves supervises namesOffice assignsStaff : Bool) : Bool :=
  guides && serves && supervises && namesOffice && assignsStaff

theorem townshipManagementCompleteRequiresAssignsStaff (guides serves supervises namesOffice : Bool) :
    townshipManagementComplete guides serves supervises namesOffice false = false := by simp [townshipManagementComplete]

example : townshipManagementComplete true true true true true = true := by decide
example : townshipManagementComplete true true true true false = false := by decide

/- 原文
第六条　州、县（市）农业农村主管部门负责农村集体经济的行业管理和指导服务。财政、发展和改革、自然资源和规划、人力资源和社会保障、乡村振兴、金融保险、税务、商务、科技、审计、市场监管等部门在各自职责范围内做好农村集体经济促进和管理工作。
-/

/- 农业农村主管部门职责。州、县市农业农村主管部门负责行业管理和指导服务 -/
def agricultureDepartmentDutiesMet (managesSector providesGuidance providesServices : Bool) : Bool :=
  managesSector && providesGuidance && providesServices

theorem agricultureDepartmentDutiesMetRequiresManagesSector (providesGuidance providesServices : Bool) :
    agricultureDepartmentDutiesMet false providesGuidance providesServices = false := by simp [agricultureDepartmentDutiesMet]

example : agricultureDepartmentDutiesMet true true true = true := by decide
example : agricultureDepartmentDutiesMet false true true = false := by decide

/- 原文
第七条　州、县（市）人民政府对指导农村集体经济组织建设、壮大农村集体经济作出显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
-/

/- 表彰奖励。州、县市政府对指导组织建设、壮大集体经济成绩显著的单位或个人按国家规定表彰和奖励 -/
def recognitionRuleSatisfied (significantAchievement nationalRulesFollowed commendation reward : Bool) : Bool :=
  significantAchievement && nationalRulesFollowed && commendation && reward

theorem recognitionRuleSatisfiedRequiresNationalRulesFollowed (significantAchievement commendation reward : Bool) :
    recognitionRuleSatisfied significantAchievement false commendation reward = false := by simp [recognitionRuleSatisfied]

example : recognitionRuleSatisfied true true true true = true := by decide
example : recognitionRuleSatisfied true false true true = false := by decide

/- 原文
第八条　鼓励、引导、支持人民团体、社会组织、企事业单位和个人等社会各方面参与农村集体经济促进和管理活动。
-/

/- 鼓励社会参与。人民团体、社会组织、企事业单位和个人参与促进或管理活动属于鼓励引导支持的范围 -/
inductive SocialParticipant where
  | massOrganization | socialOrganization | enterpriseOrInstitution | individual

inductive CollectiveActivity where
  | promotion | management | unrelated

def encouragesParticipation (_participant : SocialParticipant) (activity : CollectiveActivity) : Bool :=
  match activity with
  | .promotion | .management => true
  | .unrelated => false

theorem socialOrganizationsEncouragedInManagement :
    encouragesParticipation .socialOrganization .management = true := rfl

example : encouragesParticipation .individual .promotion = true := by decide
example : encouragesParticipation .massOrganization .unrelated = false := by decide

/- 原文
第九条　州、县（市）人民政府应当加强财政、项目、土地、人才、水电气、金融、保险、税收、电商、科技等政策支持，促进农村集体经济发展。
-/

/- 政府政策支持职责。以州、县市政府的财政、项目、土地、人才、公用事业、金融保险、税收、电商、科技政策支持领域为检查项 -/
def coversSupportAreas (fiscal projects land talent utilities finance insurance tax ecommerce technology : Bool) : Bool :=
  fiscal && projects && land && talent && utilities && finance && insurance && tax && ecommerce && technology

theorem coversSupportAreasRequiresUtilities (fiscal projects land talent finance insurance tax ecommerce technology : Bool) :
    coversSupportAreas fiscal projects land talent false finance insurance tax ecommerce technology = false := by simp [coversSupportAreas]

example : coversSupportAreas true true true true true true true true true true = true := by decide
example : coversSupportAreas true true true true false true true true true true = false := by decide

/- 原文
第十条　农村集体经济资产经营以效益为中心，统筹兼顾分配与积累，促进集体资产保值增值。农村集体资产范围包括：
（一）集体所有的土地、森林、山岭、草原、荒地、滩涂等资源性资产；
（二）集体所有的用于经营的房屋、建筑物、机器设备、工
具器具、农业基础设施、集体投资兴办的企业及其所持有的其他经济组织的资产份额、无形资产等经营性资产；
（三）集体所有的用于公共服务的教育、科技、文化、卫生、
体育等方面的非经营性资产；
（四）接受政府拨款、减免税费、社会捐赠等形成的资产；
（五）依法属于成员集体所有的其他资产鼓励农村集体经济组织以低风险、可持续的方式盘活农村集体资产经营权，发展物业经济、服务经济、资源经济，通过承包、租赁、入股、招商或自主经营等多种路径，因地制宜培育发展新型农村集体经济，获得稳定收入。
-/

/- 鼓励盘活农村集体资产经营权。对农村集体经济组织以低风险、可持续方式盘活集体资产经营权的鼓励进行识别 -/
def encouragedAssetRevitalization (ruralOrganization usesCollectiveOperatingRights lowRisk sustainable : Bool) : Bool :=
  ruralOrganization && usesCollectiveOperatingRights && lowRisk && sustainable

theorem encouragedAssetRevitalizationRequiresSustainable (ruralOrganization usesCollectiveOperatingRights lowRisk : Bool) :
    encouragedAssetRevitalization ruralOrganization usesCollectiveOperatingRights lowRisk false = false := by simp [encouragedAssetRevitalization]

example : encouragedAssetRevitalization true true true true = true := by decide
example : encouragedAssetRevitalization true true true false = false := by decide

/- 原文
第十一条　州、县（市）人民政府应当将农村集体经济发展纳入国民经济和社会发展规划，将农村集体经济发展工作经费列入同级财政预算。
州、县（市）财政主管部门应当安排专项资金，可以采取资金整合、先建后补、以奖代补、政府与社会资本合作、政府引导基金等方式，支持发展壮大农村集体经济。
-/

/- 规划与财政支持职责。州、县市政府纳入经济社会发展规划并列入同级财政预算，同级财政主管部门安排专项资金 -/
def collectiveFundingDutiesMet (inDevelopmentPlan inSameLevelBudget specialFundsAllocated : Bool) : Bool :=
  inDevelopmentPlan && inSameLevelBudget && specialFundsAllocated

theorem collectiveFundingDutiesMetRequiresInSameLevelBudget (inDevelopmentPlan specialFundsAllocated : Bool) :
    collectiveFundingDutiesMet inDevelopmentPlan false specialFundsAllocated = false := by simp [collectiveFundingDutiesMet]

example : collectiveFundingDutiesMet true true true = true := by decide
example : collectiveFundingDutiesMet true false true = false := by decide

/- 原文
第十二条　州、县（市）人民政府及有关部门应当支持农村集体经济组织承担发展农业和农村经济的建设项目。除法律法规规定应当进行招投标的项目和上级对财政资金使用方式有规定的支农项目外，在同等条件下按照程序优先安排一定比例的建设项目，由符合专业条件的农村集体经济组织或农村集体经济组织参股的经济实体实施。支持农村集体经济组织独立或与企业联合开发、投资兴建农业产业化基地、农产品加工企业，并将道路、供水、供电、供气等基础设施项目优先纳入项目计划。
国家投资的农村饮水、小型农田水利灌溉、垃圾处理、文化健身、村组停车场、光伏发电、乡（镇）村（社区）农贸市场等公益事业和基础设施项目所形成的固定资产，可以确权到村的，按照国家有关规定交由农村集体经济组织管护，收益归其所有。
-/

/- 农业农村经济建设项目优先安排。同等条件下依法依程序优先安排一定比例项目给具备专业条件的集体经济组织或其参股实体，排除法定招投标及上级另定资金使用方式的支农项目 -/
def qualifiesForProjectPriority (equalConditions qualifiedApplicant followsProcedure
    mandatoryBidding superiorFundingRules : Bool) : Bool :=
  equalConditions && qualifiedApplicant && followsProcedure &&
    !mandatoryBidding && !superiorFundingRules

theorem mandatoryBiddingExcludesPriority (equalConditions qualifiedApplicant followsProcedure
    superiorFundingRules : Bool) :
    qualifiesForProjectPriority equalConditions qualifiedApplicant followsProcedure
      true superiorFundingRules = false := by simp [qualifiesForProjectPriority]

example : qualifiesForProjectPriority true true true false false = true := by decide
example : qualifiesForProjectPriority true true true false true = false := by decide

/- 原文
第十三条　州、县（市）自然资源等部门应当对农村集体经济组织发展集体经济在建设用地指标方面给予重点支持和优先保障。开展耕地占补平衡指标有偿交易，对农村集体经济组织通过农村闲置宅基地整理、土地整治、高标准农田建设等新增耕地进行节余指标交易形成的收益，纳入预算，优先发展壮大村集体经济。
在国土空间规划、村庄规划中预留农村集体经济发展用地，指导农村集体经济组织开展农村集体经营性建设用地入市和集体建设用地利用。
农村集体经济组织为工商企业等社会资本流转土地经营权提供服务的，可以收取适量管理费用。
-/

/- 新增耕地节余指标交易收益。该类集体经济组织交易收益纳入预算，并优先用于发展壮大村集体经济 -/
def surplusRevenueHandled (includedInBudget prioritizesVillageEconomy : Bool) : Bool :=
  includedInBudget && prioritizesVillageEconomy

theorem surplusRevenueHandledRequiresIncludedInBudget (prioritizesVillageEconomy : Bool) :
    surplusRevenueHandled false prioritizesVillageEconomy = false := by simp [surplusRevenueHandled]

example : surplusRevenueHandled true true = true := by decide
example : surplusRevenueHandled false true = false := by decide

/- 原文
第十四条　州、县（市）人民政府应当将乡镇（街道办事处）、村（社区）农村经营管理人才纳入乡村振兴人才培养计划。州、县（市）人力资源和社会保障、农业农村、乡村振兴、商务、科技等部门应当对农村集体经济组织主要经营管理人员、组织成员开展市场经济、实用技术、政策法规和经营管理技能等方面的培训，提高管理人员发展壮大农村集体经济的能力。
-/

/- 人才培养及培训职责。州、县市政府将乡镇街道和村社区农村经营管理人才纳入乡村振兴人才培养计划，有关部门对组织主要管理人员和成员开展培训 -/
def collectiveTrainingDutiesMet (townshipTalentInPlan villageTalentInPlan trainsManagers trainsMembers : Bool) : Bool :=
  townshipTalentInPlan && villageTalentInPlan && trainsManagers && trainsMembers

theorem collectiveTrainingDutiesMetRequiresTrainsMembers (townshipTalentInPlan villageTalentInPlan trainsManagers : Bool) :
    collectiveTrainingDutiesMet townshipTalentInPlan villageTalentInPlan trainsManagers false = false := by simp [collectiveTrainingDutiesMet]

example : collectiveTrainingDutiesMet true true true true = true := by decide
example : collectiveTrainingDutiesMet true true true false = false := by decide

/- 原文
第十五条　农村集体经济组织从事农业生产、农产品初加工等经营活动用电，执行农业生产用电价格。农村集体经济组织用水、用气按照有关规定给予优惠。
-/

/- 农业生产用电价格。农村集体经济组织农业生产、农产品初加工等经营活动用电执行农业生产用电价格 -/
inductive ElectricityUse where
  | agriculturalProduction | primaryProcessing | otherQualifyingActivity | unrelated

def agriculturalElectricityRate (isCollective : Bool) (use : ElectricityUse) : Bool :=
  match use with
  | .unrelated => false
  | _ => isCollective

theorem primaryProcessingGetsAgriculturalRate :
    agriculturalElectricityRate true .primaryProcessing = true := rfl

example : agriculturalElectricityRate true .agriculturalProduction = true := by decide
example : agriculturalElectricityRate true .unrelated = false := by decide

/- 原文
第十六条　州行政区域内的金融机构采取措施，计划优先、简化程序、利率优惠为农村集体经济组织提供多渠道的资金支持。鼓励银行金融机构把农村集体经济组织纳入信用评级授信范围，商业性金融机构与担保机构合作开发有利于农村集体经济发展的金融产品，提供精准金融服务。
-/

/- 州内金融机构资金支持措施。州内金融机构对农村集体经济组织提供多渠道资金支持时实行计划优先、简化程序和利率优惠 -/
def financialSupportMeasuresMet (inPrefecture forRuralOrganization multipleChannels priority simplifiesProcedure preferredRate : Bool) : Bool :=
  inPrefecture && forRuralOrganization && multipleChannels && priority && simplifiesProcedure && preferredRate

theorem financialSupportMeasuresMetRequiresSimplifiesProcedure (inPrefecture forRuralOrganization multipleChannels priority preferredRate : Bool) :
    financialSupportMeasuresMet inPrefecture forRuralOrganization multipleChannels priority false preferredRate = false := by simp [financialSupportMeasuresMet]

example : financialSupportMeasuresMet true true true true true true = true := by decide
example : financialSupportMeasuresMet true true true true false true = false := by decide

/- 原文
第十七条　州、县（市）人民政府鼓励保险机构开发适合农村集体经济组织的保险产品，可以按有关规定，协助保险机构办理农村集体经济组织的专项保险业务，并给予必要的保费补贴。
-/

/- 专项保险协助权限。州、县市政府可以按有关规定协助保险机构办理农村集体经济组织专项保险，给予必要保费补贴 -/
def insuranceAssistancePermitted (prefectureOrCounty followsRules specialCollectiveInsurance : Bool) : Bool :=
  prefectureOrCounty && followsRules && specialCollectiveInsurance

theorem insuranceAssistancePermittedRequiresFollowsRules (prefectureOrCounty specialCollectiveInsurance : Bool) :
    insuranceAssistancePermitted prefectureOrCounty false specialCollectiveInsurance = false := by simp [insuranceAssistancePermitted]

example : insuranceAssistancePermitted true true true = true := by decide
example : insuranceAssistancePermitted true false true = false := by decide

/- 原文
第十八条　州、县（市）税务主管部门应当依法落实农村集体经济组织享受税收优惠。税务、财政、农业农村等部门建立联席机制，落实税费减免政策。
-/

/- 税收优惠与联席机制。税务部门依法落实优惠，税务、财政、农业农村等部门建立联席机制落实税费减免 -/
def taxPreferenceImplementation (lawfulTaxPreferences jointMechanism implementsReductions : Bool) : Bool :=
  lawfulTaxPreferences && jointMechanism && implementsReductions

theorem taxPreferenceImplementationRequiresJointMechanism (lawfulTaxPreferences implementsReductions : Bool) :
    taxPreferenceImplementation lawfulTaxPreferences false implementsReductions = false := by simp [taxPreferenceImplementation]

example : taxPreferenceImplementation true true true = true := by decide
example : taxPreferenceImplementation true false true = false := by decide

/- 原文
第十九条　州、县（市）人民政府应当加强以电子商务为重点的农产品流通信息化建设，支持供销合作社、邮政快递等企业延伸乡村物流服务网络，加强村级电子商务服务站点建设，推动农产品进城、工业品下乡。州、县（市）商务主管部门应当指导农村集体经济组织建设电子商务服务平台和农产品冷链物流，给予适当的资金补助。
-/

/- 商务主管部门职责。州、县市商务主管部门指导农村集体经济组织建设电商平台和农产品冷链物流，给予适当资金补助 -/
def commerceDepartmentDutiesMet (platformGuidance coldChainGuidance appropriateSubsidies : Bool) : Bool :=
  platformGuidance && coldChainGuidance && appropriateSubsidies

theorem commerceDepartmentDutiesMetRequiresColdChainGuidance (platformGuidance appropriateSubsidies : Bool) :
    commerceDepartmentDutiesMet platformGuidance false appropriateSubsidies = false := by simp [commerceDepartmentDutiesMet]

example : commerceDepartmentDutiesMet true true true = true := by decide
example : commerceDepartmentDutiesMet true false true = false := by decide

/- 原文
第二十条　州、县（市）人民政府应当组织科技、科协、高校、农科院所和其他企事业单位选派科技人员担任农村集体经济组织的科技特派员，指导发展农村特色产业。鼓励和支持科技特派员带技术和项目入股农村集体经济组织，推动农村集体经济发展。州、县（市）人民政府应当加强农业技术服务体系建设，建立有利于农业科技成果转化服务的激励机制和利益分享机制。
-/

/- 农业科技组织服务职责。州、县市政府组织选派科技特派员指导特色产业，建设技术服务体系和科技成果转化激励、利益分享机制 -/
def scienceServiceDutiesMet (assignsSpecialists guidesLocalIndustries buildsServiceSystem hasIncentives sharesBenefits : Bool) : Bool :=
  assignsSpecialists && guidesLocalIndustries && buildsServiceSystem && hasIncentives && sharesBenefits

theorem scienceServiceDutiesMetRequiresSharesBenefits (assignsSpecialists guidesLocalIndustries buildsServiceSystem hasIncentives : Bool) :
    scienceServiceDutiesMet assignsSpecialists guidesLocalIndustries buildsServiceSystem hasIncentives false = false := by simp [scienceServiceDutiesMet]

example : scienceServiceDutiesMet true true true true true = true := by decide
example : scienceServiceDutiesMet true true true true false = false := by decide

/- 原文
第二十一条　农村集体经济组织应当建立健全村党组织领导机制、法人治理机制、监督管理机制、风险防范机制、收益分配机制，符合市场经济发展要求，促进集体资产保值增值，维护成员的利益。
-/

/- 农村集体经济组织治理机制。建立健全村党组织领导、法人治理、监督管理、风险防范和收益分配机制 -/
def governanceMechanismsComplete (partyLeadership corporateGovernance supervision riskPrevention distribution : Bool) : Bool :=
  partyLeadership && corporateGovernance && supervision && riskPrevention && distribution

theorem governanceMechanismsCompleteRequiresRiskPrevention (partyLeadership corporateGovernance supervision distribution : Bool) :
    governanceMechanismsComplete partyLeadership corporateGovernance supervision false distribution = false := by simp [governanceMechanismsComplete]

example : governanceMechanismsComplete true true true true true = true := by decide
example : governanceMechanismsComplete true true true false true = false := by decide

/- 原文
第二十二条　农村集体经济组织在基层党组织领导下，理顺农村集体经济组织与村民委员会的职能关系，有效承担集体经济经营管理事务。在有需要且条件许可的村（社区），可以实行村（居）民委员会事务和集体经济事务分离。
-/

/- 村级事务分离权限。村或社区确有需要且条件许可的，可以分离村居民委员会事务与集体经济事务 -/
def affairsMayBeSeparated (villageOrCommunity separationNeeded conditionsAllow : Bool) : Bool :=
  villageOrCommunity && separationNeeded && conditionsAllow

theorem affairsMayBeSeparatedRequiresConditionsAllow (villageOrCommunity separationNeeded : Bool) :
    affairsMayBeSeparated villageOrCommunity separationNeeded false = false := by simp [affairsMayBeSeparated]

example : affairsMayBeSeparated true true true = true := by decide
example : affairsMayBeSeparated true true false = false := by decide

/- 原文
第二十三条　农村集体经济组织设成员（代表）大会、理事会、监事会等组织机构。成员大会是农村集体经济组织最高权力机构，理事会是农村集体经济组织日常决策、管理和执行机构，理事会成员人数为三人或五人。理事长是法定代表人，主持理事会工作。理事长由特殊原因不能履行职务时，由副理事长或理事长委托的理事会成员主持工作。监事会是农村集体经济组织的内部监督机构，监事会成员人数一般为三人，理事会成员、财务会计人员及其近亲属不得担任监事会成员。理事会、监事会每届任期五年，可以连选连任。
-/

/- 理事会人数。理事会设三名或五名成员 -/
def validDirectorCount (count : Nat) : Bool :=
  count == 3 || count == 5

theorem fourDirectorsNotAllowed : validDirectorCount 4 = false := by decide

example : validDirectorCount 5 = true := by decide
example : validDirectorCount 6 = false := by decide

/- 原文
第二十四条　农村集体经济组织应当建立健全资产资源管理制度、财务管理制度、经营管理制度、农村产权流转交易制度、内部监督等制度。
-/

/- 农村集体经济组织管理制度。建立资产资源、财务、经营、农村产权流转交易和内部监督制度 -/
def managementSystemsComplete (assetManagement finance operations propertyTransactions internalOversight : Bool) : Bool :=
  assetManagement && finance && operations && propertyTransactions && internalOversight

theorem managementSystemsCompleteRequiresPropertyTransactions (assetManagement finance operations internalOversight : Bool) :
    managementSystemsComplete assetManagement finance operations false internalOversight = false := by simp [managementSystemsComplete]

example : managementSystemsComplete true true true true true = true := by decide
example : managementSystemsComplete true true true false true = false := by decide

/- 原文
第二十七条　农村集体经济组织应当建立健全经营风险防控制度，不得违规举债发展集体经济，未经成员（代表）大会同意，不得擅自为本集体经济组织以外的组织和个人提供担保。农村集体经济组织以其合法取得的除集体土地等资源性资产所有权以外的集体经营性资产对债务承担责任。乡镇人民政府（街道办事处）应当加强农村集体经济组织债务风险防控。
-/

/- 对外担保前置程序。集体经济组织为外部组织或个人提供担保，须经成员或成员代表大会同意；模型只判定该款同意要求 -/
def meetsGuaranteeApprovalRule (externalRecipient assemblyApproved : Bool) : Bool :=
  !externalRecipient || assemblyApproved

theorem outsideGuaranteeRequiresAssembly (assemblyApproved : Bool) :
    meetsGuaranteeApprovalRule true assemblyApproved = assemblyApproved := by
  simp [meetsGuaranteeApprovalRule]

example : meetsGuaranteeApprovalRule true true = true := by decide
example : meetsGuaranteeApprovalRule true false = false := by decide

/- 原文
第二十八条　农村集体经济组织应当坚持效益决定分配、集体福利与成员增收兼顾的原则。根据有关法律制度和内部章程规定，集体收入优先用于公益事业、集体福利和帮困救助，可分配收益按成员持有的集体经营性资产股份（份额）分红。农村集体经济组织应当根据当年经营收益和上年未分配收益情况，制订年度收益分配方案，经成员（代表）大会审议通过后，报乡镇人民政府（街道办事处）备案。农村集体经济组织本年可分配收益按以下顺序进行分配：
（一）公积金、公益金一般提取年可支配收入的
30，具体比例由集体经济组织成员民主决定。公积金用于转增资本、发展再生产、弥补亏损等，公益金用于集体福利、帮困救助、文化教育、卫生及公益设施建设等方面的支出。
（二）按持有农村集体经济组织资产股份（份额）分红，分红方式可采取现金分配或者增加股本金用于再发展。农村集体经济收入不高时，应主要用于集体经济积累和发展再生产，可不进行分配。属于村集体的原扶贫项目资产收益按扶贫项目资产管理有关规定执行。
-/

/- 年度收益分配方案程序。依据当年经营收益与上年未分配收益拟定，经成员大会或成员代表大会审议通过后向乡镇政府或街道办备案 -/
def distributionProcedureComplete (usesCurrentReturns usesPriorUnallocatedReturns assemblyPassed filedAfterApproval : Bool) : Bool :=
  usesCurrentReturns && usesPriorUnallocatedReturns && assemblyPassed && filedAfterApproval

theorem distributionProcedureCompleteRequiresAssemblyPassed (usesCurrentReturns usesPriorUnallocatedReturns filedAfterApproval : Bool) :
    distributionProcedureComplete usesCurrentReturns usesPriorUnallocatedReturns false filedAfterApproval = false := by simp [distributionProcedureComplete]

example : distributionProcedureComplete true true true true = true := by decide
example : distributionProcedureComplete true true false true = false := by decide

/- 原文
第二十九条　对兼任集体经济组织负责人的村"两委"成员及其他领取财政报酬的专干，不得另发固定报酬，可以根据参与度、贡献度给予奖励。
农村集体经济组织当年经营收益绝对数额或增长比例达到一定数量时，由农村集体经济组织提出奖励方案，按照规定程序，可以对作出突出贡献的农村集体经济组织在职员工（含兼任集体经济组织职务的村"两委"成员）进行奖励，奖励金额不超过当年农村集体经济经营收入净利润的
20。不得举债发放管理人员奖金。
-/

/- 管理人员奖金发放限制。不得举债发放管理人员奖金。另建模兼任集体经济组织负责人的村两委成员及其他财政供酬专干不得另领固定报酬的限制 -/
def meetsManagementPayRestrictions (coveredDualRole extraFixedPay debtFundedBonus : Bool) : Bool :=
  !(coveredDualRole && extraFixedPay) && !debtFundedBonus

theorem dualRoleBarsExtraFixedPay (debtFundedBonus : Bool) :
    meetsManagementPayRestrictions true true debtFundedBonus = false := by
  simp [meetsManagementPayRestrictions]

example : meetsManagementPayRestrictions true false false = true := by decide
example : meetsManagementPayRestrictions false false true = false := by decide

/- 原文
第三十条　州、县（市）人民政府应当定期向本级人民代表大会或常务委员会报告农村集体经济促进和管理工作情况。乡镇人民政府（街道办事处）应当向本级人民代表大会报告农村集体经济促进和管理工作情况。
-/

/- 本级人大报告对象。州、县市政府定期向本级人大或其常委会报告，乡镇政府或街道办向本级人大报告 -/
def usesCorrectReportingBody (prefectureOrCounty toSameLevelCongress
    toItsStandingCommittee : Bool) : Bool :=
  toSameLevelCongress || (prefectureOrCounty && toItsStandingCommittee)

theorem townshipStandingCommitteeDoesNotSatisfy :
    usesCorrectReportingBody false false true = false := by decide

example : usesCorrectReportingBody true false true = true := by decide
example : usesCorrectReportingBody false false false = false := by decide

/- 原文
第三十一条　州、县（市）人民政府应当将农村集体经济促进和管理工作纳入乡村振兴工作考核评价体系，定期开展专项督查活动。
州、县（市）监察机关应当会同各职能部门加强对农村集体经济促进和管理工作的监督检查，严肃查处违纪违规行为。
-/

/- 乡村振兴考核与专项督查。州、县市政府纳入乡村振兴工作考核评价体系并定期开展专项督查 -/
def ruralRevitalizationOversightComplete (inEvaluationFramework periodicSpecialInspection : Bool) : Bool :=
  inEvaluationFramework && periodicSpecialInspection

theorem ruralRevitalizationOversightCompleteRequiresPeriodicSpecialInspection (inEvaluationFramework : Bool) :
    ruralRevitalizationOversightComplete inEvaluationFramework false = false := by simp [ruralRevitalizationOversightComplete]

example : ruralRevitalizationOversightComplete true true = true := by decide
example : ruralRevitalizationOversightComplete true false = false := by decide

/- 原文
第三十二条　州、县（市）人民政府农村经营管理部门负责指导农村集体经济组织的审计工作。
乡镇人民政府（街道办事处）农业综合服务中心负责农村集体经济组织下列事务的审计工作：
（一）资金、财产的验证和使用管理情况；
（二）财务收支和有关的经济活动及其经济效益；
（三）财务管理制度的制定和执行情况；
（四）承包合同的签订和履行情况；
（五）收益（利润）分配情况；
（六）承包费等集体专项资金的预算、提取和使用情况；
（七）村集体公益事业建设筹资筹劳情况；
（八）村集体经济组织负责人任期目标和离任经济责任；
（九）侵占集体财产等损害农村集体经济组织利益的行为；
（十）乡（镇）村帐代管服务中心代管的集体资金管理情况；
（十一）当地人民政府、国家审计机关和上级业务主管部门等委托的其他审计事项。
审计人员在审计监督时，可以检查农村集体经济组织账目、实物和相关资料，必要时，报请相关负责人批准，可以封存相关资料。
农村集体经济组织应当按照要求提供相关资料，不得阻碍审计人员依法开展审计，并按照审计整改意见进行整改，报告整改情况。
-/

/- 被审计组织配合与整改义务。按要求提供资料，不阻碍依法审计，依意见整改并报告整改情况 -/
def collectiveAuditCooperationComplete (providesInformation allowsLawfulAudit implementsRectification reportsRectification : Bool) : Bool :=
  providesInformation && allowsLawfulAudit && implementsRectification && reportsRectification

theorem collectiveAuditCooperationCompleteRequiresReportsRectification (providesInformation allowsLawfulAudit implementsRectification : Bool) :
    collectiveAuditCooperationComplete providesInformation allowsLawfulAudit implementsRectification false = false := by simp [collectiveAuditCooperationComplete]

example : collectiveAuditCooperationComplete true true true true = true := by decide
example : collectiveAuditCooperationComplete true true true false = false := by decide

/- 原文
第三十三条　农村集体经济组织的理事会成员、监事会成员、经营管理人员，以及代行农村集体资产管理职能的村民委员会成员有下列行为之一的，由州、县（市）人民政府有关部门、乡镇人民政府（街道办事处）责令限期改正；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）非法改变农村集体资产所有权的；
（二）违法处置、侵占、损害农村集体资产的；
（三）不按照规定进行资产登记、资产评估、建立财务会计及档案管理制度的；
（四）违反法律、法规和组织章程规定决定本集体经济组织重大事项的；
（五）不按照组织章程规定履行经营管理职责的；
（六）向有关部门提供的财务报告等材料中，作虚假记载或者隐瞒重要事实的；
（七）管理人员离任时，未按照规定移交资料、印章的；
（八）其他损害农村集体经济组织利益的行为。
农村集体经济组织理事会成员、监事会成员及经营管理人员有以上行为之一的，州、县（市）人民政府农业农村主管部门和乡镇人民政府（街道办事处）可以向农村集体经济组织提出暂停职务或者予以罢免的建议。
-/

/- 责令限期改正触发条件。对理事会、监事会成员、经营管理人员或代行集体资产管理职能的村委会成员实施所列违法违规行为，触发主管主体责令限期改正 -/
def correctionOrderTriggered (specifiedPerson listedMisconduct : Bool) : Bool :=
  specifiedPerson && listedMisconduct

theorem correctionOrderTriggeredRequiresSpecifiedPerson (listedMisconduct : Bool) :
    correctionOrderTriggered false listedMisconduct = false := by simp [correctionOrderTriggered]

example : correctionOrderTriggered true true = true := by decide
example : correctionOrderTriggered false true = false := by decide

/- 原文
第三十四条　州、县（市）人民政府及其有关部门的工作人员在农村集体经济组织的指导监督工作中有下列行为之一的，依法给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）挪用、侵占、损害农村集体资产的；
（二）强制农村集体经济组织捐助或者向农村集体经济组织摊派的；
（三）收到投诉举报或者发现违规问题不及时处理，造成农村集体资产损失或者其他不良影响的；
（四）其他滥用职权、玩忽职守或者徇私舞弊的行为。
任何单位和个人违反规定向农村集体经济组织收费、集资、摊派的，由州、县（市）人民政府有关监督管理部门依法查处。
-/

/- 拖延处理违规线索的处分条件。州、县市政府及有关部门工作人员在指导监督中收到投诉举报或发现违规不及时处理，且造成损失或其他不良影响的，依法给予处分 -/
def disciplineForDelayedResponse (coveredWorker inGuidanceOrSupervision receivedTipOrDetectedViolation delayed adverseImpact : Bool) : Bool :=
  coveredWorker && inGuidanceOrSupervision && receivedTipOrDetectedViolation && delayed && adverseImpact

theorem disciplineForDelayedResponseRequiresAdverseImpact (coveredWorker inGuidanceOrSupervision receivedTipOrDetectedViolation delayed : Bool) :
    disciplineForDelayedResponse coveredWorker inGuidanceOrSupervision receivedTipOrDetectedViolation delayed false = false := by simp [disciplineForDelayedResponse]

example : disciplineForDelayedResponse true true true true true = true := by decide
example : disciplineForDelayedResponse true true true true false = false := by decide

/- 原文
第三十五条　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
-/

/- 上位法法律责任适用。存在违反本条例的行为，且法律或行政法规已经规定法律责任的，从其规定 -/
def usesHigherLevelLiabilityRule (violatesOrdinance liabilitySpecifiedInLawOrAdministrativeRegulation : Bool) : Bool :=
  violatesOrdinance && liabilitySpecifiedInLawOrAdministrativeRegulation

theorem usesHigherLevelLiabilityRuleRequiresLiabilitySpecifiedInLawOrAdministrativeRegulation (violatesOrdinance : Bool) :
    usesHigherLevelLiabilityRule violatesOrdinance false = false := by simp [usesHigherLevelLiabilityRule]

example : usesHigherLevelLiabilityRule true true = true := by decide
example : usesHigherLevelLiabilityRule true false = false := by decide

/- 原文
第三十六条　本条例自2022年5月1日起施行。
-/

/- 施行日。以有效民用日期的年月日整数序表示归档规定的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterCollectiveStart (date : Nat) : Bool := decide (20220501 ≤ date)

theorem collectiveEffectiveBoundary :
    onOrAfterCollectiveStart 20220430 = false ∧ onOrAfterCollectiveStart 20220501 = true := by
  decide

example : onOrAfterCollectiveStart 20220501 = true := by decide
example : onOrAfterCollectiveStart 20220430 = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州农村集体经济促进和管理条例».Extra1
