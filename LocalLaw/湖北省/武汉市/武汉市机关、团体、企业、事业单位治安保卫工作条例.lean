import Std

/- 《武汉市机关、团体、企业、事业单位治安保卫工作条例》
武汉市人民代表大会常务委员会 · 索引公布日 2022-06-23，施行日 2022-06-23
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市机关、团体、企业、事业单位治安保卫工作条例»

/- 原文
第一条　为了加强机关、团体、企业、事业单位治安保卫工作，保护国家、集体财产和个人人身、财产安全，维护社会稳定，保障改革开放和社会主义现代化建设的顺利进行，根据国家有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的所保护的利益。列举国家财产、集体财产、个人人身安全和个人财产。 -/
def isProtectedInterest (kind : Nat) : Bool := kind == 1 || kind == 2 || kind == 3 || kind == 4
theorem isProtectedInterestRule : isProtectedInterest 3 = true := by rfl
example : isProtectedInterest 4 = true := by decide
example : isProtectedInterest 5 = false := by decide

/- 原文
第二条　本条例适用于本市行政区域内的机关、团体、国有及集体企业、事业单位（以下简称单位）。
含有国有、集体资产的股份制企业、中外合资、中外合作经营企业的治安保卫工作，国家法律、法规有规定的，按规定执行，没有规定的，参照本条例的规定执行。
-/

/- 参照执行的条件。具有列明资产和企业类型且国家法律法规无规定时参照执行。 -/
def usesReferenceApplication (coveredEnterprise nationalProvision : Bool) : Bool := coveredEnterprise && !nationalProvision
theorem usesReferenceApplicationRule : usesReferenceApplication true true = false := by rfl
example : usesReferenceApplication true false = true := by decide
example : usesReferenceApplication true true = false := by decide

/- 原文
第三条　单位治安保卫工作必须贯彻因地制宜、自主管理、积极预防、保障安全的方针，实行治安保卫责任制。
-/

/- 工作方针与责任制。贯彻条文所述工作方针并实行责任制。 -/
def governanceRequirementsMet (observesPrinciples hasResponsibilitySystem : Bool) : Bool := observesPrinciples && hasResponsibilitySystem
theorem governanceRequirementsMetRule : governanceRequirementsMet true false = false := by rfl
example : governanceRequirementsMet true true = true := by decide
example : governanceRequirementsMet true false = false := by decide

/- 原文
第五条　单位治安保卫工作职责是：
（一）贯彻执行国家有关治安保卫工作的法律、法规；
（二）开展社会主义法制和治安保卫工作的宣传教育，增强所属人员的法制观念和自觉维护本单位治安秩序的意识；
（三）制定并组织落实应由单位承担的各项治安保卫工作制度；
（四）预防和制止违法犯罪行为；
（五）及时向公安机关或有关部门报告本单位发生的刑事案件、治安案件和治安灾害事故，保护现场，积极抢救受伤人员和物资，协助进行调查处置；
（六）调解、处理单位内部治安纠纷，及时向公安机关报告本单位影响社会稳定的因素；
（七）协助公安机关对本单位的暂住人口进行管理；
（八）参与所在地区组织的社会治安综合治理工作。
-/

/- 内部纠纷相关职责。单位负责调解、处理内部纠纷并及时报告影响稳定的因素。 -/
def hasInternalDisputeDuties (handlesInternalDisputes reportsStabilityFactors : Bool) : Bool := handlesInternalDisputes && reportsStabilityFactors
theorem hasInternalDisputeDutiesRule : hasInternalDisputeDuties true false = false := by rfl
example : hasInternalDisputeDuties true true = true := by decide
example : hasInternalDisputeDuties true false = false := by decide

/- 原文
第七条　单位生产、销售、储存、运输和使用易燃、易爆、剧毒、放射性物品、麻醉药品、精神药品、毒性药品、病毒、有害菌种等危险物品，必须严格执行国家有关安全管理、使用的规定，并在公安机关和有关部门指导下制定应急方案。
单位对依法配备的枪支，必须严格按照《中华人民共和国枪支管理法》的规定进行管理。
-/

/- 制定应急方案的程序义务。只模型化属于条文列明活动时，由单位在有关部门指导下制定应急方案。 -/
def administrativePlanningDuty (coveredActivity plansUnderDepartmentGuidance : Bool) : Bool := coveredActivity && plansUnderDepartmentGuidance
theorem administrativePlanningDutyRule : administrativePlanningDuty true false = false := by rfl
example : administrativePlanningDuty true true = true := by decide
example : administrativePlanningDuty true false = false := by decide

/- 原文
第十一条　单位可根据需要，建立保卫工作组织或者选择其他适合本单位的保卫工作形式。
单位也可以雇请保安人员从事治安保卫工作，雇请和管理保安人员，应当按照国家和本市有关规定执行。
-/

/- 组织形式选择。可建立保卫工作组织，也可选择其他适合本单位的形式。 -/
def usesPermittedWorkForm (organization suitableAlternative : Bool) : Bool := organization || suitableAlternative
theorem usesPermittedWorkFormRule : usesPermittedWorkForm false true = true := by rfl
example : usesPermittedWorkForm true false = true := by decide
example : usesPermittedWorkForm false false = false := by decide

/- 原文
第十二条　单位治安保卫工作组织或治安保卫人员，在本单位的领导和公安机关的指导下，具体负责本单位的治安保卫工作。
-/

/- 具体负责人员的领导与指导关系。保卫组织或人员在单位领导和公安机关指导下具体负责。 -/
def administrativeRelationshipsMet (unitLeadership policeGuidance : Bool) : Bool := unitLeadership && policeGuidance
theorem administrativeRelationshipsMetRule : administrativeRelationshipsMet true false = false := by rfl
example : administrativeRelationshipsMet true true = true := by decide
example : administrativeRelationshipsMet true false = false := by decide

/- 原文
第十五条　单位治安保卫工作所需经费，应当列入本单位财务预算或管理费用计划，并予以保证。
-/

/- 经费列支与保证。经费列入财务预算或管理费用计划，并予保证。 -/
def fundingRequirementMet (budget expensePlan guaranteed : Bool) : Bool := (budget || expensePlan) && guaranteed
theorem fundingRequirementMetRule : fundingRequirementMet false true true = true := by rfl
example : fundingRequirementMet true false true = true := by decide
example : fundingRequirementMet true false false = false := by decide

/- 原文
第十六条　公安机关依照国家有关法律、法规对单位的治安保卫工作实施监督和指导，主要职责是：
（一）依法监督单位贯彻执行国家有关治安保卫工作的法律、法规；
（二）检查单位治安保卫工作制度和措施的落实情况，对发现的治安安全隐患提出整改意见并指导单位消除治安安全隐患；
（三）指导、协助单位培训保卫人员；
（四）指导单位制定处置各种突发事件的预案，并组织必要的演练；
（五）适时向单位通报社会治安情况，督促单位有针对性地实施防范措施；
（六）总结和推广单位保卫工作先进经验；
（七）应当由公安机关履行的其他监督、指导职责。
-/

/- 人员培训相关指导职责。公安机关对人员培训负有指导及协助职责。 -/
def trainingOversightFunctions (guidesTraining supportsTraining : Bool) : Bool := guidesTraining && supportsTraining
theorem trainingOversightFunctionsRule : trainingOversightFunctions true false = false := by rfl
example : trainingOversightFunctions true true = true := by decide
example : trainingOversightFunctions true false = false := by decide

/- 原文
第十七条　单位及其治安保卫工作责任人和治安保卫人员工作成绩显著的，由人民政府、公安机关、主管部门或本单位给予表彰奖励。
-/

/- 表彰奖励主体。人民政府、公安机关、主管部门或本单位均为列举主体。 -/
def isRewardingAuthority (body : Nat) : Bool := body == 1 || body == 2 || body == 3 || body == 4
theorem isRewardingAuthorityRule : isRewardingAuthority 4 = true := by rfl
example : isRewardingAuthority 2 = true := by decide
example : isRewardingAuthority 5 = false := by decide

/- 原文
第二十二条　本条例自公布之日起施行。
-/

/- 施行日。按原文与档案所示起算日，用年月日整数比较。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasReachedCommencement (date : Nat) : Bool := 20220623 ≤ date
theorem hasReachedCommencementRule (d : Nat) : hasReachedCommencement d = decide (20220623 ≤ d) := by rfl
example : hasReachedCommencement 20220623 = true := by decide
example : hasReachedCommencement 20220622 = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市机关、团体、企业、事业单位治安保卫工作条例»
