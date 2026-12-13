import Std

/- 《天津国家自主创新示范区条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2021-11-29
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
-/

namespace LocalLaw.«天津市».«天津国家自主创新示范区条例»

/- 原文
第九条　市人民政府及其职能部门应当支持示范区自主发展，除依法应当由市人民政府管理或者需要全市统筹的重大事项以外，可以将市级管理权限授权或者委托管委会行使。具体事项由市人民政府规定。
除法律、行政法规规定实行垂直领导的以外，市级行政管理部门不向示范区派出机构。
-/

/- 第一款市级管理权限的授权或者委托。在市人民政府规定的具体事项中，依法由市人民政府管理的事项及需要全市统筹的重大事项不适用此授权或委托规则 -/
def mayDelegateCityPower (listed cityMustManage majorCitywideCoordination : Bool) : Bool :=
  listed && !(cityMustManage || majorCitywideCoordination)

theorem delegationBlockedByEitherException (listed cityMustManage majorCitywideCoordination : Bool)
    (h : (cityMustManage || majorCitywideCoordination) = true) :
    mayDelegateCityPower listed cityMustManage majorCitywideCoordination = false := by
  unfold mayDelegateCityPower
  rw [h]
  cases listed <;> decide

example : mayDelegateCityPower true false false = true := by decide
example : mayDelegateCityPower true false true = false := by decide
example : mayDelegateCityPower false false false = false := by decide

end LocalLaw.«天津市».«天津国家自主创新示范区条例»


/- 《天津国家自主创新示范区条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2021-11-29
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
-/

namespace LocalLaw.«天津市».«本级».«天津国家自主创新示范区条例».Extra12

/- 原文
第十二条　在示范区重点发展新一代信息技术、高端装备制造、新能源与新能源汽车、新材料、生物医药等战略性新兴产业，加快发展现代服务业，推动信息技术应用创新、人工智能、大数据、区块链、科技金融、海洋经济等细分产业发展。
-/

/- 示范区产业发展方向。示范区重点促进条列战略新兴产业及现代服务业 -/
def innovationZoneIndustryPromotion (withinInnovationZone listedStrategicEmergingIndustry modernServiceIndustry : Bool) : Bool :=
  withinInnovationZone && (listedStrategicEmergingIndustry || modernServiceIndustry)

theorem innovationZoneIndustryPromotionBoundary :
    innovationZoneIndustryPromotion true true true = true ∧ innovationZoneIndustryPromotion false true true = false := by decide

example : innovationZoneIndustryPromotion true true true = true := by decide
example : innovationZoneIndustryPromotion false true true = false := by decide

/- 原文
第十七条　在示范区营造稳定、公平、透明和可预期的营商环境，为企业投资经营提供优质高效的服务、配套完备的设施、共享便捷的资源，平等保护市场主体的合法权益。
-/

/- 营商环境和权益保护。示范区为经营主体提供优质服务配套和资源并平等保护合法权益 -/
def innovationZoneEqualBusinessProtection (withinInnovationZone businessEntity investmentServicesAvailable equalProtection : Bool) : Bool :=
  withinInnovationZone && businessEntity && investmentServicesAvailable && equalProtection

theorem innovationZoneEqualBusinessProtectionBoundary :
    innovationZoneEqualBusinessProtection true true true true = true ∧ innovationZoneEqualBusinessProtection true true true false = false := by decide

example : innovationZoneEqualBusinessProtection true true true true = true := by decide
example : innovationZoneEqualBusinessProtection true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津国家自主创新示范区条例».Extra12
