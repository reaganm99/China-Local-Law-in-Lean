import Std

/- 《杭州市立法条例》
杭州市人民代表大会 · 索引公布日 2016-04-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市立法条例»

/- 原文
第三十一条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公厅应当在常务委员会会议举行的五日前，将地方性法规草案及有关材料发给常务委员会组成人员。
-/

/- 常务委员会组成人员收件期限。法规案列入会议议程且无特殊情况时，应至少提前五日发给组成人员草案和有关材料 -/
def meetsDraftCirculationDeadline (onAgenda exceptionalCase : Bool)
    (circulationDay meetingDay : Nat) : Prop :=
  onAgenda = true → exceptionalCase = false → circulationDay + 5 ≤ meetingDay

theorem fourDaysNoticeFailsOrdinaryDeadline (circulationDay : Nat) :
    ¬ meetsDraftCirculationDeadline true false circulationDay (circulationDay + 4) := by
  intro complies
  have tooLate := complies rfl rfl
  omega

example : meetsDraftCirculationDeadline true false 10 15 := by
  intro _ _
  decide

example : ¬ meetsDraftCirculationDeadline true false 10 14 :=
  fourDaysNoticeFailsOrdinaryDeadline 10

example : meetsDraftCirculationDeadline true true 10 14 := by
  intro _ ordinary
  contradiction

/- 原文
第三十三条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。
-/

/- 第一款的一次审议适用条件。事项较单一或仅作部分修改，还须各方面意见较一致，并经主任会议决定 -/
def singleReadingEligible
    (simpleMatter partialAmendment broadAgreement directorsDecision : Bool) : Bool :=
  (simpleMatter || partialAmendment) && broadAgreement && directorsDecision

theorem singleReadingAlternativeSubjectConditions (simpleMatter partialAmendment : Bool) :
    singleReadingEligible simpleMatter partialAmendment true true =
      (simpleMatter || partialAmendment) := by
  cases simpleMatter <;> cases partialAmendment <;> rfl

example : singleReadingEligible true false true true = true := by decide
example : singleReadingEligible false true true true = true := by decide
example : singleReadingEligible true true false true = false := by decide
example : singleReadingEligible true true true false = false := by decide
example : singleReadingEligible false false true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市立法条例»
