import Std

/- 《大连市商品交易市场管理条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fa1a163ade
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市商品交易市场管理条例»

/- 原文
第二条　本条例所称商品交易市场（以下统称市场），是指由市场开办者提供商位（包括摊位、店铺、柜台、营业房等）、相应设施、物业服务及实施经营管理，有若干经营者进场自主从事现货商品交易的固定场所。
-/

/- 固定现货交易市场的定义。开办者提供商位、相应设施和物业服务并进行经营管理，若干经营者进场自主交易现货且场所固定 -/
def spotGoodsMarket (stalls facilities propertyServices management multipleIndependentSpotTraders fixedSite : Bool) : Bool :=
  stalls && facilities && propertyServices && management && multipleIndependentSpotTraders && fixedSite

theorem spotGoodsMarket_requirements (stalls facilities propertyServices management multipleIndependentSpotTraders fixedSite : Bool)
    (h : fixedSite = false) : spotGoodsMarket stalls facilities propertyServices management multipleIndependentSpotTraders fixedSite = false := by
  simp [spotGoodsMarket, h]

example : spotGoodsMarket true true true true true true = true := by decide
example : spotGoodsMarket true true true true true false = false := by decide

/- 原文
第十三条　市场开办者应当制定市场内商品质量、安全管理、诚信经营、投诉调解、市场巡查、疫情和突发事件应急处理等制度，定期组织检查相关制度的实施情况，并根据检查结果及时采取必要措施。
-/

/- 管理制度、检查及后续措施。市场开办者须建立所列管理制度、定期检查制度实施情况，并按检查结果及时采取必要措施 -/
def marketManagementDuties (requiredSystems periodicChecks timelyNecessaryMeasures : Bool) : Bool :=
  requiredSystems && periodicChecks && timelyNecessaryMeasures

theorem marketManagementDuties_requirements (requiredSystems periodicChecks timelyNecessaryMeasures : Bool)
    (h : timelyNecessaryMeasures = false) : marketManagementDuties requiredSystems periodicChecks timelyNecessaryMeasures = false := by
  simp [marketManagementDuties, h]

example : marketManagementDuties true true true = true := by decide
example : marketManagementDuties true true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市商品交易市场管理条例»


/- 《大连市商品交易市场管理条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fa1a163ade
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市商品交易市场管理条例».Extra32

/- 原文
第三十二条　有关行政管理部门查处市场商品交易违法行为时，可依法询问有关人员，查阅和复制有关经营凭证，检查物品。
对与违法行为有直接关系的物品，依法予以查封、扣押或者扣留。
-/

/- 与违法直接相关物品的行政处置。市场交易违法调查中有权部门依法律可查封扣押扣留直接相关物品 -/
def marketEvidenceSeizureCondition (competentAuthority dealingWithMarketTradingViolation itemDirectlyRelated lawfulAction : Bool) : Bool :=
  competentAuthority && dealingWithMarketTradingViolation && itemDirectlyRelated && lawfulAction

theorem marketEvidenceSeizureConditionBoundary :
    marketEvidenceSeizureCondition true true true true = true ∧ marketEvidenceSeizureCondition true true true false = false := by decide

example : marketEvidenceSeizureCondition true true true true = true := by decide
example : marketEvidenceSeizureCondition true true true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市商品交易市场管理条例».Extra32
