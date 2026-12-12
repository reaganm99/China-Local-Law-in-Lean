import Std

/- 《天津市国防教育条例》
天津市人民代表大会常务委员会 · 索引公布日 1991-01-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc9d5f0cef
-/

namespace LocalLaw.«天津市».«天津市国防教育条例»

/- 原文
第六条　本条例适用于本市行政区域的国家机关、武装力量、社会团体、企业事业单位、居民委员会、村民委员会以及年满六周岁以上的公民。
-/

/- 公民的适用范围。本市行政区域内年满六周岁的公民处于该条规定的适用范围 -/
def article6CitizenCovered (inTianjin : Bool) (ageInYears : Nat) : Prop :=
  inTianjin = true ∧ 6 ≤ ageInYears

theorem fiveYearsOldOutsideScope :
    ¬ article6CitizenCovered true 5 := by
  unfold article6CitizenCovered
  decide

example : article6CitizenCovered true 6 := by
  unfold article6CitizenCovered
  decide

example : ¬ article6CitizenCovered false 18 := by
  unfold article6CitizenCovered
  decide

end LocalLaw.«天津市».«天津市国防教育条例»
