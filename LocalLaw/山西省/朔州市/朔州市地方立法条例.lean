import Std

/- 《朔州市地方立法条例》
朔州市人民代表大会 · 索引公布日 2024-10-08，施行日 2024-10-08
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市地方立法条例»

/- 原文
第十四条　下列立法建议项目常务委员会可以列入立法项目库：
（一）未列入年度立法计划，且有立法必要、但立法条件暂不成熟的项目；
（二）年度立法计划未完成但仍需要修改完成的项目；
（三）向社会集中征集的立法建议，经论证有立法必要性和可行性的项目。
-/

/- 立法建议项目入库。符合三类项目之一的，常委会可以列入立法项目库。 -/
def projectEligible (inPlan necessary ready unfinished stillNeedsRevision
    solicited demonstratedNecessary demonstratedFeasible : Bool) : Bool :=
  (!inPlan && necessary && !ready) ||
    (inPlan && unfinished && stillNeedsRevision) ||
    (solicited && demonstratedNecessary && demonstratedFeasible)

theorem necessaryUnreadyProjectEligible :
    projectEligible false true false false false false false false = true := rfl

example : projectEligible true false true true true false false false = true := rfl
example : projectEligible true false true false false true true false = false := rfl

/- 原文
第四十一条　列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办公室应当在会议举行的七日前将法规案文本印发常务委员会组成人员。
常务委员会会议审议法规案，应当安排必要的时间，保证常务委员会组成人员充分发表意见。
-/

/- 常委会会议议程中的法规案。一般情形下须至少提前七日印发文本；特殊情况适用印发期限例外，仍应安排必要的审议时间。 -/
def agendaRequirementsMet (specialCase : Bool) (daysBefore : Nat)
    (sufficientDebateTime : Bool) : Bool :=
  (specialCase || decide (7 ≤ daysBefore)) && sufficientDebateTime

theorem exceptionKeepsDebateRequirement (daysBefore : Nat) :
    agendaRequirementsMet true daysBefore false = false := rfl

example : agendaRequirementsMet false 7 true = true := rfl
example : agendaRequirementsMet false 6 true = false := rfl
example : agendaRequirementsMet true 6 true = true := rfl

end LocalLaw.«山西省».«朔州市».«朔州市地方立法条例»
