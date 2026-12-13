import Std

/- 《潍坊市优化营商环境条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2023-12-01，施行日 2023-12-15
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市优化营商环境条例»

/- 原文
第二条　本市优化营商环境工作坚持市场化、法治化、国际化原则，以市场主体需求为导向，以政府职能转变为核心，践行“有求必应、无事不扰”服务理念，持续推进“放管服”改革，最大限度减少政府对市场资源的直接配置，最大限度减少政府对市场活动的直接干预，营造稳定、公平、透明、可预期的营商环境。
-/

/- 优化营商环境工作原则。优化营商环境工作应遵循市场化、法治化、国际化原则。 -/
def businessEnvironmentPrinciplesCheck (businessEnvironmentWork followsThreePrinciples : Bool) : Bool :=
  !businessEnvironmentWork || followsThreePrinciples

theorem businessEnvironmentPrinciplesRequired (done : Bool) : businessEnvironmentPrinciplesCheck true done = done := by
  rfl

example : businessEnvironmentPrinciplesCheck true true = true := by decide
example : businessEnvironmentPrinciplesCheck true false = false := by decide
example : businessEnvironmentPrinciplesCheck false false = true := by decide

/- 原文
第六条　加快促进区域协调联动发展，全面融入胶东经济圈一体化战略和山东半岛城市群高质量发展格局，与周边城市协同推进优化营商环境工作，着力形成要素自由流动的统一开放市场。
-/

/- 优化营商环境的区域协作。优化营商环境的区域联动工作包括同周边城市的协同。 -/
def regionalCoordinationCheck (implementingRegionalCoordination cooperatesWithNeighboringCities : Bool) : Bool :=
  !implementingRegionalCoordination || cooperatesWithNeighboringCities

theorem regionalCoordinationRequired (done : Bool) : regionalCoordinationCheck true done = done := by
  rfl

example : regionalCoordinationCheck true true = true := by decide
example : regionalCoordinationCheck true false = false := by decide
example : regionalCoordinationCheck false false = true := by decide

/- 原文
第十八条　惠企政策制定机关负责组织惠企政策的落实和兑现，合理设置并公开申请条件，简化申报手续，推进一次申报、全程网办、快速兑现。
鼓励市、县（市、区）人民政府及有关部门通过信息共享等方式，对符合条件的市场主体免予申报，直接享受惠企政策。
-/

/- 惠企政策申请条件公开。惠企政策制定机关在落实兑现中，应合理设置并公开申请条件。 -/
def benefitEligibilityPublicationCheck (authorityImplementingBenefit reasonableConditionsPublished : Bool) : Bool :=
  !authorityImplementingBenefit || reasonableConditionsPublished

theorem benefitEligibilityPublicationRequired (done : Bool) : benefitEligibilityPublicationCheck true done = done := by
  rfl

example : benefitEligibilityPublicationCheck true true = true := by decide
example : benefitEligibilityPublicationCheck true false = false := by decide
example : benefitEligibilityPublicationCheck false false = true := by decide

/- 原文
第三十一条　制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等与市场主体生产经营活动密切相关的政策措施，应当充分听取市场主体、行业协会商会的意见建议。除依法需要保密外，应当按照规定向社会公开征求意见。
市、县（市、区）人民政府及有关部门应当通过政府网站、政务服务平台集中公布、及时更新涉及市场主体的法律、法规、规章、行政规范性文件和各类政策措施，并通过多种途径和方式加强宣传解读。
-/

/- 政策措施的公开征求意见。制定与市场主体生产经营密切相关的政策措施，依法无需保密时应按规定向社会公开征求意见。 -/
def policyConsultationCheck (coveredPolicyWithoutLawfulConfidentiality publicConsultationHeld : Bool) : Bool :=
  !coveredPolicyWithoutLawfulConfidentiality || publicConsultationHeld

theorem policyConsultationRequired (done : Bool) : policyConsultationCheck true done = done := by
  rfl

example : policyConsultationCheck true true = true := by decide
example : policyConsultationCheck true false = false := by decide
example : policyConsultationCheck false false = true := by decide

end LocalLaw.«山东省».«潍坊市».«潍坊市优化营商环境条例»
