import Std

/- 《山西省乡镇人民代表大会工作条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-11-22，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
-/

namespace LocalLaw.«山西省».«本级».«山西省乡镇人民代表大会工作条例»

/- 原文
第十四条　乡镇人民代表大会会议举行的十日前，主席团应当公布会议召开的日期和建议议程，并通知代表。
临时召开的乡镇人民代表大会会议，不适用前款规定。
-/

/- 普通会议的提前公布与通知。临时会议不适用本款，普通会议须提前至少十天公布日期、建议议程并通知代表 -/
def meetingNoticeComplies (temporary : Bool) (daysBefore : Nat)
    (datePublished agendaPublished representativesNotified : Bool) : Bool :=
  temporary || (decide (10 ≤ daysBefore) && datePublished &&
    agendaPublished && representativesNotified)

theorem regularMeetingBelowTenDaysFails (days : Nat) (h : days < 10)
    (datePublished agendaPublished representativesNotified : Bool) :
    meetingNoticeComplies false days datePublished agendaPublished representativesNotified =
      false := by
  have early : ¬ 10 ≤ days := Nat.not_le_of_lt h
  simp [meetingNoticeComplies, early]

example : meetingNoticeComplies false 10 true true true = true := by decide
example : meetingNoticeComplies false 10 true false true = false := by decide
example : meetingNoticeComplies true 0 false false false = true := by decide

/- 原文
第二十四条　在第一次选举中未选出主席、乡长、镇长，或者副主席、副乡长、副镇长未选足名额时，未选出的和不足的名额，另行选举。另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照法定程序另行提名，确定候选人。
-/

/- 第一次选举后的缺额。各职位第一次选举未选出的名额均须另行选举，按各职位应选和已选名额单独计算 -/
def seatsForAnotherElection (requiredSeats electedSeats : Nat) : Nat :=
  requiredSeats - electedSeats

theorem shortfallRequiresAnotherElection (requiredSeats electedSeats : Nat)
    (shortfall : electedSeats < requiredSeats) :
    0 < seatsForAnotherElection requiredSeats electedSeats := by
  unfold seatsForAnotherElection
  omega

example : seatsForAnotherElection 3 1 = 2 := by decide
example : seatsForAnotherElection 3 3 = 0 := by decide

end LocalLaw.«山西省».«本级».«山西省乡镇人民代表大会工作条例»
