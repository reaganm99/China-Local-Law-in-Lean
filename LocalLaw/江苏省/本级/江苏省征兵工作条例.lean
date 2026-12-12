import Std

/- 《江苏省征兵工作条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
-/

namespace LocalLaw.«江苏省».«本级».«江苏省征兵工作条例»

/- 原文
第十三条　应征公民参加体格检查、政治考核、役前教育，其所在单位按正常出勤对待，不得以此为由扣减其工资、奖金以及各种福利、补贴等，或者解除劳动关系。
-/

/- 应征公民所在单位的劳动权益保障。因参加本条所列事项，所在单位按正常出勤对待，不得以此扣减待遇或者解除劳动关系。 -/
def AttendanceTreatmentComplies (coveredAttendance normalAttendance
    reducedBenefits terminatedEmployment : Bool) : Bool :=
  !coveredAttendance || (normalAttendance && !reducedBenefits && !terminatedEmployment)

theorem reducedBenefitsViolateAttendanceProtection :
    AttendanceTreatmentComplies true true true false = false := by decide

example : AttendanceTreatmentComplies true true false false = true := by decide
example : AttendanceTreatmentComplies true false false false = false := by decide
example : AttendanceTreatmentComplies true true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省征兵工作条例»
