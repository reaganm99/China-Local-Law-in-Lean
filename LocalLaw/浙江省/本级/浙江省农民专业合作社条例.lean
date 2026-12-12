import Std

/- 《浙江省农民专业合作社条例》
浙江省人民代表大会常务委员会 · 索引公布日 2009-11-27
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
-/

namespace LocalLaw.«浙江省».«本级».«浙江省农民专业合作社条例»

/- 原文
第十三条　每个社员应当认购股金。社员之间可以自愿联合认购股金。
从事生产的社员认购股金应当占股金总额的一半以上。
单个社员或者社员联合认购的股金最多不得超过股金总额的百分之二十。
社员认购股金可以货币出资，也可以实物、技术、土地承包经营权等作价出资。
-/

/- 第二、三款认购比例。从事生产的社员认购额至少为股金总额一半，任一单个社员或联合认购额至多为股金总额的百分之二十。金额以相同单位计。 -/
def subscriptionLimits (total producerSubscribed individualOrJoint : Nat) : Prop :=
  total > 0 ∧ total ≤ 2 * producerSubscribed ∧ 5 * individualOrJoint ≤ total

theorem subscriptionLimitsIncludeEquality (unit : Nat) (positive : 0 < unit) :
    subscriptionLimits (10 * unit) (5 * unit) (2 * unit) := by
  unfold subscriptionLimits
  omega

example : subscriptionLimits 100 60 17 := by unfold subscriptionLimits; decide
example : ¬ subscriptionLimits 100 49 20 := by unfold subscriptionLimits; decide
example : ¬ subscriptionLimits 100 60 21 := by unfold subscriptionLimits; decide

/- 原文
第十九条　合作社销售社员生产和初加工农产品，视同农户自产自销。
合作社销售非社员农产品不超过合作社社员自产农产品总额部分，视同农户自产自销。
-/

/- 第二款非社员农产品销售额的视同范围。非社员农产品销售额在社员自产农产品总额以内的部分，视同农户自产自销。金额以相同单位计。 -/
def qualifyingNonmemberSales (nonmemberSales memberProducedTotal : Nat) : Nat :=
  min nonmemberSales memberProducedTotal

theorem qualifyingSalesEqualCeilingWhenExceeded {nonmemberSales memberProducedTotal : Nat}
    (exceeded : memberProducedTotal < nonmemberSales) :
    qualifyingNonmemberSales nonmemberSales memberProducedTotal = memberProducedTotal :=
  Nat.min_eq_right (Nat.le_of_lt exceeded)

example : qualifyingNonmemberSales 80 100 = 80 := by decide
example : qualifyingNonmemberSales 120 100 ≠ 120 := by decide

end LocalLaw.«浙江省».«本级».«浙江省农民专业合作社条例»
