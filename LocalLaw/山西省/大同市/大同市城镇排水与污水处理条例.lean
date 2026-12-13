import Std

/- 《大同市城镇排水与污水处理条例》
大同市人民代表大会常务委员会 · 索引公布日 2024-11-27，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
-/

namespace LocalLaw.«山西省».«大同市».«大同市城镇排水与污水处理条例»

/- 原文
第十一条　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向排水设施排放污水的，应当取得污水排入排水管网许可证。
居民排放生活污水不需要申请领取污水排入排水管网许可证。
集中管理的建筑或者单位内有多个排水户的，可以由产权单位或者其委托的物业服务人统一申请领取污水排入排水管网许可证，并由领证单位对排水户的排水行为负责。
因施工作业需要向排水设施排入污水的，由建设单位申请领取污水排入排水管网许可证。
-/

/- 多个排水户统一申领。集中管理且有多个排水户时，产权单位或受其委托的物业服务人可以统一申领 -/
def mayApplyJointly (centralized : Bool) (dischargers : Nat)
    (owner delegatedPropertyService : Bool) : Bool :=
  centralized && decide (1 < dischargers) && (owner || delegatedPropertyService)

theorem delegatedPropertyMayApply : mayApplyJointly true 2 false true = true := by decide

example : mayApplyJointly true 1 true false = false := by decide
example : mayApplyJointly true 2 false false = false := by decide

/- 原文
第二十七条　排水设施维护单位按照下列规定确定：
（一）公共排水设施由市、县（区）人民政府依法确定的维护单位负责；
（二）自用排水设施由产权单位（人）或者受委托单位、使用人负责；
（三）难以确定维护单位的排水设施，由所在县（区）人民政府确定的维护单位负责。
-/

/- 维护单位难以确定的排水设施。难以确定维护单位时，由设施所在县（区）人民政府确定维护单位 -/
def mayDesignateUnderFallback (maintainerUnclear sameCountyOrDistrict : Bool) : Bool :=
  maintainerUnclear && sameCountyOrDistrict

theorem locationCountyMayDesignate : mayDesignateUnderFallback true true = true := by decide

example : mayDesignateUnderFallback true false = false := by decide
example : mayDesignateUnderFallback false true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市城镇排水与污水处理条例»
