import Std

/- 《乌鲁木齐经济技术开发区管理条例》
乌鲁木齐市人民代表大会常务委员会 · 索引公布日 2020-11-19，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐经济技术开发区管理条例»

/- 原文
第二条　经国务院批准设立的乌鲁木齐经济技术开发区（以下简称经开区）的建设、开发、管理适用于本条例。
-/

/- 适用范围。国务院批准设立的经开区的建设、开发和管理纳入条例范围。 -/
def coveredActivity (stateCouncilApproved : Bool) (activity : Nat) : Bool :=
  stateCouncilApproved && decide (activity < 3)

theorem approvedEconomicZoneActivitiesCovered  : coveredActivity true 0 = true ∧ coveredActivity true 1 = true ∧ coveredActivity true 2 = true := by
  exact ⟨rfl, rfl, rfl⟩

example : coveredActivity true 2 = true := by decide
example : coveredActivity false 2 = false := by decide

/- 原文
第十二条　经开区管委会支持银行、证券、保险、信托等金融机构在经开区设立总部或分支机构，支持设立律师、公证、会计、信用、认证、检测、审计、评估、信息咨询、代理等中介服务机构，为生产经营和创新创业活动提供服务。
-/

/- 机构设立支持。管委会支持区内金融机构总部、分支机构及列举的中介服务机构设立。 -/
inductive EstablishmentsupportItem where
  | financialHeadquarters
  | financialBranch
  | intermediaryService
  | outOfZoneHeadquarters

def establishmentSupport : EstablishmentsupportItem → Bool
  | .financialHeadquarters => true
  | .financialBranch => true
  | .intermediaryService => true
  | .outOfZoneHeadquarters => false

theorem financialHeadquartersSupported  : establishmentSupport .financialHeadquarters = true := by
  rfl

example : establishmentSupport .intermediaryService = true := by decide
example : establishmentSupport .outOfZoneHeadquarters = false := by decide

/- 原文
第十三条　经开区管委会建立健全外商投资促进体系，支持整合外商交流和经贸合作资源，建设开放战略通道和对外合作平台，建立与国际贸易投资通行规则相衔接的制度体系和监管服务模式。
-/

/- 外商投资促进。管委会建立健全促进体系，支持资源整合、建设开放通道和平台，并衔接国际贸易投资通行规则。 -/
inductive PromotionmeasureItem where
  | cooperationPlatform
  | promotionSystem
  | resourceIntegration
  | strategicChannel
  | alignedFramework
  | unconditionalSubsidy

def promotionMeasure : PromotionmeasureItem → Bool
  | .cooperationPlatform => true
  | .promotionSystem => true
  | .resourceIntegration => true
  | .strategicChannel => true
  | .alignedFramework => true
  | .unconditionalSubsidy => false

theorem cooperationPlatformListed  : promotionMeasure .cooperationPlatform = true := by
  rfl

example : promotionMeasure .alignedFramework = true := by decide
example : promotionMeasure .unconditionalSubsidy = false := by decide

/- 原文
第十五条　经开区管委会结合产业发展方向，依法制定相应的招商引资优惠政策和产业支持政策，加大对高新技术产业、战略性新兴产业等产业的支持力度。
-/

/- 产业政策。管委会结合产业发展方向依法制定招商引资优惠及产业支持政策，并加大对高新技术和战略性新兴产业的支持。 -/
inductive NamedindustryItem where
  | highTechnology
  | strategicEmerging
  | unspecified

def namedIndustry : NamedindustryItem → Bool
  | .highTechnology => true
  | .strategicEmerging => true
  | .unspecified => false

theorem highTechnologyIndustryListed  : namedIndustry .highTechnology = true := by
  rfl

example : namedIndustry .strategicEmerging = true := by decide
example : namedIndustry .unspecified = false := by decide

/- 原文
第十六条　经开区管委会支持市场主体创新能力建设，支持多渠道增加创新投入，支持众创空间、科技企业孵化器和加速器建设和发展，推动产学研协同创新，促进科技成果产业化。
-/

/- 创新支持。管委会支持创新能力建设、多渠道投入、创新载体发展，推动产学研协同并促进成果产业化。 -/
inductive InnovationmeasureItem where
  | incubator
  | capability
  | fundingChannels
  | makerspace
  | accelerator
  | collaboration
  | industrialization
  | guaranteedFunding

def innovationMeasure : InnovationmeasureItem → Bool
  | .incubator => true
  | .capability => true
  | .fundingChannels => true
  | .makerspace => true
  | .accelerator => true
  | .collaboration => true
  | .industrialization => true
  | .guaranteedFunding => false

theorem incubatorDevelopmentListed  : innovationMeasure .incubator = true := by
  rfl

example : innovationMeasure .industrialization = true := by decide
example : innovationMeasure .guaranteedFunding = false := by decide

/- 原文
第十八条　经开区创新选人用人机制，经批准可实行聘任制、绩效考核制等，允许实行兼职兼薪、年薪制、协议工资制等多种分配方式。
-/

/- 选人用人机制。聘任制、绩效考核制经批准可以实行，条文并列举允许采用的多种分配方式。 -/
inductive PersonnelMeasure where
  | appointment | performanceReview | concurrentPay | annualSalary | negotiatedPay

def mayUseMeasure (approved : Bool) : PersonnelMeasure → Bool
  | .appointment | .performanceReview => approved
  | .concurrentPay | .annualSalary | .negotiatedPay => true

theorem appointmentRequiresApproval (approved : Bool) : mayUseMeasure approved .appointment = approved := by
  rfl

example : mayUseMeasure true .performanceReview = true := by decide
example : mayUseMeasure false .appointment = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐经济技术开发区管理条例»
