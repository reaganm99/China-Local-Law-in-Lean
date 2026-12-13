import Std

/- 《云浮市石材生产加工污染防治条例》
云浮市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市石材生产加工污染防治条例»

/- 原文
第二十六条　石材生产加工经营者排放水污染物，不得超过国家或者地方规定的水污染物排放标准和重点水污染物排放总量控制指标。
-/

/- 水污染物排放上限。对适用的排放标准和重点污染物排放总量控制指标分别核对，均不得超限 -/
def withinWaterDischargeLimits
    (measured concentrationLimit keyPollutantTotal totalLimit : Nat) : Prop :=
  measured ≤ concentrationLimit ∧ keyPollutantTotal ≤ totalLimit

theorem bothLimitsMayBeMetExactly (standard quota : Nat) :
    withinWaterDischargeLimits standard standard quota quota :=
  ⟨Nat.le_refl _, Nat.le_refl _⟩

example : withinWaterDischargeLimits 5 5 12 12 := by
  unfold withinWaterDischargeLimits
  decide
example : ¬withinWaterDischargeLimits 4 5 13 12 := by
  unfold withinWaterDischargeLimits
  decide

end LocalLaw.«广东省».«云浮市».«云浮市石材生产加工污染防治条例»
