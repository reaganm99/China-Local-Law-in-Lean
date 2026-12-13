import Std

/- 《开封市海绵城市建设管理条例》
开封市人民代表大会常务委员会 · 索引公布日 2023-07-01，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
-/

namespace LocalLaw.«河南省».«开封市».«开封市海绵城市建设管理条例»

/- 原文
第八条　市、县人民政府城市管理部门应当会同自然资源和规划、住房城乡建设、水利、交通运输、林业、气象等部门和机构编制海绵城市专项规划，报本级人民政府批准后实施。
编制海绵城市专项规划应当遵循各级国土空间总体规划，并符合文物保护、开封古城保护的要求。
-/

/- 市县海绵城市专项规划。专项规划应获本级政府批准方可实施，且编制应遵循国土空间总体规划并符合两项保护要求 -/
def spongePlanMeetsRequirements
    (governmentApproval followsSpatialPlans protectsRelics protectsAncientCity : Bool) :
    Bool :=
  governmentApproval && followsSpatialPlans && protectsRelics && protectsAncientCity

theorem sponge_plan_requires_ancient_city_protection (approved spatial relics : Bool) :
    spongePlanMeetsRequirements approved spatial relics false = false := by
  cases approved <;> cases spatial <;> cases relics <;> decide

example : spongePlanMeetsRequirements true true true true = true := by decide
example : spongePlanMeetsRequirements true true true false = false := by decide

/- 原文
第九条　市、县人民政府自然资源和规划部门编制详细规划，应当与海绵城市专项规划相衔接。雨水年径流总量控制率应当作为详细规划的控制指标。
市、县人民政府相关部门编制道路、绿地、广场、河湖水系、排水防涝等相关专项规划，应当将海绵城市建设有关要求和内容纳入其中并做好衔接。
-/

/- 市县自然资源和规划部门编制详细规划。详细规划与专项规划衔接并以雨水年径流总量控制率为控制指标 -/
def detailedPlanMeetsSpongeRequirements (alignedWithSpecialPlan runoffControlIndicator : Bool) :
    Bool :=
  alignedWithSpecialPlan && runoffControlIndicator

theorem detailed_plan_needs_runoff_indicator (aligned : Bool) :
    detailedPlanMeetsSpongeRequirements aligned false = false := by
  cases aligned <;> decide

example : detailedPlanMeetsSpongeRequirements true true = true := by decide
example : detailedPlanMeetsSpongeRequirements true false = false := by decide

end LocalLaw.«河南省».«开封市».«开封市海绵城市建设管理条例»
