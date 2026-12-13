import Std

/- 《抚顺市客运出租汽车管理条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f6d6283741
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市客运出租汽车管理条例»

/- 原文
第十三条　道路运输证实行年度审验。年度审验不合格或者超过12个月未接受年度审验的客运出租汽车，吊销道路运输证，不得继续营运。
-/

/- 年度审验结果与超期未审验。审验不合格或超过十二个月未接受审验时触发吊销条件 -/
def taxiReviewRevocation (failedReview : Bool) (monthsWithoutReview : Nat) : Bool :=
  failedReview || decide (12 < monthsWithoutReview)

theorem taxiReviewTwelveMonthBoundary :
    taxiReviewRevocation false 12 = false ∧ taxiReviewRevocation false 13 = true := by
  decide

example : taxiReviewRevocation true 1 = true := by decide
example : taxiReviewRevocation false 11 = false := by decide

/- 原文
第二十四条　客运出租汽车驾驶员遇有下列情况之一的，可以拒绝提供服务：
（一）携带易燃、易爆等危险品乘车的；
（二）故意损坏车辆的；
（三）在禁止停车路段或者在禁止调头路段逆向拦车的；
（四）精神病患者和酗酒者乘车无人陪同的；
（五）不支付经过依法收费的设施和路段所应支付费用的；
（六）携带大型宠物的（导盲犬除外）；
（七）实施或者要求客运出租汽车驾驶员实施违法行为的。
-/

/- 第六项大型宠物与导盲犬例外。大型宠物可以触发该项拒载事由，导盲犬适用例外 -/
def largePetRefusalGround (largePet guideDog : Bool) : Bool :=
  largePet && !guideDog

theorem guideDogExemptFromPetGround (largePet : Bool) :
    largePetRefusalGround largePet true = false := by
  cases largePet <;> decide

example : largePetRefusalGround true false = true := by decide
example : largePetRefusalGround true true = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市客运出租汽车管理条例»
