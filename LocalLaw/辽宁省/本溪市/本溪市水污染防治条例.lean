import Std

/- 《本溪市水污染防治条例》
本溪市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128023f6143d8
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市水污染防治条例»

/- 原文
第二十四条　市、县（区）人民政府应当在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，任何单位和个人不得损毁、涂改或者擅自移动。
-/

/- 保护区边界标识设置。边界须同时设立明确界标和明显警示标志。 -/
def boundaryMarked (landmark warning : Bool) : Prop :=
  landmark = true ∧ warning = true
theorem boundarySignRequired (warning : Bool) :
    boundaryMarked true warning ↔ warning = true := by
  simp [boundaryMarked]
example : boundaryMarked true true := by simp [boundaryMarked]
example : ¬ boundaryMarked true false := by simp [boundaryMarked]

/- 原文
第二十五条　在饮用水水源一级保护区内，禁止下列活动：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）网箱养殖、游泳、旅游、垂钓及其他可能污染饮用水水体的活动；
（三）使用化肥和化学农药；
（四）装载有毒有害危险品的车辆驶入；
（五）使用燃煤、燃油船舶；
在饮用水水源一级保护区内，已经建成的与供水设施和保护水源无关的建设项目，由市、县（区）人民政府责令限期搬迁或者征收后予以关闭。
-/

/- 一级保护区建设项目。在一级保护区禁止新建、改建或扩建与供水设施和保护水源均无关的建设项目。 -/
def prohibitedConstruction (firstZone newBuild reconstruction expansion supplyRelated protectionRelated : Bool) : Prop :=
  firstZone = true ∧ (newBuild = true ∨ reconstruction = true ∨ expansion = true) ∧
    supplyRelated = false ∧ protectionRelated = false
theorem unrelatedExpansionProhibited (supplyRelated protectionRelated : Bool) :
    prohibitedConstruction true false false true supplyRelated protectionRelated ↔
      supplyRelated = false ∧ protectionRelated = false := by
  simp [prohibitedConstruction]
example : prohibitedConstruction true false false true false false := by simp [prohibitedConstruction]
example : ¬ prohibitedConstruction true false false true false true := by simp [prohibitedConstruction]

end LocalLaw.«辽宁省».«本溪市».«本溪市水污染防治条例»
