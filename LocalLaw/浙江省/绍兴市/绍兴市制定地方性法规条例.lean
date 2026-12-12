import Std

/- 《绍兴市制定地方性法规条例》
绍兴市人民代表大会 · 索引公布日 2016-04-13
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市制定地方性法规条例»

/- 原文
第二十七条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行的五日前，将地方性法规草案及有关材料发给常务委员会组成人员。
-/

/- 第二十七条。列入常务委员会会议议程且无特殊情况时，常务委员会办公室应在会议五日前向常务委员会组成人员发送草案和有关材料。 -/
def ordinaryCirculationDeadlineApplies (onAgenda specialCircumstances : Bool) : Bool :=
  onAgenda && !specialCircumstances

def satisfiesOrdinaryCirculationDeadline (onAgenda specialCircumstances : Bool)
    (daysBeforeMeeting : Nat) : Prop :=
  ordinaryCirculationDeadlineApplies onAgenda specialCircumstances = true →
    5 ≤ daysBeforeMeeting

theorem fourDaysFallsShortOfOrdinaryDeadline :
    ¬ satisfiesOrdinaryCirculationDeadline true false 4 := by
  intro compliant
  have enoughDays : 5 ≤ 4 := compliant rfl
  exact (by decide : ¬ 5 ≤ 4) enoughDays

example : satisfiesOrdinaryCirculationDeadline true false 5 := by
  intro _
  decide
example : ordinaryCirculationDeadlineApplies true true = false := by decide
example : ordinaryCirculationDeadlineApplies false false = false := by decide

/- 原文
第二十九条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经常务委员会主任会议决定，可以经过一次常务委员会会议审议后交付表决。
实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。
-/

/- 第一款。调整事项比较单一或只作部分修改，且各方面意见比较一致的，经主任会议决定，可以一次审议后交付表决。 -/
def mayVoteAfterOneConsideration
    (narrowScope partialAmendment opinionsAgree directorsDecided : Bool) : Bool :=
  (narrowScope || partialAmendment) && opinionsAgree && directorsDecided

theorem singleConsiderationRequiresDecision (narrowScope partialAmendment opinionsAgree : Bool) :
    mayVoteAfterOneConsideration narrowScope partialAmendment opinionsAgree false = false := by
  simp [mayVoteAfterOneConsideration]

example : mayVoteAfterOneConsideration false true true true = true := by decide
example : mayVoteAfterOneConsideration true false false true = false := by decide
example : mayVoteAfterOneConsideration true false true false = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市制定地方性法规条例»
