import Std

/- 《银川市青年志愿服务条例》
银川市人民代表大会常务委员会 · 施行日 2004-11-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市青年志愿服务条例»

/- 原文
第十九条　志愿服务的重点对象是残疾人、老年人、优抚对象和其他有特殊困难需要帮助的社会成员。
-/

/- 志愿服务重点对象。残疾人、老年人、优抚对象以及其他有特殊困难且需要帮助的社会成员属于重点对象。 -/
def youthVolunteerServicePriority
    (disabled elderly preferentialCare specialDifficulty needsHelp : Bool) : Bool :=
  disabled || elderly || preferentialCare || (specialDifficulty && needsHelp)

theorem specialDifficultyAndNeedQualifyForPriority :
    youthVolunteerServicePriority false false false true true = true := by decide

example : youthVolunteerServicePriority false false true false false = true := by decide
example : youthVolunteerServicePriority false false false true false = false := by decide

/- 原文
第三十条　条例自2004年11月1日起实行。
-/

/- 施行日期。条例自2004年11月1日起实行。以年月日编码比较该条所载时间边界。 -/
def youthVolunteerStartReached (dateYYYYMMDD : Nat) : Bool :=
  decide (20041101 ≤ dateYYYYMMDD)

theorem volunteerRegulationStartsOnNovemberFirst :
    youthVolunteerStartReached 20041101 = true := by decide

example : youthVolunteerStartReached 20041102 = true := by decide
example : youthVolunteerStartReached 20041031 = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市青年志愿服务条例»
