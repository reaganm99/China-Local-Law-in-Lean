import Std

/- 《太原市文明行为促进条例》
太原市人民代表大会常务委员会 · 索引公布日 2017-12-04，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
-/

namespace LocalLaw.«山西省».«太原市».«太原市文明行为促进条例»

/- 原文
第十六条　禁止在城镇道路、建筑物、构筑物、树木、市政及其他设施上涂写、刻画，擅自张贴广告、墙报、标语和海报等宣传品。
-/

/- 指定载体上的宣传品张贴。本模型检查指定载体上的宣传品是否构成擅自张贴 -/
def prohibitedPosting (coveredSurface promotionalMaterial posted authorized : Bool) : Bool :=
  coveredSurface && promotionalMaterial && posted && !authorized

theorem coveredPostingProhibitedWhenUnauthorized (authorized : Bool) :
    prohibitedPosting true true true authorized = !authorized := rfl

example : prohibitedPosting true true true false = true := rfl
example : prohibitedPosting true true true true = false := rfl

/- 原文
第三十一条　国家机关、企业事业单位、村民委员会、居民委员会和其他组织应当对其工作场所、营业场所或者服务区域范围内发生的不文明行为进行劝阻、制止。
-/

/- 组织责任区域内的不文明行为。所列组织应对其工作场所、营业场所或服务区域内发生的不文明行为进行劝阻和制止 -/
def responseCompliance
    (coveredOrganization atWorkplace atBusinessSite inServiceArea uncivilBehavior
      discouraged intervened : Bool) : Bool :=
  !(coveredOrganization && (atWorkplace || atBusinessSite || inServiceArea) && uncivilBehavior) ||
    (discouraged && intervened)

theorem coveredIncidentRequiresDiscouragementAndIntervention
    (atWorkplace atBusinessSite inServiceArea discouraged intervened : Bool)
    (inScope : (atWorkplace || atBusinessSite || inServiceArea) = true) :
    responseCompliance true atWorkplace atBusinessSite inServiceArea true discouraged intervened =
      (discouraged && intervened) := by
  simp [responseCompliance, inScope]

example : responseCompliance true false false true true true true = true := rfl
example : responseCompliance true false true false true true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市文明行为促进条例»
