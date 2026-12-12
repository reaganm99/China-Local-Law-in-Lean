import Std

/- 《台州市制定地方性法规条例》
台州市人民代表大会 · 索引公布日 2016-04-13
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
-/

namespace LocalLaw.«浙江省».«台州市».«台州市制定地方性法规条例»

/- 原文
第二十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行的五日前，将地方性法规草案及有关材料发给常务委员会组成人员。
-/

/- 常务委员会审议材料送发。已列入常务委员会会议议程且无特殊情况时，送发应至少在开会五日前 -/
def sendingDeadlineApplies (onAgenda exceptional : Bool) : Bool :=
  onAgenda && !exceptional

def meetsAdvanceSendingRule (onAgenda exceptional : Bool) (daysBefore : Nat) : Bool :=
  !sendingDeadlineApplies onAgenda exceptional || decide (5 ≤ daysBefore)

theorem fourDaysInsufficientButFiveSuffice :
    meetsAdvanceSendingRule true false 4 = false ∧
    meetsAdvanceSendingRule true false 5 = true := by
  decide

example : meetsAdvanceSendingRule true true 4 = true := by
  rfl

example : meetsAdvanceSendingRule false false 0 = true := by
  rfl

/- 原文
第三十条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经常务委员会主任会议决定，可以经过一次常务委员会会议审议后即交付表决。
实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。
-/

/- 地方性法规案一次审议后交付表决。调整事项较单一或仅作部分修改，且各方面意见较一致，经主任会议决定，可一次审议后交付表决 -/
def mayVoteAfterOneReading
    (singleSubject partialAmendment broadAgreement directorMeetingDecides : Bool) : Bool :=
  (singleSubject || partialAmendment) && broadAgreement && directorMeetingDecides

theorem partialAmendmentEnablesOneReading :
    mayVoteAfterOneReading false true true true = true ∧
    mayVoteAfterOneReading false true true false = false := by
  decide

example : mayVoteAfterOneReading true false true true = true := by
  rfl

example : mayVoteAfterOneReading true true false true = false := by
  rfl

end LocalLaw.«浙江省».«台州市».«台州市制定地方性法规条例»
