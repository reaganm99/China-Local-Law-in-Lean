import Std

/- 《宿迁市电子商务产业发展条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市电子商务产业发展条例»

/- 原文
第二十二条　市、县（区）人民政府及其有关部门应当根据产业特色和资源禀赋，引导各类电子商务业态集聚发展，明确电子商务产业核心区和电子商务特色辐射区，推动电子商务产业跨区域合作，实现资源共享、优势互补、共同发展。
-/

/- 政府及有关部门推动电子商务集聚发展。依据产业特色和资源禀赋，分别开展业态集聚引导、核心区和特色辐射区明确、跨区域合作推动 -/
def clusteringMeasuresMet
    (guidedClustering definedCoreArea definedRadiationArea promotedCrossRegionalCooperation : Bool) :
    Bool :=
  guidedClustering && definedCoreArea && definedRadiationArea && promotedCrossRegionalCooperation

theorem crossRegionalCooperationRequired
    (guidedClustering definedCoreArea definedRadiationArea : Bool)
    (met : clusteringMeasuresMet guidedClustering definedCoreArea definedRadiationArea false = true) :
    False := by
  simp [clusteringMeasuresMet] at met

example : clusteringMeasuresMet true true true true = true := by decide
example : clusteringMeasuresMet true true true false = false := by decide
example : clusteringMeasuresMet true true false true = false := by decide

/- 原文
第三十七条　电子商务经营者、快递物流企业应当落实生态环境保护责任，优化物品包装，减少包装物的使用，优先采用可重复使用、易回收利用的包装物，积极回收利用包装物。
-/

/- 电子商务经营者和快递物流企业的包装措施。本条列出优化包装、减少包装物使用、优先采用可重复使用且易回收利用的包装物、积极回收利用等措施 -/
def packagingMeasuresMet
    (optimizedPackaging reducedPackaging prioritizedReusableRecyclable activelyRecycled : Bool) :
    Bool :=
  optimizedPackaging && reducedPackaging && prioritizedReusableRecyclable && activelyRecycled

theorem packagingReductionRequired
    (optimizedPackaging prioritizedReusableRecyclable activelyRecycled : Bool)
    (met : packagingMeasuresMet optimizedPackaging false prioritizedReusableRecyclable activelyRecycled = true) :
    False := by
  simp [packagingMeasuresMet] at met

example : packagingMeasuresMet true true true true = true := by decide
example : packagingMeasuresMet true false true true = false := by decide
example : packagingMeasuresMet true true true false = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市电子商务产业发展条例»
