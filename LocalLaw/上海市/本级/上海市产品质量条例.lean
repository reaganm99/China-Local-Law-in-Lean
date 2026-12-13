import Std

/- 《上海市产品质量条例》
上海市人民代表大会常务委员会 · 索引公布日 2012-04-19
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
-/

namespace LocalLaw.«上海市».«本级».«上海市产品质量条例»

/- 原文
第二条　在本市行政区域内从事产品生产、销售及相关活动和对产品质量实施监督，应当遵守本条例。
本条例所称产品是指经过加工、制作，用于销售的产品。
建设工程不适用本条例规定；但是，建设工程使用的建筑材料、建筑构配件和设备，属于前款规定的产品范围的，适用本条例规定。
-/

/- 第二条，适用范围。以本市活动为前提，区分建设工程本身与用于销售的加工制作产品。 -/
def productRulesApply (inCity processedForSale isProject isProjectSupply : Bool) : Bool :=
  inCity && processedForSale && (!isProject || isProjectSupply)

theorem constructionMaterialCovered (inCity processedForSale : Bool) :
    productRulesApply inCity processedForSale true true = (inCity && processedForSale) := by
  cases inCity <;> cases processedForSale <;> rfl

example : productRulesApply true true true true = true := by decide
example : productRulesApply true true true false = false := by decide
example : productRulesApply true false true true = false := by decide

/- 原文
第十六条　销售者对其售出产品的质量实行先行负责。
售出的产品有下列情形之一的，销售者应当负责修理、更换、退货；给消费者造成损失的，应当赔偿损失： 
（一）不具备产品应当具备的使用性能而事先未作说明的；
（二）不符合在产品或者其包装上注明采用的产品标准的；
（三）不符合以产品说明、实物样品等方式表明的质量状况的。
属于生产者的责任或者属于向销售者提供产品的其他销售者的责任的，销售者有权向生产者、提供产品的其他销售者追偿。
-/

/- 第十六条，第二款。三项质量不合格情形择一触发销售者的修理、更换、退货责任，给消费者造成损失时另负赔偿责任。 -/
def sellerRemedyTriggered
    (lacksPerformance disclosed failsMarkedStandard failsRepresentedQuality : Bool) : Bool :=
  (lacksPerformance && !disclosed) || failsMarkedStandard || failsRepresentedQuality

def sellerCompensationTriggered (remedyTriggered causedConsumerLoss : Bool) : Bool :=
  remedyTriggered && causedConsumerLoss

theorem disclosedDefectAloneDoesNotTrigger :
    sellerRemedyTriggered true true false false = false := by decide

example : sellerRemedyTriggered true false false false = true := by decide
example : sellerRemedyTriggered false true true false = true := by decide
example : sellerCompensationTriggered true true = true := by decide
example : sellerCompensationTriggered true false = false := by decide

end LocalLaw.«上海市».«本级».«上海市产品质量条例»


/- 《上海市产品质量条例》
上海市人民代表大会常务委员会 · 索引公布日 2012-04-19
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
-/

namespace LocalLaw.«上海市».«本级».«上海市产品质量条例».Extra13

/- 原文
第十三条　易碎、易燃、易爆、有毒、有腐蚀性、有放射性等危险物品以及储运中不能倒置和其他有特殊要求的产品，其包装质量必须符合相应要求，依照国家有关规定作出警示标志或者中文警示说明，标明储运注意事项。
-/

/- 包装行政义务。有特殊储运要求的产品须合规包装并标明相应警示及注意事项。 -/
def specialProductWarning13 (coveredProduct compliantPackaging warningMark chineseExplanation storageTransportPrecautions : Bool) : Bool := coveredProduct && compliantPackaging && (warningMark || chineseExplanation) && storageTransportPrecautions
theorem specialProductWarning13Positive : specialProductWarning13 true true false true true = true := rfl
example : specialProductWarning13 true true false true true = true := rfl
example : specialProductWarning13 true true false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市产品质量条例».Extra13
