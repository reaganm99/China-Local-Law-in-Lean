import Std

/- 《洛阳市节约用水条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2024-04-23，施行日 2024-04-23
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市节约用水条例»

/- 原文
第十九条　计划用水单位超计划用水的，对超出部分按规定缴纳加价水费。
-/

/- 超计划水费的适用和缴纳范围。计划用水单位仅对超过用水计划的部分按规定缴纳加价水费 -/
def waterSubjectToSurcharge (subjectToPlan : Bool) (actual planned : Nat) : Nat :=
  if subjectToPlan then actual - planned else 0

theorem excessWaterAtPlanBoundary (plan : Nat) :
    waterSubjectToSurcharge true plan plan = 0 := by simp [waterSubjectToSurcharge]

example : waterSubjectToSurcharge true 105 100 = 5 := by decide
example : waterSubjectToSurcharge false 105 100 = 0 := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市节约用水条例»
