import Std

/- 《四平市人民代表大会常务委员会立法条例》
四平市人民代表大会常务委员会 · 索引公布日 2016-07-29，施行日 2016-07-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
-/

namespace LocalLaw.«吉林省».«四平市».«四平市人民代表大会常务委员会立法条例»

/- 原文
第三十八条　地方性法规应当自公布之日起三十日后施行；但是，公布后不立即施行将有碍地方性法规施行的，可以自公布之日起施行。
-/

/- 地方性法规的公布与施行。通常施行日为公布三十日后。若公布后不立即施行将有碍法规施行，也可在公布当日施行。 -/
def effectiveDayAllowed (delayImpairs : Bool) (daysAfterPublication : Nat) : Prop :=
  daysAfterPublication = 30 ∨ (delayImpairs = true ∧ daysAfterPublication = 0)

theorem effectiveDayWhenDelayImpairs (daysAfterPublication : Nat) :
    effectiveDayAllowed true daysAfterPublication ↔
      daysAfterPublication = 0 ∨ daysAfterPublication = 30 := by
  simp [effectiveDayAllowed, or_comm]

example : effectiveDayAllowed true 0 := by
  unfold effectiveDayAllowed
  decide

example : ¬ effectiveDayAllowed false 0 := by
  unfold effectiveDayAllowed
  decide

example : ¬ effectiveDayAllowed true 15 := by
  unfold effectiveDayAllowed
  decide

example : effectiveDayAllowed false 30 := by
  unfold effectiveDayAllowed
  decide

end LocalLaw.«吉林省».«四平市».«四平市人民代表大会常务委员会立法条例»
