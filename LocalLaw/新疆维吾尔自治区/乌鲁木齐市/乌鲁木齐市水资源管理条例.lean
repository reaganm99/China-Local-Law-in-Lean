import Std

/- 《乌鲁木齐市水资源管理条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f5cdb1360d
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市水资源管理条例»

/- 原文
第十二条　禁止利用渗井、坑塘、沟渠排放、倾倒、输送和贮存含有毒污染物质的废水、含病原体的污水和其他废弃物。
-/

/- 对列明废水污水及废弃物的禁令。禁止利用渗井坑塘沟渠排放倾倒输送贮存受管制废水污水和废弃物 -/
def waterContaminationHandlingProhibited (listedWaste listedWaterworksOrLandFeature discharge dumping conveyance storage : Bool) : Bool :=
  listedWaste && listedWaterworksOrLandFeature && (discharge || dumping || conveyance || storage)

theorem waterContaminationHandlingProhibitedBoundary :
    waterContaminationHandlingProhibited true true true true true true = true ∧ waterContaminationHandlingProhibited true false true true true true = false := by decide

example : waterContaminationHandlingProhibited true true true true true true = true := by decide
example : waterContaminationHandlingProhibited true false true true true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市水资源管理条例»
