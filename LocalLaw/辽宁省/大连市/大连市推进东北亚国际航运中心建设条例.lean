import Std

/- 《大连市推进东北亚国际航运中心建设条例》
大连市人民代表大会常务委员会 · 索引公布日 2019-12-16，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市推进东北亚国际航运中心建设条例»

/- 原文
第十九条　本市应当整合现有港航关联信息平台，构建大连综合交通公共信息平台，建立本市信息平台之间、东北亚地区之间、“一带一路”沿线国家和地区之间以及世界重要港口城市之间的航运公共信息交流共享机制。
-/

/- 航运公共信息交流共享机制。检验共享机制是否具备条文分别列举的四类交流覆盖范围。 -/
def shippingInformationSharingCoverage
    (cityPlatforms northeastAsia beltAndRoad majorWorldPorts : Bool) : Bool :=
  cityPlatforms && northeastAsia && beltAndRoad && majorWorldPorts

theorem sharingCoverageRequiresMajorWorldPorts (majorWorldPorts : Bool) :
    shippingInformationSharingCoverage true true true majorWorldPorts = true ↔
      majorWorldPorts = true := by
  cases majorWorldPorts <;> decide

example : shippingInformationSharingCoverage true true true true = true := by decide
example : shippingInformationSharingCoverage true true true false = false := by decide
example : shippingInformationSharingCoverage true false true true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市推进东北亚国际航运中心建设条例»


/- 《大连市推进东北亚国际航运中心建设条例》
大连市人民代表大会常务委员会 · 索引公布日 2019-12-16，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市推进东北亚国际航运中心建设条例».Extra24

/- 原文
第二十四条　本市争取国家相关政策，探索和推进建设大连自由贸易港。
-/

/- 争取国家政策与自贸港建设。大连市争取国家有关政策并探索推进建设大连自由贸易港 -/
def dalianFreeTradePortPolicy (municipalAction seeksRelevantNationalPolicy exploresDalianFreeTradePort : Bool) : Bool :=
  municipalAction && seeksRelevantNationalPolicy && exploresDalianFreeTradePort

theorem dalianFreeTradePortPolicyBoundary :
    dalianFreeTradePortPolicy true true true = true ∧ dalianFreeTradePortPolicy true true false = false := by decide

example : dalianFreeTradePortPolicy true true true = true := by decide
example : dalianFreeTradePortPolicy true true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市推进东北亚国际航运中心建设条例».Extra24
