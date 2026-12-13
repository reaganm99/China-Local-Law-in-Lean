import Std

/- 《河北省地质勘查管理条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612873b2be31a8
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
-/

namespace LocalLaw.«河北省».«本级».«河北省地质勘查管理条例»

/- 原文
第十六条　探矿权实行有偿取得制度。
探矿权使用费以勘查年度计算，第一个勘查年度至第三个勘查年度，每平方公里每年缴纳一百元；从第四个勘查年度起每平方公里每年增加一百元，但是最高不得超过每平方公里每年五百元。探矿权使用费可以逐年缴纳，也可以一次缴纳。
-/

/- 使用费年度单位费率。按正数勘查年度计算前三年固定费率及第四年起逐年递增的每平方公里费率，单位为元 -/
def annualRatePerSquareKilometer (year : Nat) : Nat :=
  min 500 (100 + 100 * (year - 3))

theorem annualRateCappedFromYearSeven (year : Nat) (h : 7 ≤ year) :
    annualRatePerSquareKilometer year = 500 := by
  unfold annualRatePerSquareKilometer
  apply Nat.min_eq_left
  omega

example : annualRatePerSquareKilometer 3 = 100 := by decide
example : annualRatePerSquareKilometer 4 = 200 := by decide
example : annualRatePerSquareKilometer 6 ≠ 500 := by decide
example : annualRatePerSquareKilometer 8 = 500 := by decide

/- 原文
第二十条　在国家和本省鼓励勘查的区域勘查或者勘查国家和本省鼓励勘查的矿种的，经探矿权人申请，登记管理机关审查批准，可以减缴、免缴探矿权使用费和探矿权价款。
-/

/- 减免的明示条件。在鼓励区域勘查与勘查鼓励矿种可择一，另须由探矿权人申请并经登记管理机关审查批准 -/
def reductionOrWaiverAllowed (encouragedArea encouragedMineral holderApplied approved : Bool) : Bool :=
  (encouragedArea || encouragedMineral) && holderApplied && approved

theorem bothEncouragementGroundsInsufficientWithoutApproval (holderApplied : Bool) :
    reductionOrWaiverAllowed true true holderApplied false = false := by
  simp [reductionOrWaiverAllowed]

example : reductionOrWaiverAllowed false true true true = true := by decide
example : reductionOrWaiverAllowed true false true true = true := by decide
example : reductionOrWaiverAllowed true true false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省地质勘查管理条例»
