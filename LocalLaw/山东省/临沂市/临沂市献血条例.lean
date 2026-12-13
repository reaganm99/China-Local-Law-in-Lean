import Std

/- 《临沂市献血条例》
临沂市人民代表大会常务委员会 · 索引公布日 2019-02-12，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市献血条例»

/- 原文
第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，推动献血事业健康发展，根据《中华人民共和国献血法》《山东省实施〈中华人民共和国献血法〉办法》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的权益及事业发展。目的同时包括保障献血者和用血者身体健康及推动献血事业发展。 -/
def donationPurposeComponent (donorHealth recipientHealth development : Bool) : Bool :=
  donorHealth && recipientHealth && development

theorem donationPurposeComponentExamples : donationPurposeComponent true true true = true ∧
    donationPurposeComponent true true false = false := by decide

example : donationPurposeComponent true true true = true := by decide
example : donationPurposeComponent true true false = false := by decide

/- 原文
第二条　本市行政区域内的献血、采血、供血、用血及其相关活动，适用本条例。
-/

/- 属地适用范围。本市行政区域内的相关活动在条例适用范围内。 -/
def withinDonationScope (insideCity relatedActivity : Bool) : Bool :=
  insideCity && relatedActivity

theorem withinDonationScopeExamples : withinDonationScope true true = true ∧
    withinDonationScope false true = false := by decide

example : withinDonationScope true true = true := by decide
example : withinDonationScope false true = false := by decide

/- 原文
第四条　献血工作坚持政府主导、多方协同、社会参与、公民自愿的原则。
-/

/- 献血工作基本原则。政府主导、多方协同、社会参与和公民自愿并行。 -/
def donationPrinciplesPresent (government coordination participation voluntary : Bool) : Bool :=
  government && coordination && participation && voluntary

theorem donationPrinciplesPresentExamples : donationPrinciplesPresent true true true true = true ∧
    donationPrinciplesPresent true true true false = false := by decide

example : donationPrinciplesPresent true true true true = true := by decide
example : donationPrinciplesPresent true true true false = false := by decide

/- 原文
第七条　血站是采集、提供临床用血的机构，是不以营利为目的的公益性组织，负责血液的采集、储存、分离、检验和供应等工作，保障采血、供血安全。
-/

/- 血站组织性质。血站属于公益性非营利组织。 -/
def bloodStationStatus (publicBenefit forProfit : Bool) : Bool :=
  publicBenefit && !forProfit

theorem bloodStationStatusExamples : bloodStationStatus true false = true ∧
    bloodStationStatus true true = false := by decide

example : bloodStationStatus true false = true := by decide
example : bloodStationStatus true true = false := by decide

/- 原文
第十二条　血站应当设立开放日，向社会公众宣传血液采集、储存、分离、检验和供应等基本知识。
-/

/- 向公众宣传的开放日。血站设立开放日并向公众宣传基本知识。 -/
def openDayDutyMet (openDay publicEducation : Bool) : Bool :=
  openDay && publicEducation

theorem openDayDutyMetExamples : openDayDutyMet true true = true ∧
    openDayDutyMet true false = false := by decide

example : openDayDutyMet true true = true := by decide
example : openDayDutyMet true false = false := by decide

/- 原文
第十五条　车站、机场、广场、公园、商业区、医疗场所和旅游景区等公共场所，公交车、出租车等公共交通工具，其经营管理单位，应当通过设置或者管理的广告牌、宣传栏、公共视听载体等设施，开展献血公益性宣传。
-/

/- 公益宣传的义务主体。所列公共场所和公共交通工具的经营管理单位承担公益宣传义务。 -/
def operatorPublicityDuty (operator listedPlace listedTransit : Bool) : Bool :=
  operator && (listedPlace || listedTransit)

theorem operatorPublicityDutyExamples : operatorPublicityDuty true false true = true ∧
    operatorPublicityDuty false true true = false := by decide

example : operatorPublicityDuty true false true = true := by decide
example : operatorPublicityDuty false true true = false := by decide

/- 原文
第十六条　市、县（区）人民政府无偿献血委员会根据医疗临床用血情况，制定年度献血计划。县（区）人民政府、有关部门单位应当按照年度献血计划动员和组织适龄公民参加献血。
-/

/- 依据年度计划动员组织。县区政府及有关部门单位按年度献血计划动员和组织适龄公民。 -/
def annualPlanMobilizationApplies (coveredAuthority inAnnualPlan eligibleAge : Bool) : Bool :=
  coveredAuthority && inAnnualPlan && eligibleAge

theorem annualPlanMobilizationAppliesExamples : annualPlanMobilizationApplies true true true = true ∧
    annualPlanMobilizationApplies true true false = false := by decide

example : annualPlanMobilizationApplies true true true = true := by decide
example : annualPlanMobilizationApplies true true false = false := by decide

/- 原文
第十八条　血站应当根据实际需要，设置固定献血屋（点），配备流动献血车，方便公民献血。 
-/

/- 献血服务设施配置。血站根据实际需要设置固定点并配备流动车。 -/
def serviceFacilitiesSet (fixedSite mobileVehicle : Bool) : Bool :=
  fixedSite && mobileVehicle

theorem serviceFacilitiesSetExamples : serviceFacilitiesSet true true = true ∧
    serviceFacilitiesSet true false = false := by decide

example : serviceFacilitiesSet true true = true := by decide
example : serviceFacilitiesSet true false = false := by decide

/- 原文
第二十一条　无偿献血的血液应当用于临床，不得买卖。
-/

/- 无偿献血不得买卖。以买卖为目的的无偿献血血液处置受到禁止。 -/
def bloodSaleProhibited (unpaidDonation commercialTransaction : Bool) : Bool :=
  unpaidDonation && commercialTransaction

theorem bloodSaleProhibitedExamples : bloodSaleProhibited true true = true ∧
    bloodSaleProhibited true false = false := by decide

example : bloodSaleProhibited true true = true := by decide
example : bloodSaleProhibited true false = false := by decide

/- 原文
第二十三条　医疗机构应当执行输血相关法律规定以及诊疗规范，严禁违规自采自供血液。
-/

/- 机构遵守规范的行政义务。医疗机构应执行输血法律规定及诊疗规范。 -/
def institutionalCompliance (followsLaw followsStandards : Bool) : Bool :=
  followsLaw && followsStandards

theorem institutionalComplianceExamples : institutionalCompliance true true = true ∧
    institutionalCompliance true false = false := by decide

example : institutionalCompliance true true = true := by decide
example : institutionalCompliance true false = false := by decide

/- 原文
第二十七条　对下列单位和个人，由市、县（区）人民政府和红十字会按照有关规定和献血工作需要给予表彰和奖励：
（一）献血累计二千毫升以上的个人；
（二）成功捐献造血干细胞的个人；
（三）献血宣传、教育、动员以及执法工作成绩显著的单位和个人；
（四）医疗临床用血新技术研究和推广成绩显著的单位和个人；
（五）其他对献血事业做出突出贡献的单位和个人。
-/

/- 宣传教育动员执法表彰事由。列举工作成绩显著，构成本条的一项表彰事由。 -/
def outreachAwardGround (listedWork outstanding : Bool) : Bool :=
  listedWork && outstanding

theorem outreachAwardGroundExamples : outreachAwardGround true true = true ∧
    outreachAwardGround true false = false := by decide

example : outreachAwardGround true true = true := by decide
example : outreachAwardGround true false = false := by decide

/- 原文
第二十九条　血站应当建立采供血信息公开制度，定期向社会公布下列信息：
（一）采血量、供血量和血液库存量；
（二）医疗临床用血费用报销情况；
（三）固定献血屋（点）和流动献血车的服务时间、地址和联系方式；
（四）投诉举报受理方式及其程序。
-/

/- 定期公开服务及投诉信息。定期公开固定和流动服务设施的联系资料，以及投诉举报渠道和程序。 -/
def disclosureComponentsMet (periodic serviceDetails complaintProcedure : Bool) : Bool :=
  periodic && serviceDetails && complaintProcedure

theorem disclosureComponentsMetExamples : disclosureComponentsMet true true true = true ∧
    disclosureComponentsMet true true false = false := by decide

example : disclosureComponentsMet true true true = true := by decide
example : disclosureComponentsMet true true false = false := by decide

/- 原文
第三十一条　血站应当建立血液管理信息化系统，加强信息化建设，实现血站与医疗机构之间的互联互通，优化采血、供血、用血和费用报销管理流程。
血液管理信息化系统应当向献血者开放，献血者可以通过系统查询自己的献血信息和录入本人及其配偶、父母、子女、兄弟姐妹、配偶父母、子女配偶的相关信息，录入的信息作为医疗临床用血费用报销的依据。
血站应当建立献血者资料库和稀有血型公民资料库。
-/

/- 系统供献血者查询本人信息。向献血者开放并允许其查询本人献血信息。 -/
def donorRecordAccess (donorAccess selfQuery : Bool) : Bool :=
  donorAccess && selfQuery

theorem donorRecordAccessExamples : donorRecordAccess true true = true ∧
    donorRecordAccess true false = false := by decide

example : donorRecordAccess true true = true := by decide
example : donorRecordAccess true false = false := by decide

/- 原文
第三十三条　献血者享有优先用血的权利。除医疗急救用血外，医疗机构应当优先保障献血者医疗临床用血。
-/

/- 优先权中的急救例外。献血者的临床用血优先权以非医疗急救为适用条件。 -/
def donorPriorityApplies (donor clinical emergency : Bool) : Bool :=
  donor && clinical && !emergency

theorem donorPriorityAppliesExamples : donorPriorityApplies true true false = true ∧
    donorPriorityApplies true true true = false := by decide

example : donorPriorityApplies true true false = true := by decide
example : donorPriorityApplies true true true = false := by decide

/- 原文
第三十五条　献血者（造血干细胞捐献者）及其配偶、父母、子女、兄弟姐妹、配偶父母、子女配偶医疗临床用血后，符合本条例第三十四条规定的，可以按照下列规定办理免费用血手续：
（一）献血者（造血干细胞捐献者）及其相关亲属医疗临床用血的，凭献血者（造血干细胞捐献者）和用血者的居民身份证或者其他有效身份证明、医疗机构出具的用血收费票据以及用血明细，在就诊的医疗机构办理报销手续，由血站负责与医疗机构进行费用结算；
（二）献血者（造血干细胞捐献者）及其相关亲属医疗临床用血，未在就诊的医疗机构办理报销手续或者医疗机构不具备办理报销手续条件的，可以携带前项规定的凭证到血站报销；
（三）献血者（造血干细胞捐献者）及其相关亲属在非本市医疗机构医疗临床用血，用血地血站与本市血站未建立联网结算，不具备办理报销手续条件的，可以携带第一项规定的凭证到本市血站报销；
（四）医疗临床用血费用报销，实行个人信用承诺制，献血者（造血干细胞捐献者）及其相关亲属应当对其提供的材料和信息的真实性负责。
-/

/- 本地报销的血站受理路径。符合第三十四条且备齐凭证，未在就诊机构报销或者该机构不具备办理条件时，可到血站报销。 -/
def localBloodStationRoute (eligible documents reimbursed capable : Bool) : Bool :=
  eligible && documents && (!reimbursed || !capable)

theorem localBloodStationRouteExamples : localBloodStationRoute true true false true = true ∧
    localBloodStationRoute true true true true = false := by decide

example : localBloodStationRoute true true false true = true := by decide
example : localBloodStationRoute true true true true = false := by decide

/- 原文
第三十六条　在本市获得国家无偿献血奉献奖、无偿捐献造血干细胞奖和无偿献血志愿服务终身荣誉奖以及符合申报上述奖项条件的个人，可以免费游览政府投资主办的公园、旅游景区、风景区等，到公立医疗机构就诊免交门诊诊查费，免费乘坐城市公共交通工具。
卫生主管部门应当会同财政、交通运输、旅游、红十字会等部门和单位，自本条例施行之日起三个月内，对前款规定的激励措施制定具体办法。
-/

/- 园区及公共交通激励资格。在本市获列举奖项或符合其申报条件的个人享受条文所列激励。 -/
def awardBenefitsEligibility (localAward meetsApplicationCriteria : Bool) : Bool :=
  localAward || meetsApplicationCriteria

theorem awardBenefitsEligibilityExamples : awardBenefitsEligibility false true = true ∧
    awardBenefitsEligibility false false = false := by decide

example : awardBenefitsEligibility false true = true := by decide
example : awardBenefitsEligibility false false = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市献血条例»


/- 《临沂市献血条例》
临沂市人民代表大会常务委员会 · 索引公布日 2019-02-12，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市献血条例».Extra20

/- 原文
第二十条　血站采集血液应当严格遵守有关操作规程和制度，采血应当由医务人员进行，并使用符合国家标准的一次性采血器材，用后必须销毁，确保献血者的身体健康。
血站对采集的血液应当进行检测；未经检测或者检测不合格的血液，不得向医疗机构提供。
-/

/- 血站合规义务及供应禁止。采血由医务人员依规进行并按一次性器材合规要求管理；提供给医疗机构的血液必须已检测且合格。模型核对职责和合规结果。 -/
def hospitalBloodSupplyEligible (tested passed : Bool) : Bool := tested && passed
def collectionGovernanceCompliant (followedProcedure conductedByMedicalStaff compliantSingleUseSupplies
    usedSuppliesDestroyed donorHealthProtected : Bool) : Bool :=
  followedProcedure && conductedByMedicalStaff && compliantSingleUseSupplies &&
    usedSuppliesDestroyed && donorHealthProtected
theorem hospitalBloodSupplyEligibilityIff (tested passed : Bool) :
    hospitalBloodSupplyEligible tested passed = true ↔ tested = true ∧ passed = true := by
  simp [hospitalBloodSupplyEligible, Bool.and_eq_true]
example : hospitalBloodSupplyEligible true true = true := by decide
example : hospitalBloodSupplyEligible false true = false := by decide
example : hospitalBloodSupplyEligible true false = false := by decide
example : collectionGovernanceCompliant true true true false true = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市献血条例».Extra20
