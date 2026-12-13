import Std

/- 《咸阳市大气污染防治条例》
咸阳市人民代表大会常务委员会 · 索引公布日 2019-12-24，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
-/

namespace LocalLaw.«陕西省».«咸阳市».«咸阳市大气污染防治条例»

/- 原文
第二十八条　下列产生含挥发性有机物废气的生产和服务活动，应当优先使用低挥发性有机物含量的原材料和低排放环保工艺，在确保安全条件下，按照规定在密闭空间或者设备中进行，安装、使用满足防爆、防静电要求的治理效率高的污染防治设施；无法密闭或者不适宜密闭的，应当采取有效措施减少废气排放：
（一）石油、化工、橡胶、煤炭加工与转化等含挥发性有机物原料的生产；
（二）燃油、溶剂的储存、运输和销售；
（三）涂料、油墨、胶粘剂、农药等以挥发性有机物为原料的生产；
（四）涂装、印刷、粘合、工业清洗、汽车维修等含挥发性有机物的产品使用；
（五）其他产生挥发性有机物的生产和服务活动。
-/

/- 产生含挥发性有机物废气的生产和服务活动。适用活动应优先使用低挥发性有机物含量原料和低排放环保工艺。无法密闭或不宜密闭时，应有效减排。 -/
def vocControlsSatisfied
    (canAndShouldSeal lowVocPriority lowEmissionPriority enclosedControls effectiveReduction : Bool) :
    Bool :=
  lowVocPriority && lowEmissionPriority &&
    (if canAndShouldSeal then enclosedControls else effectiveReduction)

theorem unsealableActivityRequiresEffectiveReduction (rawMaterials process controls : Bool) :
    vocControlsSatisfied false rawMaterials process controls false = false := by
  cases rawMaterials <;> cases process <;> rfl

example : vocControlsSatisfied false true true false true = true := rfl
example : vocControlsSatisfied true true true false true = false := rfl

end LocalLaw.«陕西省».«咸阳市».«咸阳市大气污染防治条例»
