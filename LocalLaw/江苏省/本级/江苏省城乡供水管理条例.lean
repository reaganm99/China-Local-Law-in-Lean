import Std

/- 《江苏省城乡供水管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
-/

namespace LocalLaw.«江苏省».«本级».«江苏省城乡供水管理条例»

/- 原文
第十条　设区的市、县（市）城乡供水主管部门应当根据省城乡供水规划和城市总体规划、县人民政府所在地镇的总体规划以及水资源综合规划，会同有关部门组织编制城乡供水专项规划，经上一级城乡供水主管部门组织技术论证，报本级人民政府批准后组织实施。
-/

/- 城乡供水专项规划组织实施的前置程序。设区的市、县（市）城乡供水主管部门依相关规划会同有关部门编制专项规划，经上一级主管部门组织技术论证并报本级政府批准后组织实施。 -/
def readyToImplementSpecialWaterPlan
    (jointlyPreparedUnderApplicablePlans higherAuthorityTechnicalReview localGovernmentApproved : Bool) : Bool :=
  jointlyPreparedUnderApplicablePlans && higherAuthorityTechnicalReview && localGovernmentApproved

theorem localApprovalRequiredForPlanImplementation (prepared reviewed : Bool) :
    readyToImplementSpecialWaterPlan prepared reviewed false = false := by
  cases prepared <;> cases reviewed <;> rfl

example : readyToImplementSpecialWaterPlan true true true = true := rfl
example : readyToImplementSpecialWaterPlan true false true = false := rfl

/- 原文
第四十六条　实行居民阶梯式水价和非居民用水超定额（超计划）累进加价制度。
实行阶梯式水价和超定额（超计划）累进加价的地区，可以在合理核定各级水量基数的情况下，适当扩大各级水量间的差价，促进节约用水。
-/

/- 扩大各级水量间的差价。实行阶梯式水价和超定额（超计划）累进加价且合理核定各级水量基数的地区，可以适当扩大差价。 -/
def mayModeratelyWidenWaterPriceGaps
    (tieredPricing progressiveSurcharge reasonableTierVolumes : Bool) : Bool :=
  tieredPricing && progressiveSurcharge && reasonableTierVolumes

theorem reasonableTierVolumesRequiredForWideningPriceGaps (tiered progressive : Bool) :
    mayModeratelyWidenWaterPriceGaps tiered progressive false = false := by
  cases tiered <;> cases progressive <;> rfl

example : mayModeratelyWidenWaterPriceGaps true true true = true := rfl
example : mayModeratelyWidenWaterPriceGaps true false true = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省城乡供水管理条例»
