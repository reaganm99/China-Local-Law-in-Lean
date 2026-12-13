import Std

/- 《潍坊市禁用限用剧毒高毒农药条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2020-01-15，施行日 2020-01-15
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市禁用限用剧毒高毒农药条例»

/- 原文
第一条　为了加强剧毒、高毒农药管理，保障农产品质量安全，保护生态环境，维护公众健康，根据《中华人民共和国农产品质量安全法》《中华人民共和国环境保护法》《农药管理条例》《危险化学品安全管理条例》等法律法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的的覆盖检查。评估条例第一条列举的目的时，同时核对农药管理、农产品质量安全、生态环境及公众健康。 -/
def pesticidePurposeCheck (assessingPurposeCoverage coversListedPurposes : Bool) : Bool :=
  !assessingPurposeCoverage || coversListedPurposes

theorem pesticidePurposeRequired (done : Bool) : pesticidePurposeCheck true done = done := by
  rfl

example : pesticidePurposeCheck true true = true := by decide
example : pesticidePurposeCheck true false = false := by decide
example : pesticidePurposeCheck false false = true := by decide

/- 原文
第二条　在本市行政区域内储备、经营、使用剧毒、高毒农药的，应当遵守本条例。
-/

/- 属地适用范围。在本市行政区域内储备、经营或使用条例所指农药的，应遵守条例。 -/
def localPesticideScopeCheck (coveredActivityInCity compliesWithOrdinance : Bool) : Bool :=
  !coveredActivityInCity || compliesWithOrdinance

theorem localPesticideScopeRequired (done : Bool) : localPesticideScopeCheck true done = done := by
  rfl

example : localPesticideScopeCheck true true = true := by decide
example : localPesticideScopeCheck true false = false := by decide
example : localPesticideScopeCheck false false = true := by decide

/- 原文
第三条　本条例所称剧毒、高毒农药，是指农药登记毒性为剧毒、高毒的农药单剂及其复配制剂。
剧毒、高毒农药品种，按照国家公布的禁用、限用农药名录执行。
-/

/- 品种名录。认定条例所称剧毒、高毒农药的品种时，按照国家公布的禁用、限用农药名录执行。 -/
def nationalCatalogueCheck (determiningCoveredVarieties usesNationalCatalogue : Bool) : Bool :=
  !determiningCoveredVarieties || usesNationalCatalogue

theorem nationalCatalogueRequired (done : Bool) : nationalCatalogueCheck true done = done := by
  rfl

example : nationalCatalogueCheck true true = true := by decide
example : nationalCatalogueCheck true false = false := by decide
example : nationalCatalogueCheck false false = true := by decide

/- 原文
第六条　本市行政区域内对国家限制使用的剧毒、高毒农药实行统一采购、统一储备、定点经营、实名购买制度。
-/

/- 实名购买制度。在本市购买国家限制使用的条例所指农药，适用实名购买制度。 -/
def purchaseIdentityCheck (restrictedPurchaseInCity identityRecorded : Bool) : Bool :=
  !restrictedPurchaseInCity || identityRecorded

theorem purchaseIdentityRequired (done : Bool) : purchaseIdentityCheck true done = done := by
  rfl

example : purchaseIdentityCheck true true = true := by decide
example : purchaseIdentityCheck true false = false := by decide
example : purchaseIdentityCheck false false = true := by decide

/- 原文
第七条　市、县（市、区）人民政府应当加快淘汰剧毒、高毒农药，通过推广生物防治、物理防治、先进施药器械等措施，逐步减少农药使用量。对自愿减少农药使用量的农药使用者，应当给予鼓励和扶持。
-/

/- 政府鼓励扶持。对自愿减少农药使用量的使用者，市、县级政府应给予鼓励和扶持。 -/
def reductionSupportCheck (voluntaryUseReduction encouragementAndSupport : Bool) : Bool :=
  !voluntaryUseReduction || encouragementAndSupport

theorem reductionSupportRequired (done : Bool) : reductionSupportCheck true done = done := by
  rfl

example : reductionSupportCheck true true = true := by decide
example : reductionSupportCheck true false = false := by decide
example : reductionSupportCheck false false = true := by decide

/- 原文
第十一条　储备单位和定点经营单位应当具备《农药管理条例》规定的条件，储备、经营属于危险化学品的剧毒、高毒农药的，应当同时具备《危险化学品安全管理条例》规定的条件。
-/

/- 储备和定点经营主体资格。储备单位与定点经营单位应具备《农药管理条例》规定的条件。 -/
def operatorQualificationsCheck (reserveOrDesignatedOperator meetsPesticideRegulationConditions : Bool) : Bool :=
  !reserveOrDesignatedOperator || meetsPesticideRegulationConditions

theorem operatorQualificationsRequired (done : Bool) : operatorQualificationsCheck true done = done := by
  rfl

example : operatorQualificationsCheck true true = true := by decide
example : operatorQualificationsCheck true false = false := by decide
example : operatorQualificationsCheck false false = true := by decide

/- 原文
第十三条　除定点经营单位外，任何单位和个人不得经营剧毒、高毒农药。
禁止伪造、变造、转让、出租、出借农药经营许可证等许可证明文件。
禁止流动经营剧毒、高毒农药。
-/

/- 许可文件管理。农药经营许可证明文件不得有伪造、变造、转让、出租或出借情形。 -/
def permitIntegrityCheck (pesticidePermitDocument freeOfListedMisconduct : Bool) : Bool :=
  !pesticidePermitDocument || freeOfListedMisconduct

theorem permitIntegrityRequired (done : Bool) : permitIntegrityCheck true done = done := by
  rfl

example : permitIntegrityCheck true true = true := by decide
example : permitIntegrityCheck true false = false := by decide
example : permitIntegrityCheck false false = true := by decide

/- 原文
第十七条　定点经营单位不得向下列人员出售剧毒、高毒农药：
（一）未成年的；
（二）不能出示居民身份证和本单位出具的合法用途说明的；
（三）用药超出适用范围的。
-/

/- 年龄审核。定点经营单位遇未成年购买者不得出售条例所指农药。 -/
def minorSaleRestrictionCheck (minorAtDesignatedSeller saleWithheld : Bool) : Bool :=
  !minorAtDesignatedSeller || saleWithheld

theorem minorSaleRestrictionRequired (done : Bool) : minorSaleRestrictionCheck true done = done := by
  rfl

example : minorSaleRestrictionCheck true true = true := by decide
example : minorSaleRestrictionCheck true false = false := by decide
example : minorSaleRestrictionCheck false false = true := by decide

/- 原文
第十八条　除下列情形外，禁止使用剧毒、高毒农药：
（一）市、县（市、区）人民政府为应对突发性、大规模病、虫、草、鼠害的；
（二）国家规定可以用于粮食仓储熏蒸、检验检疫熏蒸消毒、卫生杀鼠、烟草和林木花草病虫害防治的；
（三）国家规定可以用于土壤熏蒸的；
（四）法律法规允许使用的其他情形。
-/

/- 禁止使用及法定例外。条文禁止使用条例所指农药，使用情形必须有条文明定的例外依据。 -/
def statutoryExceptionCheck (coveredUse hasStatutoryException : Bool) : Bool :=
  !coveredUse || hasStatutoryException

theorem statutoryExceptionRequired (done : Bool) : statutoryExceptionCheck true done = done := by
  rfl

example : statutoryExceptionCheck true true = true := by decide
example : statutoryExceptionCheck true false = false := by decide
example : statutoryExceptionCheck false false = true := by decide

/- 原文
第二十条　使用剧毒、高毒农药，应当遵守防毒规程，正确配药、施药，及时设置明显的警示标识，防止剧毒、高毒农药污染环境和发生中毒事故。
使用剧毒、高毒农药，应当严格执行使用安全间隔期的规定，按照标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项使用，不得扩大使用范围、加大用药剂量或者改变使用方法。
-/

/- 警示标识。使用条例所指农药应及时设置明显警示标识。 -/
def pesticideWarningSignCheck (coveredUse visibleWarningPostedPromptly : Bool) : Bool :=
  !coveredUse || visibleWarningPostedPromptly

theorem pesticideWarningSignRequired (done : Bool) : pesticideWarningSignCheck true done = done := by
  rfl

example : pesticideWarningSignCheck true true = true := by decide
example : pesticideWarningSignCheck true false = false := by decide
example : pesticideWarningSignCheck false false = true := by decide

/- 原文
第二十五条　行政执法人员依法实施监督检查，可以采取下列措施，有关单位和个人应当予以配合，不得拒绝和阻挠：
（一）进入经营、使用场所实施现场检查；
（二）对经营、使用的农药实施抽查检测；
（三）向有关人员调查了解有关情况；
（四）查阅、复制合同、票据、账簿以及其他有关资料；
（五）查封、扣押违法经营、使用的剧毒、高毒农药，以及用于违法生产、经营、使用剧毒、高毒农药的工具、设备、原材料等;
（六）查封违法经营、使用剧毒、高毒农药的场所。
-/

/- 监督检查配合。行政执法人员依法实施监督检查的，有关单位和个人应配合且不得拒绝阻挠。 -/
def inspectionCooperationCheck (subjectToLawfulInspection cooperatesWithoutObstruction : Bool) : Bool :=
  !subjectToLawfulInspection || cooperatesWithoutObstruction

theorem inspectionCooperationRequired (done : Bool) : inspectionCooperationCheck true done = done := by
  rfl

example : inspectionCooperationCheck true true = true := by decide
example : inspectionCooperationCheck true false = false := by decide
example : inspectionCooperationCheck false false = true := by decide

/- 原文
第二十七条　使用剧毒、高毒农药造成农产品污染的，由县（市、区）农业农村主管部门或者市场监管部门会同同级生态环境等部门以及当地镇人民政府（街道办事处）依照下列规定处理：
（一）对采收上市前的作物及其产品，责令限期进行无害化处理或者予以监督销毁；
（二）对已经采收上市的农产品，责令停止销售、召回并进行无害化处理或者予以监督销毁。
-/

/- 污染处置的部门协同。因使用条例所指农药造成农产品污染时，主管部门应会同同级有关部门及属地镇街处理。 -/
def contaminationCoordinationCheck (coveredContamination jointAgencyResponse : Bool) : Bool :=
  !coveredContamination || jointAgencyResponse

theorem contaminationCoordinationRequired (done : Bool) : contaminationCoordinationCheck true done = done := by
  rfl

example : contaminationCoordinationCheck true true = true := by decide
example : contaminationCoordinationCheck true false = false := by decide
example : contaminationCoordinationCheck false false = true := by decide

/- 原文
第二十八条　农产品生产企业和农民专业合作经济组织在其产品上市前，应当自行或者委托农产品质量安全检测机构进行剧毒、高毒农药残留检测，检测不合格的，不得销售。
-/

/- 检测不合格产品的销售限制。农产品生产企业和农民专业合作经济组织的农产品残留检测不合格，不得销售。 -/
def failedResidueTestCheck (coveredProductFailedTesting saleWithheld : Bool) : Bool :=
  !coveredProductFailedTesting || saleWithheld

theorem failedResidueTestRequired (done : Bool) : failedResidueTestCheck true done = done := by
  rfl

example : failedResidueTestCheck true true = true := by decide
example : failedResidueTestCheck true false = false := by decide
example : failedResidueTestCheck false false = true := by decide

/- 原文
第二十九条　农产品、农药、食品类等有关行业协会应当按照章程建立健全行业规范和奖惩机制，加强行业自律，提供剧毒、高毒农药安全信息、技术等服务，引导和督促剧毒、高毒农药经营、使用者依法经营、规范使用，推动行业诚信建设。
-/

/- 行业规范和奖惩机制。有关行业协会应按照章程建立健全行业规范和奖惩机制。 -/
def associationStandardsCheck (coveredIndustryAssociation standardsAndIncentivesUnderCharter : Bool) : Bool :=
  !coveredIndustryAssociation || standardsAndIncentivesUnderCharter

theorem associationStandardsRequired (done : Bool) : associationStandardsCheck true done = done := by
  rfl

example : associationStandardsCheck true true = true := by decide
example : associationStandardsCheck true false = false := by decide
example : associationStandardsCheck false false = true := by decide

/- 原文
第三十条　新闻媒体应当开展剧毒、高毒农药有关法律、法规以及相关安全标准和知识的公益宣传，并对违法行为进行舆论监督。
-/

/- 媒体公益宣传。新闻媒体应就相关法律法规、安全标准和知识开展公益宣传。 -/
def pesticidePublicityCheck (newsMedia providesRelatedPublicity : Bool) : Bool :=
  !newsMedia || providesRelatedPublicity

theorem pesticidePublicityRequired (done : Bool) : pesticidePublicityCheck true done = done := by
  rfl

example : pesticidePublicityCheck true true = true := by decide
example : pesticidePublicityCheck true false = false := by decide
example : pesticidePublicityCheck false false = true := by decide

/- 原文
第四十二条　本条例自2016年12月1日起实施。
-/

/- 施行日。用有效公历日期的年月日编码比较施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def pesticideOrdinanceStarts (dateCode : Nat) : Bool :=
  decide (20161201 ≤ dateCode)

theorem pesticideOrdinanceBoundary : pesticideOrdinanceStarts 20161201 = true ∧ pesticideOrdinanceStarts 20161130 = false := by
  decide

example : pesticideOrdinanceStarts 20161201 = true := by decide
example : pesticideOrdinanceStarts 20161130 = false := by decide

end LocalLaw.«山东省».«潍坊市».«潍坊市禁用限用剧毒高毒农药条例»
