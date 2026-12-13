import Std

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区旗县级人民代表大会常务委员会议事规则»

/- 原文
第十三条　向常务委员会提出的议案，必须以书面方式，写明提议案的理由，并在常务委员会会议举行七日前，送交常务委员会办公室。
-/

/- 议案提交。书面载明理由并在会议七日前送办公室。 -/
def proposalFiled (written statesReasons sentToOffice : Bool) (daysBefore : Nat) : Bool :=
  written && statesReasons && sentToOffice && decide (7 ≤ daysBefore)

theorem proposalFiledAtSeven : proposalFiled true true true 7 = true := by decide

example : proposalFiled true true true 9 = true := by decide
example : proposalFiled true false true 9 = false := by decide
example : proposalFiled true true true 6 = false := by decide

/- 原文
第十六条　常务委员会审议任免案时，提请任免案的机关负责人应当到会介绍被任免人员的基本情况，说明任免理由；必要的时候，有关负责人应当到会回答询问。
-/

/- 任免案到会义务。审议时到会介绍基本情况并说明理由，必要时有关负责人到会答询。 -/
def appointmentHearingComplete
    (introducesInPerson statesReasonsInPerson answersNecessary answersInPerson : Bool) : Bool :=
  introducesInPerson && statesReasonsInPerson && (!answersNecessary || answersInPerson)

theorem necessaryAnswersCannotBeOmitted (introduces reasons : Bool) :
    appointmentHearingComplete introduces reasons true false = false := by
  cases introduces <;> cases reasons <;> decide

example : appointmentHearingComplete true true false false = true := by decide
example : appointmentHearingComplete true true true true = true := by decide
example : appointmentHearingComplete true false true true = false := by decide

/- 原文
第二十四条　常务委员会审议专项工作报告时，如果常务委员会二分之一以上组成人员不满意，须由作报告机关在下一次或者以后的常务委员会会议上重新报告。
-/

/- 专项工作报告重新报告。至少半数组成人员不满意时，作报告机关须在下一次或以后会议重新报告。 -/
def reportAgainRequired (dissatisfied members : Nat) : Bool :=
  decide (members ≤ 2 * dissatisfied)

theorem exactlyHalfRequiresReportAgain (half : Nat) :
    reportAgainRequired half (2 * half) = true := by
  simp [reportAgainRequired]

example : reportAgainRequired 5 9 = true := by decide
example : reportAgainRequired 4 9 = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区旗县级人民代表大会常务委员会议事规则»
