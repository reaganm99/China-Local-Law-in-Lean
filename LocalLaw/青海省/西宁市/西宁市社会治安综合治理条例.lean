import Std

/- 《西宁市社会治安综合治理条例》
西宁市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612864f23e23db
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市社会治安综合治理条例»

/- 原文
第二条　本市行政区域内的机关、团体、企事业单位、社区居民委员会和村（牧）民委员会及其他组织和公民均应遵守本条例。
-/

/- 本市行政区域内列举主体应遵守条例。本市行政区域内列举主体应遵守条例以原文明示的两项条件合取判定。 -/
def governanceApplies (withinCityTerritory listedSubject : Bool) : Bool :=
  withinCityTerritory && listedSubject

theorem governanceAppliesCharacterization (withinCityTerritory listedSubject : Bool) :
    governanceApplies withinCityTerritory listedSubject = true ↔ withinCityTerritory = true ∧ listedSubject = true := by
  cases withinCityTerritory <;> cases listedSubject <;> decide

example : governanceApplies true true = true := by decide
example : governanceApplies true false = false := by decide

/- 原文
第三条　社会治安综合治理的根本任务是动员和组织全社会的力量，运用政治、经济、行政、法律、文化、教育等手段进行综合治理，预防和惩治违法犯罪，维护社会治安秩序，保障社会稳定。
-/

/- 综合治理通过动员组织社会力量及运用多类治理手段实施。综合治理通过动员组织社会力量及运用多类治理手段实施以原文明示的两项条件合取判定。 -/
def governanceMobilization (socialParticipationOrganized multiSectorMethodsUsed : Bool) : Bool :=
  socialParticipationOrganized && multiSectorMethodsUsed

theorem governanceMobilizationCharacterization (socialParticipationOrganized multiSectorMethodsUsed : Bool) :
    governanceMobilization socialParticipationOrganized multiSectorMethodsUsed = true ↔ socialParticipationOrganized = true ∧ multiSectorMethodsUsed = true := by
  cases socialParticipationOrganized <;> cases multiSectorMethodsUsed <;> decide

example : governanceMobilization true true = true := by decide
example : governanceMobilization true false = false := by decide

/- 原文
第四条　社会治安综合治理必须遵循打防结合，预防为主的方针。坚持打击与防范并举，治标与治本兼顾，重在防范，重在治本，坚持专门工作与群众路线相结合及“谁主管，谁负责”的原则和“条块结合、以块为主”的属地管理原则，实行目标管理、领导责任查究和一票否决权制度。
-/

/- 综合治理实行目标管理及领导责任查究。综合治理实行目标管理及领导责任查究以原文明示的两项条件合取判定。 -/
def governanceAccountability (objectiveManagementImplemented leadershipAccountabilityImplemented : Bool) : Bool :=
  objectiveManagementImplemented && leadershipAccountabilityImplemented

theorem governanceAccountabilityCharacterization (objectiveManagementImplemented leadershipAccountabilityImplemented : Bool) :
    governanceAccountability objectiveManagementImplemented leadershipAccountabilityImplemented = true ↔ objectiveManagementImplemented = true ∧ leadershipAccountabilityImplemented = true := by
  cases objectiveManagementImplemented <;> cases leadershipAccountabilityImplemented <;> decide

example : governanceAccountability true true = true := by decide
example : governanceAccountability true false = false := by decide

/- 原文
第五条　社会治安综合治理工作包括打击、防范、教育、管理、建设、改造工作。社会治安综合治理的主要工作是：
（一）打击各种危害社会的违法犯罪活动，依法严惩严重危害社会治安的刑事犯罪分子；
（二）采取各种措施，严格管理制度，加强治安防范工作，堵塞违法犯罪活动的漏洞；
（三）加强对公民特别是青少年的思想政治教育和法制教育，提高文化、道德素质，增强法制观念，预防和减少违法犯罪；
（四）鼓励群众自觉维护社会秩序，同违法犯罪行为作斗争；
（五）积极排查调处、疏导民间各类矛盾纠纷，消除不安定因素；
（六）加强对违法犯罪人员的教育、挽救、改造工作，妥善安置刑满释放和解除劳教的人员，减少重新违法犯罪；
（七）加强铁路护路联防工作，保障铁路运输的安全畅通；
（八）加强对流动人口、暂住人口、租赁房屋的治安管理，并使其治安管理工作规范化；
（九）法律、法规规定的其他社会治安综合治理工作。
-/

/- 第（三）项公民教育工作涵盖思想政治教育和法制教育。第（三）项公民教育工作涵盖思想政治教育和法制教育以原文明示的两项条件合取判定。 -/
def civicEducationCoverage (civicPoliticalInstruction legalInstruction : Bool) : Bool :=
  civicPoliticalInstruction && legalInstruction

theorem civicEducationCoverageCharacterization (civicPoliticalInstruction legalInstruction : Bool) :
    civicEducationCoverage civicPoliticalInstruction legalInstruction = true ↔ civicPoliticalInstruction = true ∧ legalInstruction = true := by
  cases civicPoliticalInstruction <;> cases legalInstruction <;> decide

example : civicEducationCoverage true true = true := by decide
example : civicEducationCoverage true false = false := by decide

/- 原文
第六条　各级人民政府要把社会治安综合治理工作纳入本地区经济社会发展总体规划和年度计划。
-/

/- 各级政府将综合治理同时纳入经济社会发展总体规划和年度计划。各级政府将综合治理同时纳入经济社会发展总体规划和年度计划以原文明示的两项条件合取判定。 -/
def governancePlanningIncluded (includedInOverallPlan includedInAnnualPlan : Bool) : Bool :=
  includedInOverallPlan && includedInAnnualPlan

theorem governancePlanningIncludedCharacterization (includedInOverallPlan includedInAnnualPlan : Bool) :
    governancePlanningIncluded includedInOverallPlan includedInAnnualPlan = true ↔ includedInOverallPlan = true ∧ includedInAnnualPlan = true := by
  cases includedInOverallPlan <;> cases includedInAnnualPlan <;> decide

example : governancePlanningIncluded true true = true := by decide
example : governancePlanningIncluded true false = false := by decide

/- 原文
第七条　社会治安综合治理工作由各级人民政府统一组织实施。
公安机关是社会治安工作的主管部门，在社会治安综合治理工作中应当发挥职能作用。
-/

/- 各级政府统一组织实施与公安机关主管职责。各级政府统一组织实施与公安机关主管职责以原文明示的两项条件合取判定。 -/
def governanceRolesAssigned (governmentOrganizesImplementation policeActsAsCompetentAuthority : Bool) : Bool :=
  governmentOrganizesImplementation && policeActsAsCompetentAuthority

theorem governanceRolesAssignedCharacterization (governmentOrganizesImplementation policeActsAsCompetentAuthority : Bool) :
    governanceRolesAssigned governmentOrganizesImplementation policeActsAsCompetentAuthority = true ↔ governmentOrganizesImplementation = true ∧ policeActsAsCompetentAuthority = true := by
  cases governmentOrganizesImplementation <;> cases policeActsAsCompetentAuthority <;> decide

example : governanceRolesAssigned true true = true := by decide
example : governanceRolesAssigned true false = false := by decide

/- 原文
第九条　各级社会治安综合治理机构的主要职责：
（一）贯彻执行社会治安综合治理方针、政策和法律、法规；
（二）贯彻执行上级有关社会治安综合治理工作计划并组织实施；
（三）组织、指导、协调各部门、各单位落实综合治理措施；
（四）监督、检查本行政区域社会治安综合治理领导责任制、目标管理责任制的落实；
（五）定期分析社会治安形势，研究制定对策，总结推广社会治安综合治理工作经验；
（六）办理社会治安综合治理的其他事项。
-/

/- 第（二）项贯彻上级计划并组织实施。第（二）项贯彻上级计划并组织实施以原文明示的两项条件合取判定。 -/
def superiorPlanDutyMet (superiorPlanFollowed implementationOrganized : Bool) : Bool :=
  superiorPlanFollowed && implementationOrganized

theorem superiorPlanDutyMetCharacterization (superiorPlanFollowed implementationOrganized : Bool) :
    superiorPlanDutyMet superiorPlanFollowed implementationOrganized = true ↔ superiorPlanFollowed = true ∧ implementationOrganized = true := by
  cases superiorPlanFollowed <;> cases implementationOrganized <;> decide

example : superiorPlanDutyMet true true = true := by decide
example : superiorPlanDutyMet true false = false := by decide

/- 原文
第十一条　各级公安机关、人民检察院、人民法院、司法行政机关和人民武装警察部队应当严格依法履行职责，充分发挥在社会治安综合治理中的职能作用。
（一）公安机关应当依法打击刑事犯罪，及时查处侦破各种危害社会治安的违法犯罪案件，妥善处置各种突发事件，做好治安防范工作，制定、落实各项治安管理制度，加强对特种行业及流动、暂住人口和租赁房屋的治安管理，疏导、调处各种民间纠纷，检查、指导各单位内部的安全防范和群防群治工作，做好对刑满释放、解除劳动教养人员的回访、帮教工作；
（二）人民检察院应当通过依法行使检察职能，加强法律监督，提出检察建议，做好对监外执行人员改造的监督工作；
（三）人民法院应当做好刑事案件的审判工作，及时处理行政、民事案件，防止矛盾激化；
（四）司法行政机关应当加强对公民的法制宣传教育，做好对刑满释放和解除劳动教养人员的安置帮教工作，加强对人民调解组织的指导；
（五）人民武装警察部队要积极开展警民联防，加强治安巡逻，做好内部保卫和执勤工作。
-/

/- 第（四）项司法行政机关的法制宣传教育和人民调解组织指导职责。第（四）项司法行政机关的法制宣传教育和人民调解组织指导职责以原文明示的两项条件合取判定。 -/
def justiceAdministrationDuties (civicLegalEducationPromoted mediationOrganizationsGuided : Bool) : Bool :=
  civicLegalEducationPromoted && mediationOrganizationsGuided

theorem justiceAdministrationDutiesCharacterization (civicLegalEducationPromoted mediationOrganizationsGuided : Bool) :
    justiceAdministrationDuties civicLegalEducationPromoted mediationOrganizationsGuided = true ↔ civicLegalEducationPromoted = true ∧ mediationOrganizationsGuided = true := by
  cases civicLegalEducationPromoted <;> cases mediationOrganizationsGuided <;> decide

example : justiceAdministrationDuties true true = true := by decide
example : justiceAdministrationDuties true false = false := by decide

/- 原文
第十二条　各级教育行政部门和各类学校要注重学生的思想品德和法制教育，开展创建安全文明校园活动，健全学校治安保卫组织，建立和完善学校及其周边地区治安管理长效机制，落实社会治安防范措施。
-/

/- 教育行政部门和学校的思想品德及法制教育。教育行政部门和学校的思想品德及法制教育以原文明示的两项条件合取判定。 -/
def studentEducationCoverage (moralEducation legalEducation : Bool) : Bool :=
  moralEducation && legalEducation

theorem studentEducationCoverageCharacterization (moralEducation legalEducation : Bool) :
    studentEducationCoverage moralEducation legalEducation = true ↔ moralEducation = true ∧ legalEducation = true := by
  cases moralEducation <;> cases legalEducation <;> decide

example : studentEducationCoverage true true = true := by decide
example : studentEducationCoverage true false = false := by decide

/- 原文
第十五条　劳动保障部门要做好促进就业和再就业工作，建立健全劳动关系协调机制，加强社会保障工作，维护社会稳定。
-/

/- 劳动保障部门促进就业和再就业。劳动保障部门促进就业和再就业以原文明示的两项条件合取判定。 -/
def employmentPromotionCoverage (employmentPromoted reemploymentPromoted : Bool) : Bool :=
  employmentPromoted && reemploymentPromoted

theorem employmentPromotionCoverageCharacterization (employmentPromoted reemploymentPromoted : Bool) :
    employmentPromotionCoverage employmentPromoted reemploymentPromoted = true ↔ employmentPromoted = true ∧ reemploymentPromoted = true := by
  cases employmentPromoted <;> cases reemploymentPromoted <;> decide

example : employmentPromotionCoverage true true = true := by decide
example : employmentPromotionCoverage true false = false := by decide

/- 原文
第十六条　民政部门要加强基层政权和群众性自治组织的建设，加强社区建设，强化对各种社会团体的管理，做好社会救助工作，保障困难群众的基本生活，维护社会稳定。
-/

/- 民政部门的社区建设和社会救助职责。民政部门的社区建设和社会救助职责以原文明示的两项条件合取判定。 -/
def civilAffairsCommunityDuties (communityDevelopmentSupported socialAssistanceProvided : Bool) : Bool :=
  communityDevelopmentSupported && socialAssistanceProvided

theorem civilAffairsCommunityDutiesCharacterization (communityDevelopmentSupported socialAssistanceProvided : Bool) :
    civilAffairsCommunityDuties communityDevelopmentSupported socialAssistanceProvided = true ↔ communityDevelopmentSupported = true ∧ socialAssistanceProvided = true := by
  cases communityDevelopmentSupported <;> cases socialAssistanceProvided <;> decide

example : civilAffairsCommunityDuties true true = true := by decide
example : civilAffairsCommunityDuties true false = false := by decide

/- 原文
第十七条　卫生和药监部门要加大公共卫生监督管理力度，保障人民群众的健康和生命安全。
-/

/- 卫生和药监部门承担加强公共卫生监督管理的行政职责。卫生和药监部门承担加强公共卫生监督管理的行政职责以原文明示的两项条件合取判定。 -/
def publicHealthOversightDuty (healthOrDrugAuthority publicHealthOversightStrengthened : Bool) : Bool :=
  healthOrDrugAuthority && publicHealthOversightStrengthened

theorem publicHealthOversightDutyCharacterization (healthOrDrugAuthority publicHealthOversightStrengthened : Bool) :
    publicHealthOversightDuty healthOrDrugAuthority publicHealthOversightStrengthened = true ↔ healthOrDrugAuthority = true ∧ publicHealthOversightStrengthened = true := by
  cases healthOrDrugAuthority <;> cases publicHealthOversightStrengthened <;> decide

example : publicHealthOversightDuty true true = true := by decide
example : publicHealthOversightDuty true false = false := by decide

/- 原文
第十八条　铁道、交通、民航等部门要维护铁路、公路、车站、机场的运输秩序和治安秩序，配合公安机关打击破坏交通运输安全和利用交通运输工具进行的违法犯罪活动，打击车匪路霸，预防和减少交通运输事故。
-/

/- 铁道交通民航等部门维护运输秩序并预防减少运输事故。铁道交通民航等部门维护运输秩序并预防减少运输事故以原文明示的两项条件合取判定。 -/
def transportAdministrationDuties (transportOrderMaintained accidentPreventionSupported : Bool) : Bool :=
  transportOrderMaintained && accidentPreventionSupported

theorem transportAdministrationDutiesCharacterization (transportOrderMaintained accidentPreventionSupported : Bool) :
    transportAdministrationDuties transportOrderMaintained accidentPreventionSupported = true ↔ transportOrderMaintained = true ∧ accidentPreventionSupported = true := by
  cases transportOrderMaintained <;> cases accidentPreventionSupported <;> decide

example : transportAdministrationDuties true true = true := by decide
example : transportAdministrationDuties true false = false := by decide

/- 原文
第十九条　城建部门要结合城市总体规划的制定和实施，推进社会治安防范设施建设，指导物业管理公司参与社区治安防范工作。
-/

/- 城建部门结合总体规划的制定与实施履行职责。城建部门结合总体规划的制定与实施履行职责以原文明示的两项条件合取判定。 -/
def planningStagesCovered (planFormulationConsidered planImplementationConsidered : Bool) : Bool :=
  planFormulationConsidered && planImplementationConsidered

theorem planningStagesCoveredCharacterization (planFormulationConsidered planImplementationConsidered : Bool) :
    planningStagesCovered planFormulationConsidered planImplementationConsidered = true ↔ planFormulationConsidered = true ∧ planImplementationConsidered = true := by
  cases planFormulationConsidered <;> cases planImplementationConsidered <;> decide

example : planningStagesCovered true true = true := by decide
example : planningStagesCovered true false = false := by decide

/- 原文
第二十条　经济贸易管理部门要指导和督促企业搞好安全保卫，减少和防止安全隐患与事故。
-/

/- 经济贸易管理部门对企业履行安全保卫工作的指导及督促职责。经济贸易管理部门对企业履行安全保卫工作的指导及督促职责以原文明示的两项条件合取判定。 -/
def enterpriseGuidanceDuty (enterpriseGuided enterpriseSupervised : Bool) : Bool :=
  enterpriseGuided && enterpriseSupervised

theorem enterpriseGuidanceDutyCharacterization (enterpriseGuided enterpriseSupervised : Bool) :
    enterpriseGuidanceDuty enterpriseGuided enterpriseSupervised = true ↔ enterpriseGuided = true ∧ enterpriseSupervised = true := by
  cases enterpriseGuided <;> cases enterpriseSupervised <;> decide

example : enterpriseGuidanceDuty true true = true := by decide
example : enterpriseGuidanceDuty true false = false := by decide

/- 原文
第二十二条　工会、共青团、妇联应当在各自的工作范围内加强法制、道德、思想、纪律等方面的宣传教育；组织各种健康的群众性文化、体育、娱乐活动，抵御各种腐朽思想文化的侵蚀；配合有关部门做好保障妇女儿童、老年人和未成年人合法权益的工作。
-/

/- 群团在各自工作范围内组织群众性文化和体育活动。群团在各自工作范围内组织群众性文化和体育活动以原文明示的两项条件合取判定。 -/
def massActivitiesCoverage (communityCulturalActivities communitySportsActivities : Bool) : Bool :=
  communityCulturalActivities && communitySportsActivities

theorem massActivitiesCoverageCharacterization (communityCulturalActivities communitySportsActivities : Bool) :
    massActivitiesCoverage communityCulturalActivities communitySportsActivities = true ↔ communityCulturalActivities = true ∧ communitySportsActivities = true := by
  cases communityCulturalActivities <;> cases communitySportsActivities <;> decide

example : massActivitiesCoverage true true = true := by decide
example : massActivitiesCoverage true false = false := by decide

/- 原文
第二十三条　社区居民委员会、村（牧）民委员会在社会治安综合治理中的主要责任：
（一）对居（村、牧）民进行社会主义法制教育和道德教育；
（二）制订和完善居民公约、村民公约，开展各种形式的精神文明创建活动；
（三）建立健全群众性治安保卫组织和人民调解组织，做好治安防范工作，及时调解各种民间纠纷；
（四）落实防盗、防火、防破坏和其他治安灾害事故的具体措施；
（五）及时报告本辖区和涉及本辖区的群体性纠纷或者苗头，积极采取排解措施或者协助有关部门妥善处置；
（六）做好本辖区违法人员、刑满释放和解除劳动教养等人员的安置帮教工作；
（七）协助当地有关部门做好本村、本社区外来人员暂住、寄住和租赁房屋的管理工作；
（八）参加乡、镇人民政府、街道办事处组织的社会治安综合治理活动；
（九）组织居（村、牧）民参加治安联防，协助司法机关查处各类违法犯罪案件，做好禁赌、禁毒工作，反对邪教，制止封建迷信活动；
（十）经常开展安全、文明社区创建活动；
（十一）法律、法规规定的其他责任。
-/

/- 第（二）项制定完善居民或村民公约并开展精神文明创建。第（二）项制定完善居民或村民公约并开展精神文明创建以原文明示的两项条件合取判定。 -/
def communityConventionDuties (communityCovenantMaintained civicDevelopmentActivitiesHeld : Bool) : Bool :=
  communityCovenantMaintained && civicDevelopmentActivitiesHeld

theorem communityConventionDutiesCharacterization (communityCovenantMaintained civicDevelopmentActivitiesHeld : Bool) :
    communityConventionDuties communityCovenantMaintained civicDevelopmentActivitiesHeld = true ↔ communityCovenantMaintained = true ∧ civicDevelopmentActivitiesHeld = true := by
  cases communityCovenantMaintained <;> cases civicDevelopmentActivitiesHeld <;> decide

example : communityConventionDuties true true = true := by decide
example : communityConventionDuties true false = false := by decide

/- 原文
第二十五条　公民为维护社会治安，保护国家、集体财物和人民生命安全，同违法犯罪分子英勇斗争光荣牺牲的，依照国家有关规定，逐级报请省人民政府批准授予革命烈士称号，并根据国家有关规定，对其家属给予抚恤，不够烈士条件的，按照因公牺牲的规定办理。
-/

/- 符合国家规定的烈士称号逐级报请省级政府批准。符合国家规定的烈士称号逐级报请省级政府批准以原文明示的两项条件合取判定。 -/
def martyrApprovalProcedure (submittedThroughAdministrativeLevels provincialGovernmentApproval : Bool) : Bool :=
  submittedThroughAdministrativeLevels && provincialGovernmentApproval

theorem martyrApprovalProcedureCharacterization (submittedThroughAdministrativeLevels provincialGovernmentApproval : Bool) :
    martyrApprovalProcedure submittedThroughAdministrativeLevels provincialGovernmentApproval = true ↔ submittedThroughAdministrativeLevels = true ∧ provincialGovernmentApproval = true := by
  cases submittedThroughAdministrativeLevels <;> cases provincialGovernmentApproval <;> decide

example : martyrApprovalProcedure true true = true := by decide
example : martyrApprovalProcedure true false = false := by decide

/- 原文
第二十七条　同违法犯罪分子作斗争致伤致残但有劳动能力的无业人员，劳动和社会保障、民政等部门应当优先推荐安置其就业。
-/

/- 已符合因斗争致伤致残前提者的优先就业安置以无业且有劳动能力为条件。已符合因斗争致伤致残前提者的优先就业安置以无业且有劳动能力为条件以原文明示的两项条件合取判定。 -/
def employmentPlacementPriority (unemployed ableToWork : Bool) : Bool :=
  unemployed && ableToWork

theorem employmentPlacementPriorityCharacterization (unemployed ableToWork : Bool) :
    employmentPlacementPriority unemployed ableToWork = true ↔ unemployed = true ∧ ableToWork = true := by
  cases unemployed <;> cases ableToWork <;> decide

example : employmentPlacementPriority true true = true := by decide
example : employmentPlacementPriority true false = false := by decide

/- 原文
第三十条　各地区、各部门、各单位对社会治安综合治理工作定期或者不定期进行检查；全市的社会治安综合治理工作每两年检查评比一次。
-/

/- 全市综合治理检查评比周期为两年。全市综合治理检查评比周期为两年按原文规定的数值、条件或责任类型判定。 -/
def cityReviewInterval (elapsedYears : Nat) : Bool :=
  decide (elapsedYears = 2)

theorem cityReviewIntervalRule : cityReviewInterval 2 = true := by
  rfl

example : cityReviewInterval 2 = true := by decide
example : cityReviewInterval 1 = false := by decide

/- 原文
第三十一条　符合下列条件之一的单位或者个人，由社会治安综合治理委员会提出建议，报请人民政府和有关部门批准，给予表彰、奖励：
（一）落实社会治安综合治理领导责任和目标管理责任制成绩显著的；
（二）检举、揭发违法犯罪行为，或者见义勇为，同违法犯罪分子作斗争事迹突出的；
（三）协助公安、司法机关侦破重、特大案件的；
（四）在治安防范、法制教育和社会帮教等各项工作中，做出显著成绩的；
（五）积极排查调处各类矛盾纠纷，避免矛盾激化有突出功绩的；
（六）为社会治安综合治理献计献策，经有关主管部门采纳实施后，取得显著社会效益的；
（七）单位领导人和治安责任人尽职尽责，在社会治安综合治理中做出优异成绩的；
（八）在社会治安综合治理工作中有其他突出贡献的。
-/

/- 符合表彰条件者由综合治理委员会建议并报有权机关批准。符合表彰条件者由综合治理委员会建议并报有权机关批准以原文明示的两项条件合取判定。 -/
def commendationProcedure (committeeRecommendation governmentAndRelevantDepartmentApproval : Bool) : Bool :=
  committeeRecommendation && governmentAndRelevantDepartmentApproval

theorem commendationProcedureCharacterization (committeeRecommendation governmentAndRelevantDepartmentApproval : Bool) :
    commendationProcedure committeeRecommendation governmentAndRelevantDepartmentApproval = true ↔ committeeRecommendation = true ∧ governmentAndRelevantDepartmentApproval = true := by
  cases committeeRecommendation <;> cases governmentAndRelevantDepartmentApproval <;> decide

example : commendationProcedure true true = true := by decide
example : commendationProcedure true false = false := by decide

/- 原文
第三十二条　经社会治安综合治理委员会考核，没有达到社会治安综合治理规定目标或者有下列情形之一的地区或者单位，给予通报批评、黄牌警告、直至实行“一票否决”，同时建议主管部门给予第一责任人、主要责任人和直接责任人适当的纪律处分；构成犯罪的，依法追究刑事责任。
（一）因领导不重视，社会治安综合治理机构不健全，造成本地区或者本机关、团体、企事业单位治安秩序严重混乱的；
（二）对不安定因素或者内部矛盾不及时化解，处置不力，造成严重后果，危害社会治安的；
（三）存在重大治安隐患，经有关部门或者社会治安综合治理委员会提出警告、司法建议、检察建议、整改建议，拒不整改或者整改不力的；
（四）因教育管理不力，本单位职工中违法犯罪情况严重的；
（五）因本地区或者本单位领导工作不负责任，发生重大案件或者恶性事故，造成严重损失或者恶劣影响的；
（六）因防范措施不落实，发生刑事案件或者治安灾害事故，使国家、集体财产遭受损失而不认真查处和改进工作的；
违反前款规定，被实行“一票否决”的，在规定期限内不得评选为文明、先进单位，其第一责任人、主要责任人和直接责任人，不得评选先进、模范，不得晋职、晋级。
-/

/- 受到一票否决的单位在规定期限内失去文明和先进单位评选资格。受到一票否决的单位在规定期限内失去文明和先进单位评选资格以原文明示的两项条件合取判定。 -/
def awardSelectionBar (vetoApplied withinPrescribedPeriod : Bool) : Bool :=
  vetoApplied && withinPrescribedPeriod

theorem awardSelectionBarCharacterization (vetoApplied withinPrescribedPeriod : Bool) :
    awardSelectionBar vetoApplied withinPrescribedPeriod = true ↔ vetoApplied = true ∧ withinPrescribedPeriod = true := by
  cases vetoApplied <;> cases withinPrescribedPeriod <;> decide

example : awardSelectionBar true true = true := by decide
example : awardSelectionBar true false = false := by decide

/- 原文
第三十四条　司法、行政机关及其工作人员对公民、法人或者其他组织的举报不依法及时受理的，或者对公民、法人或者其他组织申请人身、财产合法权益的保护拒绝履行法定职责，造成损害的，负责赔偿，并由其单位或者上级主管部门依法给予主要负责人和直接责任人行政处分；情节严重构成犯罪的，依法追究刑事责任。
-/

/- 有关机关或人员不依法及时受理举报并造成损害时承担赔偿责任。有关机关或人员不依法及时受理举报并造成损害时承担赔偿责任以原文明示的两项条件合取判定。 -/
def reportHandlingCompensation (reportNotTimelyAcceptedAsRequired harmCaused : Bool) : Bool :=
  reportNotTimelyAcceptedAsRequired && harmCaused

theorem reportHandlingCompensationCharacterization (reportNotTimelyAcceptedAsRequired harmCaused : Bool) :
    reportHandlingCompensation reportNotTimelyAcceptedAsRequired harmCaused = true ↔ reportNotTimelyAcceptedAsRequired = true ∧ harmCaused = true := by
  cases reportNotTimelyAcceptedAsRequired <;> cases harmCaused <;> decide

example : reportHandlingCompensation true true = true := by decide
example : reportHandlingCompensation true false = false := by decide

/- 原文
第三十五条　群防群治组织在当地公安派出所的指导下进行工作，严格依法办事，接受社会监督，切实维护公民的合法权益。
群防群治组织成员徇私舞弊、敲诈勒索、侵害公民、法人或者其他组织合法权益的，由有关部门依法查处；情节严重构成犯罪的，依法追究刑事责任。
-/

/- 群防群治组织依法办事并接受社会监督。群防群治组织依法办事并接受社会监督以原文明示的两项条件合取判定。 -/
def communityOrganizationOversight (actsAccordingToLaw acceptsPublicOversight : Bool) : Bool :=
  actsAccordingToLaw && acceptsPublicOversight

theorem communityOrganizationOversightCharacterization (actsAccordingToLaw acceptsPublicOversight : Bool) :
    communityOrganizationOversight actsAccordingToLaw acceptsPublicOversight = true ↔ actsAccordingToLaw = true ∧ acceptsPublicOversight = true := by
  cases actsAccordingToLaw <;> cases acceptsPublicOversight <;> decide

example : communityOrganizationOversight true true = true := by decide
example : communityOrganizationOversight true false = false := by decide

/- 原文
第三十六条　对控告、检举、扭送违法犯罪嫌疑人员的公民进行打击报复的，由其所在单位或者有关部门依法给予行政处分或者治安处罚，情节严重构成犯罪的，依法追究刑事责任。
-/

/- 对符合条文条件而受到打击报复的公民，行政处分由所在单位或有关部门依法办理。对符合条文条件而受到打击报复的公民，行政处分由所在单位或有关部门依法办理以原文明示的两项条件合取判定。 -/
def retaliationDisciplineRoute (retaliatedAgainstProtectedCitizen unitOrRelevantDepartmentActs : Bool) : Bool :=
  retaliatedAgainstProtectedCitizen && unitOrRelevantDepartmentActs

theorem retaliationDisciplineRouteCharacterization (retaliatedAgainstProtectedCitizen unitOrRelevantDepartmentActs : Bool) :
    retaliationDisciplineRoute retaliatedAgainstProtectedCitizen unitOrRelevantDepartmentActs = true ↔ retaliatedAgainstProtectedCitizen = true ∧ unitOrRelevantDepartmentActs = true := by
  cases retaliatedAgainstProtectedCitizen <;> cases unitOrRelevantDepartmentActs <;> decide

example : retaliationDisciplineRoute true true = true := by decide
example : retaliationDisciplineRoute true false = false := by decide

/- 原文
第三十七条　弄虚作假骗取荣誉的，由其所在单位或者主管部门或者当地社会治安综合治理委员会给予通报批评，并由当地县级以上地方社会治安综合治理委员会建议批准机关撤销其荣誉称号。
-/

/- 骗取荣誉后撤销称号的建议由当地县级以上地方综合治理委员会提交批准机关。骗取荣誉后撤销称号的建议由当地县级以上地方综合治理委员会提交批准机关以原文明示的两项条件合取判定。 -/
def fraudulentHonorWithdrawalReferral (localCommitteeAtLeastCountyLevel referredToApprovingAuthority : Bool) : Bool :=
  localCommitteeAtLeastCountyLevel && referredToApprovingAuthority

theorem fraudulentHonorWithdrawalReferralCharacterization (localCommitteeAtLeastCountyLevel referredToApprovingAuthority : Bool) :
    fraudulentHonorWithdrawalReferral localCommitteeAtLeastCountyLevel referredToApprovingAuthority = true ↔ localCommitteeAtLeastCountyLevel = true ∧ referredToApprovingAuthority = true := by
  cases localCommitteeAtLeastCountyLevel <;> cases referredToApprovingAuthority <;> decide

example : fraudulentHonorWithdrawalReferral true true = true := by decide
example : fraudulentHonorWithdrawalReferral true false = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市社会治安综合治理条例»
