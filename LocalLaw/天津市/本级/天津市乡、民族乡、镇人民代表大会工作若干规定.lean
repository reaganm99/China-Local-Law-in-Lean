import Std

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
天津市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-09-27
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
-/

namespace LocalLaw.«天津市».«天津市乡、民族乡、镇人民代表大会工作若干规定»

/- 原文
第七条　乡、民族乡、镇人民代表大会会议有三分之二以上的代表出席，始得举行。
-/

/- 举行会议的出席门槛。实际出席的代表人数须达到代表总数的三分之二，以乘法表达整数比较。 -/
def meetsAttendanceQuorum (present total : Nat) : Prop := total * 2 ≤ present * 3

theorem quorumForMultipleOfThree (present groups : Nat) :
    meetsAttendanceQuorum present (groups * 3) ↔ groups * 2 ≤ present := by
  unfold meetsAttendanceQuorum
  omega

example : meetsAttendanceQuorum 14 21 := by
  unfold meetsAttendanceQuorum
  decide
example : ¬ meetsAttendanceQuorum 14 22 := by
  unfold meetsAttendanceQuorum
  decide

/- 原文
第十二条　乡、民族乡、镇人民代表大会主席团由五人至十一人组成。
乡、民族乡、镇的人民代表大会主席团成员不得担任国家行政机关的职务；如果担任国家行政机关的职务，必须向本级人民代表大会辞去主席团成员的职务。
-/

/- 主席团人数及成员兼职限制。主席团由五至十一人组成，成员不得担任国家行政机关职务。 -/
def presidiumCompositionComplies (members : Nat) (hasAdministrativeOfficer : Bool) : Prop :=
  5 ≤ members ∧ members ≤ 11 ∧ hasAdministrativeOfficer = false

theorem administrativeOfficePreventsCompliance (members : Nat) :
    ¬ presidiumCompositionComplies members true := by
  simp [presidiumCompositionComplies]

example : presidiumCompositionComplies 11 false := by
  unfold presidiumCompositionComplies
  decide
example : ¬ presidiumCompositionComplies 12 false := by
  unfold presidiumCompositionComplies
  decide
example : ¬ presidiumCompositionComplies 5 true := by
  unfold presidiumCompositionComplies
  decide

end LocalLaw.«天津市».«天津市乡、民族乡、镇人民代表大会工作若干规定»
