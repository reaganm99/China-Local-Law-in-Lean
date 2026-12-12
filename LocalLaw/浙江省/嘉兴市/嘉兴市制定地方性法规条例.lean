import Std

/- 《嘉兴市制定地方性法规条例》
嘉兴市人民代表大会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市制定地方性法规条例»

/- 原文
第二十九条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行五日前，将地方性法规草案及有关材料发给常务委员会组成人员。
-/

/- 常委会会议材料的发送时限。议程内法规案在无特殊情形时须至少提前五日向常委会组成人员发送法规草案及有关材料 -/
def circulationTimingSatisfied (onAgenda exceptional : Bool) (daysBeforeMeeting : Nat) : Bool :=
  !onAgenda || exceptional || decide (5 ≤ daysBeforeMeeting)

theorem fourDaysFailsOrdinaryCirculation (daysBeforeMeeting : Nat) (h : daysBeforeMeeting ≤ 4) :
    circulationTimingSatisfied true false daysBeforeMeeting = false := by
  have short : ¬ 5 ≤ daysBeforeMeeting := by omega
  simp [circulationTimingSatisfied, short]

example : circulationTimingSatisfied true false 5 = true := by decide
example : circulationTimingSatisfied true false 4 = false := by decide
example : circulationTimingSatisfied true true 4 = true := by decide

/- 原文
第三十一条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致，或者遇有紧急情形的，经主任会议决定，可以经一次常务委员会会议审议后交付表决。
实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。
-/

/- 一次常委会审议后交付表决。针对调整事项单一或仅作部分修改且意见较一致的议案，或遇紧急情形，经主任会议决定可一次审议后交付表决 -/
def eligibleForSingleReview (singleSubject partialRevision broadAgreement urgent directorMeetingDecision : Bool) : Bool :=
  directorMeetingDecision && (((singleSubject || partialRevision) && broadAgreement) || urgent)

theorem urgencyWithDecisionAllowsSingleReview (singleSubject partialRevision broadAgreement : Bool) :
    eligibleForSingleReview singleSubject partialRevision broadAgreement true true = true := by
  simp [eligibleForSingleReview]

example : eligibleForSingleReview false true true false true = true := by decide
example : eligibleForSingleReview true false false false true = false := by decide
example : eligibleForSingleReview true false true true false = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市制定地方性法规条例»
