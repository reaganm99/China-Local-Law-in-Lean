import Std

/- 《忻州市温泉康养产业发展促进条例》
忻州市人民代表大会常务委员会 · 索引公布日 2026-04-20，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市温泉康养产业发展促进条例»

/- 原文
第三条　本条例所称温泉康养产业，是指依托和利用温泉资源，结合医疗、养生、文化、旅游、体育、农业等相关产业，提供温泉疗养、康复保健、休闲度假等综合性康养服务的产业，以及从事温泉康养产品的生产、销售、流通和提供温泉康养服务的经营性行业。
-/

/- 综合性服务路径。依托利用温泉资源、结合相关产业并提供综合性康养服务 -/
def IntegratedServiceRoute (usesSpringResource combinesRelatedIndustry providesIntegratedService : Bool) : Prop :=
  usesSpringResource = true ∧ combinesRelatedIndustry = true ∧ providesIntegratedService = true

theorem integratedRouteNeedsRelatedIndustry (uses provides : Bool) :
    ¬ IntegratedServiceRoute uses false provides := by
  intro h
  cases h.2.1

example : IntegratedServiceRoute true true true := by
  unfold IntegratedServiceRoute
  decide
example : ¬ (IntegratedServiceRoute false true true) := by
  unfold IntegratedServiceRoute
  decide

/- 原文
第二十五条　鼓励金融机构创新金融产品，优化金融服务，拓宽融资渠道，为温泉康养产业发展提供金融支持。
-/

/- 拓宽融资渠道的鼓励范围。金融机构为温泉康养产业发展拓宽融资渠道，属于条文鼓励范围 -/
def EncouragedFinancingChannel (financialInstitution widensChannels supportsSpringIndustry : Bool) : Prop :=
  financialInstitution = true ∧ widensChannels = true ∧ supportsSpringIndustry = true

theorem widerFinancingNeedsIndustryPurpose (financialInstitution widensChannels : Bool) :
    ¬ EncouragedFinancingChannel financialInstitution widensChannels false := by
  intro h
  cases h.2.2

example : EncouragedFinancingChannel true true true := by
  unfold EncouragedFinancingChannel
  decide
example : ¬ (EncouragedFinancingChannel false true true) := by
  unfold EncouragedFinancingChannel
  decide

end LocalLaw.«山西省».«忻州市».«忻州市温泉康养产业发展促进条例»
