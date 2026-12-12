import Std

/- 《湖州市制定地方性法规条例》
湖州市人民代表大会常务委员会 · 索引公布日 2020-08-28，施行日 2020-08-28
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市制定地方性法规条例»

/- 原文
第二十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行的五日前，将地方性法规草案及有关材料发给常务委员会组成人员。
-/

/- 常务委员会审议。列入议程且无特殊情况时，办公室应于会议举行五日前将草案及材料发送常委会组成人员。 -/
def circulationTimely (onAgenda exceptional : Bool) (daysBeforeMeeting : Nat) : Bool :=
  !(onAgenda && !exceptional) || decide (5 ≤ daysBeforeMeeting)

theorem ordinaryCirculationRejectsLateDispatch (days : Nat) (late : days < 5) :
    circulationTimely true false days = false := by
  simp [circulationTimely, Nat.not_le_of_lt late]

example : circulationTimely true false 5 = true := by decide
example : circulationTimely true false 4 = false := by decide
example : circulationTimely true true 4 = true := by decide

/- 原文
第三十条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。
-/

/- 常务委员会审议。调整事项较单一或仅作部分修改、各方意见较一致且经主任会议决定时，可经一次审议交付表决。 -/
def singleReviewAvailable (singleSubject partialAmendment agreement directorsDecision : Bool) : Bool :=
  (singleSubject || partialAmendment) && agreement && directorsDecision

def singleReviewPlenaryReportRequired (singleReview legalCommitteeProposer : Bool) : Bool :=
  singleReview && !legalCommitteeProposer

theorem singleReviewRequiresAgreement (singleSubject partialAmendment directorsDecision : Bool) :
    singleReviewAvailable singleSubject partialAmendment false directorsDecision = false := by
  simp [singleReviewAvailable]

example : singleReviewAvailable false true true true = true := by decide
example : singleReviewAvailable true false true false = false := by decide
example : singleReviewPlenaryReportRequired true false = true := by decide
example : singleReviewPlenaryReportRequired true true = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市制定地方性法规条例»
