import Std

/- 《蚌埠市农药包装废弃物回收处置条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市农药包装废弃物回收处置条例»

/- 原文
第一条　为了规范和加强农药包装废弃物回收处置工作，防止污染环境，保障公众健康，根据《中华人民共和国生态环境法典》《农药管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 制定目的。规范加强回收处置、防止环境污染和保障公众健康属于明示目的。 -/
inductive PackagingPurposeCase where
  | regulateRecovery | preventPollution | protectHealth | expandSales

def PackagingPurposeMatches : PackagingPurposeCase → Bool
  | .regulateRecovery => true
  | .preventPollution => true
  | .protectHealth => true
  | .expandSales => false

theorem PackagingPurposeListedCase : PackagingPurposeMatches .regulateRecovery = true := by decide

example : PackagingPurposeMatches .protectHealth = true := by decide
example : PackagingPurposeMatches .expandSales = false := by decide

/- 原文
第三条　农药包装废弃物回收处置实行农药生产者、经营者、使用者主动履行回收义务与政府支持引导相结合的原则，按照村归集、乡镇贮存、县（区）转运、专业机构处置的模式构建闭环运行体系。
-/

/- 闭环分工。闭环模式包括村归集、乡镇贮存、县区转运和专业机构处置。 -/
inductive PackagingStagesCase where
  | villageCollection | townshipStorage | countyTransport | specialistDisposal | villageDisposal

def PackagingStagesMatches : PackagingStagesCase → Bool
  | .villageCollection => true
  | .townshipStorage => true
  | .countyTransport => true
  | .specialistDisposal => true
  | .villageDisposal => false

theorem PackagingStagesListedCase : PackagingStagesMatches .villageCollection = true := by decide

example : PackagingStagesMatches .specialistDisposal = true := by decide
example : PackagingStagesMatches .villageDisposal = false := by decide

/- 原文
第六条　农业农村、生态环境等部门和乡镇人民政府应当采取组织培训、发放明白纸、公布典型案例等方式开展农药包装废弃物回收处置的宣传。
鼓励农药生产者、经营者和社会组织开展农药包装废弃物回收处置的宣传和培训。
-/

/- 宣传方式。列举培训、发放明白纸、公布典型案例。 -/
inductive PublicityMethodCase where
  | training | informationSheet | typicalCases | buyerRegistration

def PublicityMethodMatches : PublicityMethodCase → Bool
  | .training => true
  | .informationSheet => true
  | .typicalCases => true
  | .buyerRegistration => false

theorem PublicityMethodListedCase : PublicityMethodMatches .training = true := by decide

example : PublicityMethodMatches .typicalCases = true := by decide
example : PublicityMethodMatches .buyerRegistration = false := by decide

/- 原文
第七条　农药生产者、经营者和使用者应当积极履行农药包装废弃物回收义务，及时回收农药包装废弃物。
农药经营者应当通过下列方式履行农药包装废弃物回收义务：
（一）登记购买者姓名、联系电话和购买农药的名称、规格、数量等信息；
（二）告知购买者，使用后将包装废弃物交回或者投放到村级回收点；
（三）设立回收装置，回收其销售农药的包装废弃物。
-/

/- 经营者回收义务。经营者应登记购买信息、告知交回途径和设立回收装置。 -/
inductive SellerRecoveryCase where
  | registerPurchase | informBuyer | installCollectionUnit | issueLicence

def SellerRecoveryMatches : SellerRecoveryCase → Bool
  | .registerPurchase => true
  | .informBuyer => true
  | .installCollectionUnit => true
  | .issueLicence => false

theorem SellerRecoveryListedCase : SellerRecoveryMatches .registerPurchase = true := by decide

example : SellerRecoveryMatches .installCollectionUnit = true := by decide
example : SellerRecoveryMatches .issueLicence = false := by decide

/- 原文
第九条　村级回收点可以依托农药经营门店，以及种植大户、农民专业合作社、家庭农场、农业生产社会化服务组织设置；无法依托的，由村民委员会设置。
-/

/- 村级回收点补充设置。无法依托指定主体时，由村民委员会设置。 -/
inductive VillageFallbackCase where
  | villageCommittee | countyGovernment

def VillageFallbackMatches : VillageFallbackCase → Bool
  | .villageCommittee => true
  | .countyGovernment => false

theorem VillageFallbackListedCase : VillageFallbackMatches .villageCommittee = true := by decide

example : VillageFallbackMatches .villageCommittee = true := by decide
example : VillageFallbackMatches .countyGovernment = false := by decide

/- 原文
第十一条　农药经营者、村级回收点回收的农药包装废弃物应当分类捆扎打包，落实安全防护措施，及时归集至集中贮存点。
乡镇人民政府应当根据季节特点确定集中贮存点的收集时间，连同具体位置、管理人员姓名和联系电话等，告知农药经营者和村级回收点。
集中贮存点应当将资源化利用和无害化处置的农药包装废弃物分类登记、存放。
-/

/- 集中贮存通知。乡镇应告知收集时间、具体位置、管理人员姓名和联系电话等。 -/
inductive TownshipNoticeCase where
  | collectionTime | location | managerName | managerPhone | townshipBudget

def TownshipNoticeMatches : TownshipNoticeCase → Bool
  | .collectionTime => true
  | .location => true
  | .managerName => true
  | .managerPhone => true
  | .townshipBudget => false

theorem TownshipNoticeListedCase : TownshipNoticeMatches .collectionTime = true := by decide

example : TownshipNoticeMatches .managerPhone = true := by decide
example : TownshipNoticeMatches .townshipBudget = false := by decide

/- 原文
第十四条　运输农药包装废弃物不得与生活垃圾等其他物品混装，不得丢弃、遗撒；运输工具应当满足防雨、防渗漏、防遗撒要求。
-/

/- 运输禁止事项。运输时不得混装、丢弃或遗撒。 -/
inductive TransportBanCase where
  | mixWithHouseholdWaste | discard | spill | useRainProtection

def TransportBanMatches : TransportBanCase → Bool
  | .mixWithHouseholdWaste => true
  | .discard => true
  | .spill => true
  | .useRainProtection => false

theorem TransportBanListedCase : TransportBanMatches .mixWithHouseholdWaste = true := by decide

example : TransportBanMatches .spill = true := by decide
example : TransportBanMatches .useRainProtection = false := by decide

/- 原文
第十六条　市、县（区）人民政府应当按照事权划分的原则安排必要的资金用于农药包装废弃物回收处置工作。可以统筹生态环境保护与资源化利用等资金，用于农药包装废弃物回收处置体系建设、运行管理和维护，以及有偿回收。
-/

/- 统筹资金用途。统筹资金可用于建设、运行管理、维护及有偿回收。 -/
inductive PoolingUsesCase where
  | construction | operation | maintenance | paidRecovery | pesticideSales

def PoolingUsesMatches : PoolingUsesCase → Bool
  | .construction => true
  | .operation => true
  | .maintenance => true
  | .paidRecovery => true
  | .pesticideSales => false

theorem PoolingUsesListedCase : PoolingUsesMatches .construction = true := by decide

example : PoolingUsesMatches .paidRecovery = true := by decide
example : PoolingUsesMatches .pesticideSales = false := by decide

/- 原文
第十八条　任何单位和个人都可以对违反农药包装废弃物回收处置规定的行为进行监督举报。
农业农村和生态环境等部门应当公布举报方式，对举报的问题进行调查处理，对举报人的相关信息予以保密；对实名举报并查证属实的给予奖励。
-/

/- 举报奖励。实名举报并查证属实的给予奖励。 -/
inductive ReportRewardCase where
  | namedConfirmed | namedUnconfirmed

def ReportRewardMatches : ReportRewardCase → Bool
  | .namedConfirmed => true
  | .namedUnconfirmed => false

theorem ReportRewardListedCase : ReportRewardMatches .namedConfirmed = true := by decide

example : ReportRewardMatches .namedConfirmed = true := by decide
example : ReportRewardMatches .namedUnconfirmed = false := by decide

/- 原文
第二十一条　市、县（区）人民政府有关部门、乡镇人民政府及其工作人员在农药包装废弃物回收处置工作中滥用职权、玩忽职守、徇私舞弊的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 处分范围。处分直接负责的主管人员和其他直接责任人员。 -/
inductive DisciplineSubjectsCase where
  | directSupervisor | otherDirectlyResponsible | noDirectResponsibility

def DisciplineSubjectsMatches : DisciplineSubjectsCase → Bool
  | .directSupervisor => true
  | .otherDirectlyResponsible => true
  | .noDirectResponsibility => false

theorem DisciplineSubjectsListedCase : DisciplineSubjectsMatches .directSupervisor = true := by decide

example : DisciplineSubjectsMatches .otherDirectlyResponsible = true := by decide
example : DisciplineSubjectsMatches .noDirectResponsibility = false := by decide

/- 原文
第二十三条　蚌埠高新技术产业开发区管理委员会、蚌埠经济开发区管理委员会，本市行政区域内涉农街道办事处、居民委员会，依照本条例做好辖区内农药包装废弃物回收处置工作。
-/

/- 辖区办理主体。两开发区管委会及本市涉农街道办事处和居民委员会依条例办理辖区工作。 -/
inductive SpecialLocalAuthoritiesCase where
  | highTechZone | economicZone | agricultureSubdistrict | agricultureResidentsCommittee | unrelatedSubdistrict

def SpecialLocalAuthoritiesMatches : SpecialLocalAuthoritiesCase → Bool
  | .highTechZone => true
  | .economicZone => true
  | .agricultureSubdistrict => true
  | .agricultureResidentsCommittee => true
  | .unrelatedSubdistrict => false

theorem SpecialLocalAuthoritiesListedCase : SpecialLocalAuthoritiesMatches .highTechZone = true := by decide

example : SpecialLocalAuthoritiesMatches .agricultureResidentsCommittee = true := by decide
example : SpecialLocalAuthoritiesMatches .unrelatedSubdistrict = false := by decide

/- 原文
第二十四条　本条例自2025年5月1日起施行。
-/

/- 施行日。日期使用有效的八位年月日编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def packagingEffective (yyyymmdd : Nat) : Bool :=
  decide (20250501 ≤ yyyymmdd)

theorem packagingEffectiveAtBoundary : packagingEffective 20250501 = true := by decide

example : packagingEffective 20250502 = true := by decide
example : packagingEffective 20250430 = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市农药包装废弃物回收处置条例»
