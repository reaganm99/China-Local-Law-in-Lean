import Std

/- 《珠海市大型群众性活动安全管理条例》
珠海市人民代表大会常务委员会 · 索引公布日 2007-12-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市大型群众性活动安全管理条例»

/- 原文
第三十二条　本条例所称参加活动人数中的以上包含本数。
-/

/- 参加活动人数用语。就参加活动人数而言，人数达到所规定的本数，满足“以上”的人数条件。 -/
def atLeastAttendance (threshold attendance : Nat) : Bool :=
  decide (threshold ≤ attendance)

theorem attendanceThresholdIncludesEquality (threshold : Nat) :
    atLeastAttendance threshold threshold = true := by
  simp [atLeastAttendance]

example : atLeastAttendance 1000 1000 = true := by decide
example : atLeastAttendance 1000 999 = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市大型群众性活动安全管理条例»
