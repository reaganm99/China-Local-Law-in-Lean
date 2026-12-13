import Std

/- 《重庆市科技创新促进条例》
重庆市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
-/

namespace LocalLaw.«重庆市».«重庆市科技创新促进条例»

/- 原文
第十七条　本市建立以企业为主体，高等学校、科学技术研究开发机构、科技服务机构和科学技术人员共同参与的科技成果转化体系，促进科技成果转化。
对高等学校、科学技术研究开发机构、国有企业开展创新能力评价，应当把科技成果转化绩效作为核心要求。
-/

/- 创新能力评价中成果转化绩效的地位。对高等学校、科研开发机构、国有企业开展创新能力评价时，应将成果转化绩效作为核心要求。 -/
def evaluationRule (innovationEvaluation university researchInstitution
    stateEnterprise conversionIsCore : Prop) : Prop :=
  innovationEvaluation → (university ∨ researchInstitution ∨ stateEnterprise) →
    conversionIsCore

theorem stateEnterpriseEvaluation (uni inst state core : Prop)
    (h : evaluationRule True uni inst state core) (hs : state) : core :=
  h trivial (Or.inr (Or.inr hs))

example : evaluationRule True True False False True := by unfold evaluationRule; decide
example : ¬ evaluationRule True False False True False := by unfold evaluationRule; decide

/- 原文
第二十二条　市科学技术行政部门应当会同有关部门统筹大型科学仪器、设备的购置工作，对利用财政性资金购置的大型科学仪器、设备开展查重和联合评议；建立科技资源网络平台，完善科技资源的开放共享及其管理考核机制。
利用财政性资金购置、建设科技资源的管理单位应当建立其所管理的科技资源的共享使用制度，并向社会公开共享使用制度和使用情况。
-/

/- 财政出资购置大型科学仪器设备的审查。利用财政性资金购置大型科学仪器设备时，应查重并开展联合评议。 -/
def purchaseReview (publicFunding largeScientificEquipment
    checkedDuplication jointReview : Prop) : Prop :=
  publicFunding → largeScientificEquipment → checkedDuplication ∧ jointReview

theorem reviewsForPublicPurchase (duplication joint : Prop)
    (h : purchaseReview True True duplication joint) : duplication ∧ joint :=
  h trivial trivial

example : purchaseReview True True True True := by unfold purchaseReview; decide
example : ¬ purchaseReview True True True False := by unfold purchaseReview; decide

/- 原文
第二十七条　企业研发活动享受下列优惠：
（一）企业研发费用按照国家有关规定在税前列支并加计扣除；
（二）用于研究开发的仪器、设备可以按照国家有关规定加速折旧；
（三）建有研发准备金制度且有实际研发投入的企业，可以根据其上一年度实际研发投入金额按照规定获得一定比例的财政性资金补助；
（四）法律法规规定的其他优惠。
-/

/- 研发投入财政补助。就第三项财政补助而言，企业须建有研发准备金制度且实际投入研发，并依有关规定按上年度研发投入计算补助。 -/
def researchSubsidyConditions (reserveSystem actualResearchInvestment
    applicableRequirementsMet : Prop) : Prop :=
  reserveSystem ∧ actualResearchInvestment ∧ applicableRequirementsMet

theorem missingResearchReserve (reserve investment prescribed : Prop)
    (h : ¬ reserve) : ¬ researchSubsidyConditions reserve investment prescribed :=
  fun qualifies => h qualifies.1

example : researchSubsidyConditions True True True := by unfold researchSubsidyConditions; decide
example : ¬ researchSubsidyConditions True False True := by unfold researchSubsidyConditions; decide

/- 原文
第三十三条　市科学技术行政部门以及其他有关部门应当建立科学技术研究开发机构年度评价与周期评价相结合的综合评价机制，根据科学技术研究开发机构性质、从事科研活动类型，分类建立评价指标和评价方式。
综合评价结果应当作为财政性资金支持、科技计划项目承担、科技人才推荐、科技创新基地建设、绩效工资总量核定的重要依据。
-/

/- 科研开发机构综合评价。综合评价结合年度评价和周期评价，按机构性质和科研活动类型分类建立指标及方式。 -/
def comprehensiveEvaluation (annual periodic classifiedIndicators classifiedMethods : Prop) : Prop :=
  annual ∧ periodic ∧ classifiedIndicators ∧ classifiedMethods

theorem annualEvaluationAlone (indicators methods : Prop) :
    ¬ comprehensiveEvaluation True False indicators methods :=
  fun h => h.2.1

example : comprehensiveEvaluation True True True True := by unfold comprehensiveEvaluation; decide
example : ¬ comprehensiveEvaluation True True False True := by unfold comprehensiveEvaluation; decide

end LocalLaw.«重庆市».«重庆市科技创新促进条例»


/- 《重庆市科技创新促进条例》
重庆市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
-/

namespace LocalLaw.«重庆市».«本级».«重庆市科技创新促进条例».Extra50

/- 原文
第五十条　本市建立军地科技协同创新机制，协调军地共用重大科研基地和基础设施布局建设，支持各类创新资源参与国防科技创新，推动军地科技资源双向开放共享、技术交流和成果双向转化应用。
-/

/- 军地科技协作行政职责。建立协作机制，协调科研基础设施与资源开放，推动交流和成果转化。仅核对行政机制。 -/
def civilMilitaryResearchGovernance (collaborationMechanism coordinatesResearchFacilities supportsResourceParticipation twoWayResourceSharing researchExchangeAndTransfer : Bool) : Bool :=
  collaborationMechanism && coordinatesResearchFacilities && supportsResourceParticipation && twoWayResourceSharing && researchExchangeAndTransfer

theorem civilMilitaryResearchGovernanceIff (collaborationMechanism coordinatesResearchFacilities supportsResourceParticipation twoWayResourceSharing researchExchangeAndTransfer : Bool) :
    civilMilitaryResearchGovernance collaborationMechanism coordinatesResearchFacilities supportsResourceParticipation twoWayResourceSharing researchExchangeAndTransfer = true ↔ collaborationMechanism = true ∧ coordinatesResearchFacilities = true ∧ supportsResourceParticipation = true ∧ twoWayResourceSharing = true ∧ researchExchangeAndTransfer = true := by
  simp [civilMilitaryResearchGovernance, Bool.and_eq_true, and_assoc]

example : civilMilitaryResearchGovernance true true true true true = true := by decide
example : civilMilitaryResearchGovernance false true true true true = false := by decide
example : civilMilitaryResearchGovernance true false true true true = false := by decide
example : civilMilitaryResearchGovernance true true false true true = false := by decide
example : civilMilitaryResearchGovernance true true true false true = false := by decide
example : civilMilitaryResearchGovernance true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市科技创新促进条例».Extra50
