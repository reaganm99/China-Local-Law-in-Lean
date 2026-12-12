import Std

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-07-31
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例»

/- 原文
第四条　盟工作委员会由主任、副主任和委员组成。
盟工作委员会的主任、副主任和委员由自治区人民代表大会常务委员会任免。
盟工作委员会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务。
-/

/- 盟工作委员会组成人员任职限制。组成人员不得兼任行政、监察、审判或检察机关职务 -/
def memberOfficeCompatibility (administrative supervisory judicial procuratorial : Bool) :
    Bool :=
  !(administrative || supervisory || judicial || procuratorial)

theorem supervision_office_is_incompatible (administrative judicial procuratorial : Bool) :
    memberOfficeCompatibility administrative true judicial procuratorial = false := by
  simp [memberOfficeCompatibility]

example : memberOfficeCompatibility false false false false = true := by decide
example : memberOfficeCompatibility false false true false = false := by decide

/- 原文
第七条　盟工作委员会按照自治区人民代表大会常务委员会的工作计划和部署，结合本盟的具体情况，开展工作。
盟工作委员会每年至少向自治区人民代表大会常务委员会或者常务委员会主任会议汇报一次工作。
-/

/- 盟工作委员会年度汇报。每年至少向自治区人大常委会或其主任会议汇报一次 -/
def annualReportsSufficient (standingCommittee directorsMeeting : Nat) : Bool :=
  1 ≤ standingCommittee + directorsMeeting

theorem directors_meeting_report_when_no_standing_committee_report (directorsMeeting : Nat)
    (h : annualReportsSufficient 0 directorsMeeting = true) : 1 ≤ directorsMeeting := by
  simpa [annualReportsSufficient] using h

example : annualReportsSufficient 0 1 = true := by decide
example : annualReportsSufficient 0 0 = false := by decide

/- 原文
第十一条　盟工作委员会会议由主任召集，主任也可以委托副主任召集。盟工作委员会会议一般每季度至少召开一次。
属于盟工作委员会职责范围内的重大问题，由盟工作委员会会议讨论决定。
-/

/- 盟工作委员会会议召集及通常频次。主任可直接召集或委托副主任召集，通常每季至少召开一次 -/
def quarterlyMeetingOrdinaryRequirements (directorConvenes deputyConvenes
    delegated : Bool) (meetings : Nat) : Bool :=
  (directorConvenes || (deputyConvenes && delegated)) && (1 ≤ meetings)

theorem meeting_count_does_not_replace_authorized_convocation (meetings : Nat) :
    quarterlyMeetingOrdinaryRequirements false true false meetings = false := by
  simp [quarterlyMeetingOrdinaryRequirements]

example : quarterlyMeetingOrdinaryRequirements false true true 1 = true := by decide
example : quarterlyMeetingOrdinaryRequirements true false false 0 = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例»
