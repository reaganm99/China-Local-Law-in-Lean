import Std

/- 《郑州市实施《中华人民共和国工会法》办法》
郑州市人民代表大会常务委员会 · 索引公布日 1994-07-06
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市实施《中华人民共和国工会法》办法»

/- 原文
第一条　根据《中华人民共和国工会法》和国家有关法律、法规的规定，结合本市实际情况，制定本办法。
-/

/- 以工会法及有关国家法律法规为依据并结合本市实际制定。以工会法及有关国家法律法规为依据并结合本市实际制定，按条文所列条件判断。 -/
def enactmentBasis (tradeUnionLaw : Bool) (relevantNationalRules : Bool) (localConditions : Bool) : Bool := tradeUnionLaw && relevantNationalRules && localConditions

theorem enactmentBasisApplies : enactmentBasis true true true = true := by decide

example : enactmentBasis true true true = true := enactmentBasisApplies
example : enactmentBasis true false true = false := by decide

/- 原文
第七条　各级工会成立女职工委员会。女职工不足二十五人的基层工会设女职工委员。
-/

/- 女职工不足二十五人的基层工会设女职工委员。女职工不足二十五人的基层工会设女职工委员，按条文所列条件判断。 -/
def memberPosition (grassroots : Bool) (women : Nat) : Bool := grassroots && decide (women < 25)

theorem memberPositionApplies : memberPosition true 24 = true := by decide

example : memberPosition true 24 = true := memberPositionApplies
example : memberPosition true 25 = false := by decide

/- 原文
第八条　市、县（市）、区总工会和产业工会具有社会团体法人资格。基层工会具备《中华人民共和国民法通则》规定的法人条件的，经上一级工会审查同意，依法取得社会团体法人资格。取得社会团体法人资格的工会，其工会主席是工会的法定代表人。
-/

/- 基层工会取得法人资格须具备法定条件并经上级工会审查同意。基层工会取得法人资格须具备法定条件并经上级工会审查同意，按条文所列条件判断。 -/
def grassrootsLegalStatus (grassroots : Bool) (statutoryConditions : Bool) (upperUnionConsents : Bool) : Bool := grassroots && statutoryConditions && upperUnionConsents

theorem grassrootsLegalStatusApplies : grassrootsLegalStatus true true true = true := by decide

example : grassrootsLegalStatus true true true = true := grassrootsLegalStatusApplies
example : grassrootsLegalStatus true true false = false := by decide

/- 原文
第十条　工会主席、副主席由民主选举产生。任职期间不得随意调动其工作，确因工作需要调动时，应事先征得本级工会委员会和上一级工会的同意。
-/

/- 在任主席因工作需要调动须先取得本级委员会与上级工会同意。在任主席因工作需要调动须先取得本级委员会与上级工会同意，按条文所列条件判断。 -/
def transferAllowed (workNecessity : Bool) (committeeConsent : Bool) (upperConsent : Bool) : Bool := workNecessity && committeeConsent && upperConsent

theorem transferAllowedApplies : transferAllowed true true true = true := by decide

example : transferAllowed true true true = true := transferAllowedApplies
example : transferAllowed true true false = false := by decide

/- 原文
第十八条　市、县（市）、区总工会的法律咨询服务机构，为保护职工和工会组织的合法权益提供服务。
-/

/- 地方总工会法律咨询服务机构保护职工或工会组织权益。地方总工会法律咨询服务机构保护职工或工会组织权益，按条文所列条件判断。 -/
def workerRightsConsultation (localFederationService : Bool) (workersRights : Bool) (unionRights : Bool) : Bool := localFederationService && (workersRights || unionRights)

theorem workerRightsConsultationApplies : workerRightsConsultation true false true = true := by decide

example : workerRightsConsultation true false true = true := workerRightsConsultationApplies
example : workerRightsConsultation false true true = false := by decide

/- 原文
第十九条　工会有权检查企业的劳动条件、安全生产和卫生设施情况并提出意见，企业行政方面应当认真处理和答复。
工会发现企业行政方面违章指挥，强令工人冒险作业或在生产过程中发现明显重大事故隐患和职业危害，有权提出解决的建议；当发现危及职工生命安全的情况时，有权向企业行政方面或现场指挥人员建议组织职工撤离危险现场，企业行政方面或现场指挥人员必须及时作出处理决定。
工会有权参加职工伤亡事故和其他严重危害职工安全和健康等问题的调查，向有关部门提出处理意见，并有权要求追究直接负责的行政领导人和有关责任人员的责任。
-/

/- 企业行政方面应当处理答复工会检查后提出的意见。企业行政方面应当处理答复工会检查后提出的意见，按条文所列条件判断。 -/
def companyResponse (unionInspection : Bool) (opinionSubmitted : Bool) : Bool := unionInspection && opinionSubmitted

theorem companyResponseApplies : companyResponse true true = true := by decide

example : companyResponse true true = true := companyResponseApplies
example : companyResponse true false = false := by decide

/- 原文
第二十二条　工会应当教育职工以主人翁态度对待劳动，爱护国家和企业的财产，遵守劳动纪律，完成生产任务；协助企业、事业单位和机关行政方面办好集体福利事业，做好工资、劳动保护和劳动保险工作；会同行政方面组织职工开展业余文化、技术学习、职工培训和文娱、体育活动。
-/

/- 工会会同行政方面组织职工业余文化或文娱体育活动。工会会同行政方面组织职工业余文化或文娱体育活动，按条文所列条件判断。 -/
def jointActivities (jointOrganization : Bool) (cultural : Bool) (recreation : Bool) (sports : Bool) : Bool := jointOrganization && (cultural || recreation || sports)

theorem jointActivitiesApplies : jointActivities true false false true = true := by decide

example : jointActivities true false false true = true := jointActivitiesApplies
example : jointActivities true false false false = false := by decide

/- 原文
第二十六条　工会负责职工劳动模范、先进生产（工作）者的宣传、教育、培养、推荐和管理工作。
市总工会有权授予事迹突出的职工"郑州市五一劳动奖章"，授予成绩优异的企业、事业单位"郑州市五一劳动奖状"。
-/

/- 市总工会可向事迹突出职工颁授郑州市五一劳动奖章。市总工会可向事迹突出职工颁授郑州市五一劳动奖章，按条文所列条件判断。 -/
def medalAuthority (municipalFederation : Bool) (worker : Bool) (distinguished : Bool) : Bool := municipalFederation && worker && distinguished

theorem medalAuthorityApplies : medalAuthority true true true = true := by decide

example : medalAuthority true true true = true := medalAuthorityApplies
example : medalAuthority true true false = false := by decide

/- 原文
第三十三条　基层工会根据所承担任务和职工人数等情况，应有相适应的职能工作部门和专（兼）职工作人员。
-/

/- 基层工会工作机构和人员配置须考虑任务及职工人数。基层工会工作机构和人员配置须考虑任务及职工人数，按条文所列条件判断。 -/
def staffingFactors (grassroots : Bool) (matchesTasks : Bool) (matchesHeadcount : Bool) : Bool := grassroots && matchesTasks && matchesHeadcount

theorem staffingFactorsApplies : staffingFactors true true true = true := by decide

example : staffingFactors true true true = true := staffingFactorsApplies
example : staffingFactors true false true = false := by decide

/- 原文
第三十四条　企业、事业单位工会不脱产的委员应有一定的时间做工会工作，其占用的生产（工作）时间应计算生产（工作）量。不脱产的委员和工会会员，因参加工会组织的会议和活动，占用生产或工作时间，其工资照发，其他待遇不受影响。
-/

/- 不脱产委员或工会会员参加组织活动占用工作时间时工资照发。不脱产委员或工会会员参加组织活动占用工作时间时工资照发，按条文所列条件判断。 -/
def payPreserved (partTimeCommittee : Bool) (unionMember : Bool) (unionActivity : Bool) (workTime : Bool) : Bool := (partTimeCommittee || unionMember) && unionActivity && workTime

theorem payPreservedApplies : payPreserved false true true true = true := by decide

example : payPreserved false true true true = true := payPreservedApplies
example : payPreserved false true false true = false := by decide

/- 原文
第三十五条　企业、事业单位、机关工会委员会的专职工作人员的工资、奖励、补贴由所在单位行政方面支付。劳动保险和其他福利待遇，享受本单位职工同等待遇。
-/

/- 企业事业单位机关的工会委员会专职人员工资奖励补贴由所在单位行政方面支付。企业事业单位机关的工会委员会专职人员工资奖励补贴由所在单位行政方面支付，按条文所列条件判断。 -/
def unitPays (coveredUnit : Bool) (fullTimeCommitteeStaff : Bool) : Bool := coveredUnit && fullTimeCommitteeStaff

theorem unitPaysApplies : unitPays true true = true := by decide

example : unitPays true true = true := unitPaysApplies
example : unitPays true false = false := by decide

/- 原文
第四十三条　有下列行为之一的，工会可以向有关主管部门提出控告，或者向司法机关提起诉讼。有关行政主管部门根据情节轻重，对有关单位负责人和直接责任人，分别给予批评教育、行政处分或行政处罚；构成犯罪的，依法追究刑事责任：
（一）阻挠、限制职工行使参加和组织工会权利的；
（二）擅自组建、撤销工会组织或将工会组织与其他部门、机构合并的；
（三）阻挠、妨碍职工代表大会和工会会员代表大会依法行使职权的；
（四）阻挠、限制或妨碍工会组织依法行使权利的；
（五）工会工作人员履行职责、维护职工合法权益而对其打击报复的；
（六）故意拖欠、漏交、少交、截留工会经费，贪污工会经费的；
（七）侵占、挪用、任意调拨工会的财产、经费和国家拨给工会使用的不动产的；
（八）其他违反本办法的行为。
-/

/- 阻挠或限制职工依法参加和组织工会时工会可控告或起诉。阻挠或限制职工依法参加和组织工会时工会可控告或起诉，按条文所列条件判断。 -/
def complaintOrSuit (obstruction : Bool) (restriction : Bool) : Bool := obstruction || restriction

theorem complaintOrSuitApplies : complaintOrSuit false true = true := by decide

example : complaintOrSuit false true = true := complaintOrSuitApplies
example : complaintOrSuit false false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市实施《中华人民共和国工会法》办法»
