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


/- 《珠海市大型群众性活动安全管理条例》
珠海市人民代表大会常务委员会 · 索引公布日 2007-12-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市大型群众性活动安全管理条例».Extra25

/- 原文
第二十五条　公安机关根据公共安全的需要，可以对进入大型活动场所的车辆、人员及其携带的物品进行安全检查。
公安机关安全检查人员，不得从事与安全检查无关的活动，不得实施侵犯受检查人合法权益的行为。
-/

/- 检查权限与行为边界。公安机关可依公共安全需要检查进入大型活动场所的人、车及携带物；检查人员不得从事无关活动或侵犯合法权益。 -/
def eventInspectionAuthority (publicSecurityNeed enteringVenue coveredTarget : Bool) : Bool :=
  publicSecurityNeed && enteringVenue && coveredTarget
def eventInspectionConduct (publicSecurityNeed enteringVenue coveredTarget unrelatedActivity
    infringesRights : Bool) : Bool :=
  eventInspectionAuthority publicSecurityNeed enteringVenue coveredTarget &&
    !unrelatedActivity && !infringesRights
theorem lawfulEventInspectionIff (publicSecurityNeed enteringVenue coveredTarget : Bool) :
    eventInspectionConduct publicSecurityNeed enteringVenue coveredTarget false false = true ↔
    publicSecurityNeed = true ∧ enteringVenue = true ∧ coveredTarget = true := by
  simp [eventInspectionConduct, eventInspectionAuthority, Bool.and_eq_true, and_assoc]
example : eventInspectionConduct true true true false false = true := by decide
example : eventInspectionConduct true true true false true = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市大型群众性活动安全管理条例».Extra25
