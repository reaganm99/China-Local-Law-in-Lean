import Std

/- 《山西省城市供水和节约用水管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-09-28，施行日 2024-09-28
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
-/

namespace LocalLaw.«山西省».«本级».«山西省城市供水和节约用水管理条例»

/- 原文
第十四条　自建设施对外供水的单位，由县级以上人民政府城市供水主管部门统一安排供水计划。
-/

/- 自建设施对外供水单位纳入供水计划的条件与主管主体。单位以自建设施对外供水时，由县级以上人民政府城市供水主管部门统一安排供水计划。 -/
def fallsUnderUnifiedWaterSupplyPlan (selfBuiltFacility suppliesOutside
    authorityAtOrAboveCounty isUrbanWaterAuthority : Bool) : Bool :=
  selfBuiltFacility && suppliesOutside && authorityAtOrAboveCounty && isUrbanWaterAuthority

theorem externalSupplyRequired (selfBuilt county waterAuthority : Bool) :
    fallsUnderUnifiedWaterSupplyPlan selfBuilt false county waterAuthority = false := by
  simp [fallsUnderUnifiedWaterSupplyPlan]

example : fallsUnderUnifiedWaterSupplyPlan true true true true = true := by decide
example : fallsUnderUnifiedWaterSupplyPlan true true false true = false := by decide
example : fallsUnderUnifiedWaterSupplyPlan true false true true = false := by decide

/- 原文
第三十九条　县级以上人民政府城市供水主管部门可以委托符合行政处罚法规定条件的单位行使本条例规定的行政处罚权。
-/

/- 城市供水主管部门委托行使条例规定的行政处罚权。委托机关为县级以上人民政府城市供水主管部门，受托单位须符合法定条件，委托权力限于本条例规定的行政处罚权。法定受托条件以参数表示。 -/
def article39PermitsDelegation (atOrAboveCounty isUrbanWaterAuthority
    eligibleEntity penaltyUnderRegulation : Bool) : Bool :=
  atOrAboveCounty && isUrbanWaterAuthority && eligibleEntity && penaltyUnderRegulation

theorem ineligibleEntityCannotReceiveDelegation (county waterAuthority covered : Bool) :
    article39PermitsDelegation county waterAuthority false covered = false := by
  simp [article39PermitsDelegation]

example : article39PermitsDelegation true true true true = true := by decide
example : article39PermitsDelegation true true false true = false := by decide
example : article39PermitsDelegation true true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省城市供水和节约用水管理条例»
