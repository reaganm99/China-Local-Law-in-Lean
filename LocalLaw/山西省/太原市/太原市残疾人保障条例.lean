import Std

/- 《太原市残疾人保障条例》
太原市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
-/

namespace LocalLaw.«山西省».«太原市».«太原市残疾人保障条例»

/- 原文
第三十八条　市、县（市、区）人民政府应当将同时具备以下条件的残疾人纳入特困人员救助供养范围：
（一）无劳动能力；
（二）无生活来源；
（三）无法定赡养、抚养、扶养义务人或者其法定义务人无履行义务能力。
-/

/- 特困人员救助供养。对残疾人核对劳动能力、生活来源及法定义务人能否履行义务 -/
def qualifiesForSupport (canWork hasIncome hasObligor obligorCanFulfill : Bool) : Bool :=
  !canWork && !hasIncome && (!hasObligor || !obligorCanFulfill)

theorem incomePrecludesSupport (canWork hasObligor obligorCanFulfill : Bool) :
    qualifiesForSupport canWork true hasObligor obligorCanFulfill = false := by
  simp [qualifiesForSupport]

example : qualifiesForSupport false false true false = true := rfl
example : qualifiesForSupport false false false false = true := rfl
example : qualifiesForSupport false false true true = false := rfl

/- 原文
第五十一条　违反本条例规定，用人单位未按照规定缴纳残疾人就业保障金的，由财政部门给予警告，责令限期缴纳；逾期仍不缴纳的，除补缴欠缴数额外，还应当自欠缴之日起，按日加收千分之五的滞纳金。
-/

/- 就业保障金逾期滞纳金。逾期仍未缴纳时，按欠缴数额和自欠缴日起的天数计算滞纳金，以金额基本单位的千分之一表示 -/
def lateFeeThousandths (unpaidAfterDeadline : Bool) (arrears daysFromArrears : Nat) : Nat :=
  if unpaidAfterDeadline then arrears * (5 * daysFromArrears) else 0

theorem twoDaysLateFee (arrears : Nat) :
    lateFeeThousandths true arrears 2 = arrears * 10 := rfl

example : lateFeeThousandths true 1500 2 = 15000 := rfl
example : lateFeeThousandths false 1500 2 = 0 := rfl

end LocalLaw.«山西省».«太原市».«太原市残疾人保障条例»
