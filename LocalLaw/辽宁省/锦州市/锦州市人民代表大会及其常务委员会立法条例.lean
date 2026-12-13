import Std

/- 《锦州市人民代表大会及其常务委员会立法条例》
锦州市人民代表大会常务委员会 · 索引公布日 2024-04-17，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市人民代表大会及其常务委员会立法条例»

/- 原文
第二十六条　常务委员会决定提请市人民代表大会会议审议的地方性法规案，一般在会议举行的一个月前将法规草案及有关资料发给代表，并可以适时组织代表研读讨论，征求代表的意见。
-/

/- 一般程序下向代表分发资料的期限。常委会决定提请市人大会议审议的地方性法规案，一般提前一个月向代表分发草案及有关资料。 -/
def meetsOrdinaryDistributionRule
    (submittedToCongress draftSent materialsSent oneMonthInAdvance : Bool) : Bool :=
  submittedToCongress && draftSent && materialsSent && oneMonthInAdvance

theorem ordinaryDistributionRequiresDraftAndMaterials
    (submitted draft materials timely : Bool)
    (compliant : meetsOrdinaryDistributionRule submitted draft materials timely = true) :
    (draft && materials) = true := by
  cases submitted <;> cases draft <;> cases materials <;> cases timely <;>
    simp_all [meetsOrdinaryDistributionRule]

example : meetsOrdinaryDistributionRule true true true true = true := by decide
example : meetsOrdinaryDistributionRule true true false true = false := by decide

/- 原文
第六十七条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
-/

/- 未获通过的法规案依法重新提出。法规案交付全体会议表决未获通过，且提案人认为必须制定的，可以依照法定程序重新提出。 -/
def mayReintroduce (failedPlenaryVote necessary statutoryProcedure : Bool) : Bool :=
  failedPlenaryVote && necessary && statutoryProcedure

theorem failedProposalMayBeReintroduced :
    mayReintroduce true true true = true := by decide

example : mayReintroduce true true true = true := by decide
example : mayReintroduce true true false = false := by decide

end LocalLaw.«辽宁省».«锦州市».«锦州市人民代表大会及其常务委员会立法条例»
