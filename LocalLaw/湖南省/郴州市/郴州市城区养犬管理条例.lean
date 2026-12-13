import Std

/- 《郴州市城区养犬管理条例》
郴州市人民代表大会常务委员会 · 索引公布日 2021-12-16，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
-/

namespace LocalLaw.«湖南省».«郴州市».«郴州市城区养犬管理条例»

/- 原文
第八条　饲养犬只，应当选择能够适应城市环境的温顺犬只品种，不得饲养禁养犬只。
禁养犬只名录由市公安机关会同市农业农村部门确定，并在本条例实施前向社会公布。
-/

/- 饲养犬只的品种要求。犬只品种应温顺且能适应城市环境，不得饲养禁养犬只。 -/
def breedCompliant (urbanAdapted gentle prohibited : Bool) : Prop :=
  urbanAdapted = true ∧ gentle = true ∧ prohibited = false

theorem compliantBreedIsUrbanAdaptedAndNotProhibited {adapted gentle prohibited : Bool}
    (h : breedCompliant adapted gentle prohibited) :
    adapted = true ∧ prohibited = false :=
  ⟨h.1, h.2.2⟩

example : breedCompliant true true false := by
  unfold breedCompliant
  decide
example : ¬ breedCompliant true true true := by
  unfold breedCompliant
  decide

/- 原文
第二十六条　养犬人在一年内因违法养犬行为累计受到行政处罚三次以上的，由公安机关注销其养犬登记，没收犬只，两年内不再予以养犬登记。
-/

/- 养犬登记注销、犬只没收和限制再登记的共同适用门槛。一年内因违法养犬行为累计受到三次以上行政处罚的，适用该条所列三项后果。 -/
def repeatPenaltyTrigger (dogKeepingPenaltiesWithinYear : Nat) : Prop :=
  3 ≤ dogKeepingPenaltiesWithinYear

theorem repeatPenaltyTriggerPersists {earlier later : Nat}
    (h : repeatPenaltyTrigger earlier) (increased : earlier ≤ later) :
    repeatPenaltyTrigger later :=
  Nat.le_trans h increased

example : repeatPenaltyTrigger 3 := by
  unfold repeatPenaltyTrigger
  decide
example : ¬ repeatPenaltyTrigger 2 := by
  unfold repeatPenaltyTrigger
  decide

end LocalLaw.«湖南省».«郴州市».«郴州市城区养犬管理条例»
