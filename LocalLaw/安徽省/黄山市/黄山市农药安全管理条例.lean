import Std

/- 《黄山市农药安全管理条例》
黄山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市农药安全管理条例»

/- 原文
第一条　为了加强农药安全管理，保障农产品质量安全，保护生态环境，根据《中华人民共和国生态环境法典》《农药管理条例》和有关法律、行政法规规定，结合本市实际，制定本条例。
-/

/- 立法目的。并列考虑农药安全管理、农产品质量安全和生态环境保护。 -/
def pesticidePurposesCheck (management quality environment : Bool) : Bool := management && quality && environment

theorem pesticidePurposes : pesticidePurposesCheck true true true = true := rfl

example : pesticidePurposesCheck true true true = true := rfl
example : pesticidePurposesCheck true true false = false := rfl

/- 原文
第三条　农药安全管理遵循统一管理、分级负责、绿色引领、依法治药的原则，坚持农药安全使用与保护生态环境、保障农产品质量安全并重。
-/

/- 管理原则。同时核对统一管理、分级负责、绿色引领和依法治药。 -/
def managementPrinciplesCheck (unified tiered green lawful : Bool) : Bool := unified && tiered && green && lawful

theorem managementPrinciples : managementPrinciplesCheck true true true true = true := rfl

example : managementPrinciplesCheck true true true true = true := rfl
example : managementPrinciplesCheck true false true true = false := rfl

/- 原文
第六条　农药批发、零售依法实行经营许可制度，但经营卫生用农药的除外。
申请农药批发经营的，由市人民政府农业行政主管部门审查批准，核发农药经营许可证。
申请农药零售经营的，由经营者所在地县（区）人民政府农业行政主管部门审查批准，核发农药经营许可证。
-/

/- 经营许可机关。非卫生用农药的批发许可由市级农业主管部门负责，零售许可由所在地县区农业主管部门负责。 -/
def licensingJurisdictionCheck (hygiene wholesale city countyOfOperator : Bool) : Bool := !hygiene && ((wholesale && city) || (!wholesale && countyOfOperator))

theorem licensingJurisdiction : licensingJurisdictionCheck false true true false = true := rfl

example : licensingJurisdictionCheck false true true false = true := rfl
example : licensingJurisdictionCheck false true false true = false := rfl

/- 原文
第七条　鼓励农药批发经营者建设区域配送体系，完善农药仓储物流基础设施，建立农药经营网络，发展统一配送、统一价格、统一标识、统一服务的农药网点。
鼓励农药零售经营者从本市符合条件的农药批发经营者处购进农药。
-/

/- 本地采购鼓励。零售商从本市符合条件的批发商采购属于鼓励活动。 -/
def localPurchaseEncouragedCheck (retailer localWholesaler qualified : Bool) : Bool := retailer && localWholesaler && qualified

theorem localPurchaseEncouraged : localPurchaseEncouragedCheck true true true = true := rfl

example : localPurchaseEncouragedCheck true true true = true := rfl
example : localPurchaseEncouragedCheck true true false = false := rfl

/- 原文
第八条　市人民政府农业行政主管部门根据农作物种植结构、病虫草鼠害交替演变规律、主要农产品质量风险监测和农业生产安全需要制定《黄山市农药安全使用指导目录》（以下简称《目录》）。
列入《目录》的农药以高效、低风险和生物农药、环境友好剂型为原则，按照农药有效成分、剂型、毒性加以标注。
国家明令禁止在茶叶、菊花、中草药材、蔬菜、瓜果等作物上使用的农药品种不得纳入《目录》。
-/

/- 目录发布主体与禁入条件。由市农业主管部门制定目录，国家明令禁用于所列作物的品种不得纳入。 -/
def catalogScreenCheck (municipalAgriculturalAuthority nationallyProhibitedForListedCrops : Bool) : Bool := municipalAgriculturalAuthority && !nationallyProhibitedForListedCrops

theorem catalogScreen : catalogScreenCheck true false = true := rfl

example : catalogScreenCheck true false = true := rfl
example : catalogScreenCheck true true = false := rfl

/- 原文
第十条　因防治病虫害和其他特殊紧急需要临时使用《目录》外农药的，市、县（区）人民政府农业行政主管部门应当加强管理和指导，建立健全农药安全、合理使用制度。
-/

/- 临时目录外使用的行政职责。防治病虫害或其他特殊紧急需要导致临时目录外使用时，市和县区农业主管部门承担管理指导职责。 -/
def temporaryUseOversightCheck (temporary outsideCatalog pestControl otherEmergency : Bool) : Bool := temporary && outsideCatalog && (pestControl || otherEmergency)

theorem temporaryUseOversight : temporaryUseOversightCheck true true false true = true := rfl

example : temporaryUseOversightCheck true true false true = true := rfl
example : temporaryUseOversightCheck true true false false = false := rfl

/- 原文
第十三条　鼓励采用生物防治、物理防治、先进施药器械和专业化防治等措施，逐步减少农药使用量。对使用低毒、安全、高效农药或者采用生物、物理等技术防治病虫害的，市、县（区）人民政府给予奖励。具体奖励办法由市人民政府另行制定。
-/

/- 奖励办法制定。奖励具体办法由市人民政府另行制定，给付奖励可由市或县区政府实施。 -/
def rewardResponsibilitiesCheck (municipalRulemaker municipalAwarder countyAwarder : Bool) : Bool := municipalRulemaker && (municipalAwarder || countyAwarder)

theorem rewardResponsibilities : rewardResponsibilitiesCheck true false true = true := rfl

example : rewardResponsibilitiesCheck true false true = true := rfl
example : rewardResponsibilitiesCheck false true false = false := rfl

/- 原文
第十六条　农药经营者不得加工、分装农药，不得在农药中添加任何物质，不得采购、销售包装和标签不符合规定，未附具产品质量检验合格证，未取得有关许可证明文件的农药。
-/

/- 采购销售文件与包装条件。经营者采购或销售时应具备合规包装和标签、质检合格证以及相关许可证明。 -/
def saleDocumentationCheck (packagingAndLabel inspectionCertificate permits : Bool) : Bool := packagingAndLabel && inspectionCertificate && permits

theorem saleDocumentation : saleDocumentationCheck true true true = true := rfl

example : saleDocumentationCheck true true true = true := rfl
example : saleDocumentationCheck true false true = false := rfl

/- 原文
第十七条　农药使用者应当严格按照农药的标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项使用农药，不得扩大使用范围、加大用药剂量或者改变使用方法。
村民会议、农民专业合作社等自治组织，为提升农产品品质，可以自主约定在特定作物上限制使用某些农药品种。
-/

/- 自治组织自主约定。自治组织可以为提升农产品品质约定限制某些农药品种在特定作物上的使用。 -/
def autonomousRestrictionCheck (selfGovernance qualityAim specifiedCrop specifiedVariety : Bool) : Bool := selfGovernance && qualityAim && specifiedCrop && specifiedVariety

theorem autonomousRestriction : autonomousRestrictionCheck true true true true = true := rfl

example : autonomousRestrictionCheck true true true true = true := rfl
example : autonomousRestrictionCheck true true false true = false := rfl

/- 原文
第十八条　农药使用者应当保护环境，保护有益生物和珍稀物种，不得在饮用水水源保护区、河道、溪流、湖泊、水库（塘）内丢弃农药、农药包装物或者清洗施药器械。
严禁在饮用水水源保护区内使用农药，严禁使用农药毒鱼、虾、鸟、兽等。
-/

/- 水域环境保护。所列水域不得丢弃农药、农药包装物或清洗施药器械。 -/
def waterwayProhibitionCheck (listedWater discardedPesticide discardedPackaging washedEquipment : Bool) : Bool := listedWater && (discardedPesticide || discardedPackaging || washedEquipment)

theorem waterwayProhibition : waterwayProhibitionCheck true false true false = true := rfl

example : waterwayProhibitionCheck true false true false = true := rfl
example : waterwayProhibitionCheck false false true false = false := rfl

/- 原文
第二十七条　市、县（区）人民政府农业行政主管部门及其工作人员有下列行为之一的，由本级人民政府责令改正；对负有责任的领导人员和直接责任人员，依法给予处分：
（一）不履行监督管理职责，所辖行政区域的违法农药经营活动造成重大损失或者恶劣社会影响；
（二）对不符合条件的申请人准予许可或者对符合条件的申请人拒不准予许可；
（三）参与农药经营活动；
（四）有其他徇私舞弊、滥用职权、玩忽职守行为。
-/

/- 许可错误纠正。对不符合条件者许可或对符合条件者拒绝时，由本级政府责令改正。 -/
def incorrectLicensingCheck (qualified granted sameLevelGovernment : Bool) : Bool := sameLevelGovernment && (qualified != granted)

theorem incorrectLicensing : incorrectLicensingCheck false true true = true := rfl

example : incorrectLicensingCheck false true true = true := rfl
example : incorrectLicensingCheck true true true = false := rfl

/- 原文
第二十九条　本条例自2019年7月1日起施行。
-/

/- 施行日。原文将施行日期定为2019年7月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def pesticideDateReached (yyyymmdd : Nat) : Bool := decide (20190701 ≤ yyyymmdd)

theorem pesticideCommencementDate : pesticideDateReached 20190701 = true := rfl

example : pesticideDateReached 20190701 = true := rfl
example : pesticideDateReached 20190630 = false := rfl

end LocalLaw.«安徽省».«黄山市».«黄山市农药安全管理条例»
