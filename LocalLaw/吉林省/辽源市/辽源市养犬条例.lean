import Std

/- 《辽源市养犬条例》
辽源市人民代表大会常务委员会 · 索引公布日 2019-08-12，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市养犬条例»

/- 原文
第十八条　犬只繁殖幼犬的，养犬人应当自幼犬出生之日起三个月内，将超过限养数量的犬只转让他人或者送交犬只留检场所。
-/

/- 幼犬出生后的超限处置。有超限犬只时，自幼犬出生起三个月内转让或者送交。 -/
def excessPuppiesPlaced (birthOccurred excess : Bool) (months : Nat)
    (transferred delivered : Bool) : Prop :=
  birthOccurred = true ∧ excess = true ∧ months ≤ 3 ∧
    (transferred = true ∨ delivered = true)
theorem excessPuppiesPlacedIff (months : Nat) (transferred delivered : Bool) :
    excessPuppiesPlaced true true months transferred delivered ↔
      (months ≤ 3 ∧ transferred = true) ∨ (months ≤ 3 ∧ delivered = true) := by
  simp [excessPuppiesPlaced, and_or_left]
example : excessPuppiesPlaced true true 3 false true := by
  unfold excessPuppiesPlaced
  decide
example : ¬ excessPuppiesPlaced true true 4 true false := by
  unfold excessPuppiesPlaced
  decide

/- 原文
第三十二条　违反本条例规定，养犬超过限定数量的，由公安机关责令限期改正；逾期未改正的，没收超过限定数量的犬只。
-/

/- 养犬超限的分阶段处置。公安机关先责令限期改正，逾期未改正才没收超限犬只。 -/
def excessDogConfiscation (exceeds ordered expired corrected : Bool) : Prop :=
  exceeds = true ∧ ordered = true ∧ expired = true ∧ corrected = false
theorem excessDogConfiscationIff (expired corrected : Bool) :
    excessDogConfiscation true true expired corrected ↔
      expired = true ∧ corrected = false := by
  simp [excessDogConfiscation]
example : excessDogConfiscation true true true false := by
  unfold excessDogConfiscation
  decide
example : ¬ excessDogConfiscation true true true true := by
  unfold excessDogConfiscation
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市养犬条例»
