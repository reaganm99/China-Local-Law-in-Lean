import Std

/- 《常州市公共汽车客运条例》
常州市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
-/

namespace LocalLaw.«江苏省».«常州市».«常州市公共汽车客运条例»

/- 原文
第十四条　配套建设的公共汽车客运服务设施应当严格落实建设要求，与主体工程同步设计、同步建设、同步竣工、同步交付使用。涉及配套建设公共汽车客运服务设施的建设项目未按照用地预审与选址意见书、规划条件或者规划许可实施的，主体工程不得交付使用。
建设工程涉及公共汽车客运服务设施的，建设单位在组织竣工验收时，应当通知交通运输主管部门参加。
分期开发、分期交付使用的建设项目，在公共汽车客运服务设施建成前，应当根据需要设置过渡设施。
-/

/- 主体工程交付的规划条件限制。涉及配套客运服务设施的建设项目须依相关用地或规划文件实施，否则主体工程不得交付。 -/
def busFacilityPlanningBarsHandover (requiresSupportingBusFacilities : Bool)
    (compliesWithApplicableSiteSelection compliesWithApplicablePlanningConditions
      compliesWithApplicablePlanningPermit : Bool) : Bool :=
  requiresSupportingBusFacilities &&
    !(compliesWithApplicableSiteSelection && compliesWithApplicablePlanningConditions &&
      compliesWithApplicablePlanningPermit)

theorem unmetPlanningPermitBarsHandover (site conditions : Bool) :
    busFacilityPlanningBarsHandover true site conditions false = true := by
  simp [busFacilityPlanningBarsHandover]

example : busFacilityPlanningBarsHandover true false true true = true := by decide
example : busFacilityPlanningBarsHandover true true true true = false := by decide
example : busFacilityPlanningBarsHandover false false true true = false := by decide

/- 原文
第三十二条　公共汽车客运运营不得有下列行为：
（一）不按照核准的线路、站点、班次和时间运营；
（二）不按照规定放置服务监督卡、线路走向示意图、监督投诉电话号码；
（三）违反法律、法规的其他行为。
公共汽车驾驶员不得有下列行为：
（一）不按照规定进站、出站，争道、抢道；
（二）无故拒载乘客、中途逐客、滞站揽客、到站不停；
（三）与乘客发生冲突影响行驶安全。
-/

/- 公共汽车运营中的线路与监督信息。运营须符合核准的线路、站点、班次和时间，并按规定放置服务监督卡、线路走向示意图和监督投诉电话。 -/
def satisfiesListedBusOperatingRules (route stops trips timetable supervisorCard routeDiagram
    complaintNumber : Bool) : Bool :=
  route && stops && trips && timetable && supervisorCard && routeDiagram && complaintNumber

theorem missingComplaintNumberViolatesOperatingRules :
    satisfiesListedBusOperatingRules true true true true true true false = false := by
  decide

example : satisfiesListedBusOperatingRules true true true true true true true = true := by decide
example : satisfiesListedBusOperatingRules true false true true true true true = false := by decide

end LocalLaw.«江苏省».«常州市».«常州市公共汽车客运条例»
