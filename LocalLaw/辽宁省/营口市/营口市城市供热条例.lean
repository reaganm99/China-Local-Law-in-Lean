import Std

/- 《营口市城市供热条例》
营口市人民代表大会常务委员会 · 索引公布日 2023-08-10，施行日 2023-08-10
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市城市供热条例»

/- 原文
第二十六条　市人民政府根据实际情况，可以决定对暂停供热的热用户收取供热设施运行基础费，但不得超过按照供热面积交纳热费总额的百分之十五。
-/

/- 暂停供热热用户的供热设施运行基础费。市人民政府可根据实际情况决定收取该费用，上限为按供热面积交纳热费总额的百分之十五。以相同最小货币单位计价，通过乘法比较实现精确比例。 -/
def permittedBasicHeatingFee (cityDecided suspended : Bool)
    (charge areaBasedTotal : Nat) : Prop :=
  cityDecided = true ∧ suspended = true ∧ 100 * charge ≤ 15 * areaBasedTotal

theorem lowerChargeRemainsWithinLimit (cityDecided suspended : Bool)
    (lower charge areaBasedTotal : Nat) (hle : lower ≤ charge)
    (h : permittedBasicHeatingFee cityDecided suspended charge areaBasedTotal) :
    permittedBasicHeatingFee cityDecided suspended lower areaBasedTotal :=
  ⟨h.1, h.2.1, Nat.le_trans (Nat.mul_le_mul_left 100 hle) h.2.2⟩

example : permittedBasicHeatingFee true true 15 100 := by
  unfold permittedBasicHeatingFee
  decide

example : ¬ permittedBasicHeatingFee true true 16 100 := by
  unfold permittedBasicHeatingFee
  decide

example : ¬ permittedBasicHeatingFee false true 15 100 := by
  unfold permittedBasicHeatingFee
  decide

end LocalLaw.«辽宁省».«营口市».«营口市城市供热条例»
