import Std

/- 《衢州市制定地方性法规条例》
衢州市人民代表大会 · 索引公布日 2016-04-12，施行日 2016-04-12
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市制定地方性法规条例»

/- 原文
第二十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行五日前将地方性法规草案及有关材料发给常务委员会组成人员。
-/

/- 列入常委会会议议程的地方性法规案材料分发。通常情形下，列入议程的法规案须至少在会议前五日向常委会组成人员分发草案及相关材料；特殊情况排除通常期限。 -/
def ordinaryDistributionDeadlineMet (onAgenda specialCase materialsDistributed : Bool)
    (daysBefore : Nat) : Bool :=
  !(onAgenda && !specialCase) || (materialsDistributed && decide (5 ≤ daysBefore))

theorem fiveDaysSatisfyOrdinaryDistributionDeadline :
    ordinaryDistributionDeadlineMet true false true 5 = true := by decide

example : ordinaryDistributionDeadlineMet true false true 4 = false := by decide
example : ordinaryDistributionDeadlineMet true true false 0 = true := by decide
example : ordinaryDistributionDeadlineMet true false false 5 = false := by decide

/- 原文
第三十条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。
-/

/- 常委会一次审议后交付表决的适用条件。调整事项比较单一或只作部分修改，同时各方面意见比较一致，且经主任会议决定。 -/
def singleReviewPermitted (simpleSubject partialAmendment
    generalConsensus directorsDecided : Bool) : Bool :=
  (simpleSubject || partialAmendment) && generalConsensus && directorsDecided

theorem lackOfConsensusPrecludesSingleReview (simpleSubject partialAmendment : Bool) :
    singleReviewPermitted simpleSubject partialAmendment false true = false := by
  cases simpleSubject <;> cases partialAmendment <;> decide

example : singleReviewPermitted false true true true = true := by decide
example : singleReviewPermitted true false true false = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市制定地方性法规条例»
