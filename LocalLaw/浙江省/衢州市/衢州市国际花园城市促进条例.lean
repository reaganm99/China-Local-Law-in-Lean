import Std

/- 《衢州市国际花园城市促进条例》
衢州市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2023-12-15
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市国际花园城市促进条例»

/- 原文
第八条　编制城市设计应当发掘城市历史人文特色，梳理城市与自然的关系，体现城市品牌相应要素，明确城市总体空间景观结构，对城市天际线、城市色彩、城市水系、建筑风格、街道界面、公共艺术、景观照明等提出控制和引导要求。
-/

/- 城市设计编制的内容。发掘历史人文特色、梳理城市与自然关系、体现品牌要素、明确总体空间景观结构并提出控制引导要求 -/
def includesDesignElements (history nature brand spatialStructure landscapeGuidance : Bool) : Bool :=
  history && nature && brand && spatialStructure && landscapeGuidance

theorem missingSpatialStructureFails (history nature brand landscapeGuidance : Bool) :
    includesDesignElements history nature brand false landscapeGuidance = false := by
  simp [includesDesignElements]

example : includesDesignElements true true true true true = true := by decide
example : includesDesignElements true true true true false = false := by decide

/- 原文
第十八条　市、县（市、区）人民政府应当加强生态环境综合治理、系统治理、源头治理，完善生态环境基础设施，协同推进大气、水、土壤、固体废物、噪声、放射性污染防治。
县（市、区）出境水质应当保持《地表水环境质量标准》Ⅱ类水质以上标准。
空气环境质量应当达到或者高于国家二级标准，消除重污染天气，减少中轻度污染天数比例。
-/

/- 县（市、区）出境水质标准。按地表水类别编号越小类别越优，出境水质须至少达到Ⅱ类 -/
inductive WaterClass where
  | I | II | III | IV | V | belowV

def meetsOutboundWaterStandard : WaterClass → Bool
  | .I | .II => true
  | _ => false

theorem classOneMeetsOutboundWaterStandard : meetsOutboundWaterStandard .I = true := rfl

example : meetsOutboundWaterStandard .II = true := by decide
example : meetsOutboundWaterStandard .III = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市国际花园城市促进条例»
