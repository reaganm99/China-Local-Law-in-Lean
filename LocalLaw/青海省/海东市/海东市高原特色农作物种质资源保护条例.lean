import Std

/- 《海东市高原特色农作物种质资源保护条例》
海东市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
-/

namespace LocalLaw.«青海省».«海东市».«海东市高原特色农作物种质资源保护条例»

/- 原文
第五条　市、县（区）人民政府农业农村主管部门负责农作物种质资源的申报、保护和利用工作。
农作物种质资源保护和利用属于公益性事业，市、县（区）人民政府有关部门应当采取措施予以支持。发展和改革部门应当将种质资源工作纳入国民经济和社会发展计划和规划；财政部门应当将农作物种质资源保护经费列入财政预算；科技部门应当设立农作物种质资源保护科学研究项目；自然资源和规划部门在编制国土规划时应当合理安排农作物种质资源用地；生态环境部门做好环境监测和保护的相关工作；交通运输、水务、电力部门负责相应的道路、水利、供电等基础设施建设和保障。
-/

/- 财政预算和发展规划职责。市、县（区）发展改革部门将相关工作纳入国民经济和社会发展计划和规划，财政部门将保护经费列入财政预算 -/
def planningAndBudgetDutiesMet
    (inDevelopmentPlan inDevelopmentPlanning protectionFundingBudgeted : Bool) : Prop :=
  inDevelopmentPlan = true ∧ inDevelopmentPlanning = true ∧ protectionFundingBudgeted = true

theorem planning_required_alongside_budget (inPlan : Bool) :
    ¬ planningAndBudgetDutiesMet inPlan false true := by
  intro h
  cases h.2.1

example : planningAndBudgetDutiesMet true true true := by
  unfold planningAndBudgetDutiesMet
  decide
example : ¬ planningAndBudgetDutiesMet true true false := by
  unfold planningAndBudgetDutiesMet
  decide

/- 原文
第六条　市、县（区）人民政府对在农作物种质资源保护和利用工作中成绩显著的单位和个人，按照有关规定给予表彰和奖励。
-/

/- 政府表彰和奖励。市、县（区）人民政府根据有关规定对在保护和利用工作中成绩显著的单位和个人给予表彰和奖励 -/
inductive AwardRecipient where
  | unit | individual | other
  deriving DecidableEq

def recognitionAndRewardRequired (recipient : AwardRecipient)
    (notableAchievement applicableRulesSatisfied : Bool) : Prop :=
  (recipient = .unit ∨ recipient = .individual) ∧
    notableAchievement = true ∧ applicableRulesSatisfied = true

theorem award_requires_applicable_rules (recipient : AwardRecipient) :
    ¬ recognitionAndRewardRequired recipient true false := by
  intro h
  cases h.2.2

example : recognitionAndRewardRequired .individual true true := by
  unfold recognitionAndRewardRequired
  decide
example : ¬ recognitionAndRewardRequired .unit false true := by
  unfold recognitionAndRewardRequired
  decide

end LocalLaw.«青海省».«海东市».«海东市高原特色农作物种质资源保护条例»


/- 《海东市高原特色农作物种质资源保护条例》
海东市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
-/

namespace LocalLaw.«青海省».«海东市».«海东市高原特色农作物种质资源保护条例».Extra3

/- 原文
第三条　本条例所保护的农作物种质资源，是指本行政区域内具有高原特色的选育农作物新品种的基础材料，包括农作物的栽培种、野生种、濒危稀有种和民间古老地方农作物的繁殖材料，其形态主要有果实、籽粒、苗、根、茎、叶、芽、花以及基因等有生命的物质材料。
用于选育、繁殖和推广农作物种质资源的土壤、园圃、水电设施、道路以及相应的自然生态和原生环境，依照本条例有关规定给予保护。
-/

/- 种质资源及相关场地环境的保护范围。本市具有高原特色的新品种选育基础材料及用于其选育繁殖推广的相关场地环境依条例保护 -/
def plateauCropResourceProtectionScope (withinCity plateauCrop basicMaterialForBreeding associatedSiteOrHabitatForListedUse : Bool) : Bool :=
  withinCity && ((plateauCrop && basicMaterialForBreeding) || associatedSiteOrHabitatForListedUse)

theorem plateauCropResourceProtectionScopeBoundary :
    plateauCropResourceProtectionScope true true true true = true ∧ plateauCropResourceProtectionScope false true true true = false := by decide

example : plateauCropResourceProtectionScope true true true true = true := by decide
example : plateauCropResourceProtectionScope false true true true = false := by decide

/- 原文
第四条　农作物种质资源保护坚持政府主导、多元参与、高效利用、科技支撑和法治保障的原则，坚持农作物种质资源的基础性、长效性、公益性定位，构建多层次收集保护、多元化开发利用和多渠道政策支持的运行体系。
-/

/- 种质资源治理原则。坚持政府主导多元参与高效利用科技支撑法治保障，定位基础长期公益 -/
def cropResourceProtectionGovernance (governmentLed multipleParticipants efficientUse researchSupport legalSafeguards publicInterest : Bool) : Bool :=
  governmentLed && multipleParticipants && efficientUse && researchSupport && legalSafeguards && publicInterest

theorem cropResourceProtectionGovernanceBoundary :
    cropResourceProtectionGovernance true true true true true true = true ∧ cropResourceProtectionGovernance true true true true true false = false := by decide

example : cropResourceProtectionGovernance true true true true true true = true := by decide
example : cropResourceProtectionGovernance true true true true true false = false := by decide

/- 原文
第十条　市、县（区）人民政府农业农村主管部门收集的农作物种质资源及其原始档案，按照规定程序送交国家种质库登记保存。社会各界和个人持有的国家尚未登记保存的种质资源，按照规定程序送交国家种质库登记保存。
-/

/- 向国家种质库登记保存的义务。市县区农业农村主管部门所收集资源及原档案、社会持有尚未国家登记保存的资源，按规定送交国家种质库 -/
def nationalCropBankSubmission (governmentCollectionWithArchives heldByPublic alreadyNationallyRegistered statutorySubmissionToNationalBank : Bool) : Bool :=
  (governmentCollectionWithArchives || (heldByPublic && !alreadyNationallyRegistered)) && statutorySubmissionToNationalBank

theorem nationalCropBankSubmissionBoundary :
    nationalCropBankSubmission true true true true = true ∧ nationalCropBankSubmission true true true false = false := by decide

example : nationalCropBankSubmission true true true true = true := by decide
example : nationalCropBankSubmission true true true false = false := by decide

/- 原文
第十二条　对于种质资源目录中种植历史较长、推广价值较大，具有海东地方特色和优势的小麦、马铃薯等农作物品种和紫皮大蒜、长辣椒、线辣椒等农作物优异种质资源给予重点保护。
-/

/- 目录内种质重点保护条件。种植历史较长、推广价值较大且具有海东地方特色和优势的目录对象给予重点保护 -/
def priorityLocalCropProtection (listedResource longstandingCultivation substantialPromotionValue haidongDistinctiveness : Bool) : Bool :=
  listedResource && longstandingCultivation && substantialPromotionValue && haidongDistinctiveness

theorem priorityLocalCropProtectionBoundary :
    priorityLocalCropProtection true true true true = true ∧ priorityLocalCropProtection true true true false = false := by decide

example : priorityLocalCropProtection true true true true = true := by decide
example : priorityLocalCropProtection true true true false = false := by decide

/- 原文
第十九条　市、县（区）人民政府农业农村主管部门利用区域内富硒等产业发展优势区、湟水河谷地和黄河沿岸特殊的土壤和气候条件，繁育、推广适宜的农作物种子，提升特色农作物品质。
-/

/- 地方农业部门的特色种子推广职责。市县区政府农业农村主管部门利用条示地方条件推广适宜种子 -/
def localAgriculturalDevelopmentResponsibility (municipalCountyOrDistrictAgriculturalAuthority considersLocalAdvantages promotesSuitableSeeds : Bool) : Bool :=
  municipalCountyOrDistrictAgriculturalAuthority && considersLocalAdvantages && promotesSuitableSeeds

theorem localAgriculturalDevelopmentResponsibilityBoundary :
    localAgriculturalDevelopmentResponsibility true true true = true ∧ localAgriculturalDevelopmentResponsibility true true false = false := by decide

example : localAgriculturalDevelopmentResponsibility true true true = true := by decide
example : localAgriculturalDevelopmentResponsibility true true false = false := by decide

end LocalLaw.«青海省».«海东市».«海东市高原特色农作物种质资源保护条例».Extra3
