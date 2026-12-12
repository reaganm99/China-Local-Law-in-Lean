import Std

/- 《浙江省乡镇人民代表大会工作条例》
浙江省人民代表大会常务委员会 · 索引公布日 2023-07-28，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
-/

namespace LocalLaw.«浙江省».«本级».«浙江省乡镇人民代表大会工作条例»

/- 原文
第十一条　乡镇人民代表大会设专职主席，并可以设副主席一人至二人；经济比较发达或者人口较多的乡镇应当配备专职副主席。
乡镇人民代表大会主席、副主席由人民代表大会从代表中选出，任期与本届人民代表大会任期相同。
乡镇人民代表大会主席、副主席为主席团成员。
-/

/- 乡镇人大主席和副主席设置。主席须专职，副主席至多两人，经济比较发达或者人口较多时至少有一名专职副主席。 -/
def chairStaffing (chairFullTime developed populous : Bool)
    (deputies fullTimeDeputies : Nat) : Prop :=
  chairFullTime = true ∧ deputies ≤ 2 ∧ fullTimeDeputies ≤ deputies ∧
    ((developed || populous) = true → 1 ≤ fullTimeDeputies)

theorem developmentOrPopulationRequiresDeputy
    (chairFullTime developed populous : Bool) (deputies fullTimeDeputies : Nat)
    (h : chairStaffing chairFullTime developed populous deputies fullTimeDeputies)
    (trigger : (developed || populous) = true) : 1 ≤ fullTimeDeputies :=
  h.2.2.2 trigger

example : chairStaffing true false false 0 0 := by unfold chairStaffing; decide
example : ¬ chairStaffing true false true 1 0 := by unfold chairStaffing; decide
example : chairStaffing true true false 2 1 := by unfold chairStaffing; decide

/- 原文
第二十条　乡镇人民代表大会举行会议七日前，主席团应当将会议举行时间和会议事项通知代表，并至少提前一天将会议资料送达代表。临时举行的乡镇人民代表大会会议，不受上述时间规定限制。
-/

/- 会议通知和资料送达期限。常规会议的两项时限须同时满足，临时会议适用时间例外。 -/
def meetingTiming (temporary : Bool) (noticeDays materialDays : Nat) : Prop :=
  temporary = true ∨ (7 ≤ noticeDays ∧ 1 ≤ materialDays)

theorem ordinaryMeetingRequiresAdvanceMaterials (noticeDays materialDays : Nat)
    (h : meetingTiming false noticeDays materialDays) : 1 ≤ materialDays := by
  rcases h with h | h
  · cases h
  · exact h.2

example : meetingTiming false 7 1 := by unfold meetingTiming; decide
example : ¬ meetingTiming false 7 0 := by unfold meetingTiming; decide
example : meetingTiming true 0 0 := by unfold meetingTiming; decide

end LocalLaw.«浙江省».«本级».«浙江省乡镇人民代表大会工作条例»
