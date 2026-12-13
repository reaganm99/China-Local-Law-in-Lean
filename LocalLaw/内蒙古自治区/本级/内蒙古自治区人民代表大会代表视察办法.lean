import Std

/- 《内蒙古自治区人民代表大会代表视察办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2010-09-21
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会代表视察办法»

/- 原文
第五条　代表视察的主要内容：
(一)宪法、法律、法规的实施和全国人民代表大会及其常务委员会、自治区人民代表大会及其常务委员会的决议、决定的执行情况；
(二)自治区国民经济和社会发展计划、财政预算的执行情况；
(三)自治区人民代表大会及其常务委员会会议议题涉及的事项；
(四)代表议案，代表建议、批评和意见的办理情况；
(五)各族人民群众普遍关心的重大问题；
(六)自治区人民代表大会及其常务委员会职权范围内的其他事项。
-/

/- 代表视察的主要内容。按条文列举的事项识别视察主要内容，其他事项须属于自治区人大及其常委会职权范围 -/
inductive InspectionTopic where
  | legalImplementation | resolutionExecution | planOrBudgetExecution
  | assemblyAgenda | proposalOrSuggestionHandling | broadPublicConcern | other

def principalInspectionTopic (topic : InspectionTopic) (withinRemit : Bool) : Bool :=
  match topic with
  | .other => withinRemit
  | _ => true

theorem otherTopicsRequireRemit (withinRemit : Bool) :
    principalInspectionTopic .broadPublicConcern withinRemit = true ∧
    (principalInspectionTopic .other withinRemit = true → withinRemit = true) := by
  exact ⟨rfl, fun h => h⟩

example : principalInspectionTopic .other true = true := rfl
example : principalInspectionTopic .other false = false := rfl

/- 原文
第七条　代表持证视察，一般应当在其工作或者居住地就近就地进行。视察的对象、时间和地点，由代表自行确定。
根据代表的要求，自治区各级人民代表大会常务委员会或者盟工作委员会可以联系安排代表持证视察。
-/

/- 代表持证视察的地点及联系安排。一般应就工作地或居住地就近就地视察，目标、时间和地点由代表自行确定，法定机关可依代表要求联系安排 -/
inductive ArrangingOffice where
  | localStandingCommittee | leagueWorkingCommittee | other

def mayArrangeInspection (requested : Bool) (office : ArrangingOffice) : Bool :=
  match office with
  | .localStandingCommittee | .leagueWorkingCommittee => requested
  | .other => false

def followsOrdinaryLocationRule (nearWork nearHome : Bool) : Bool :=
  nearWork || nearHome

def representativeMakesDecisions (object time place : Bool) : Bool :=
  object && time && place

def arrangedInspectionObservesChoice (requested : Bool) (office : ArrangingOffice)
    (object time place : Bool) : Bool :=
  mayArrangeInspection requested office && representativeMakesDecisions object time place

theorem arrangementPreservesChoice (requested : Bool) (office : ArrangingOffice)
    (object time : Bool) :
    arrangedInspectionObservesChoice requested office object time false = false := by
  simp [arrangedInspectionObservesChoice, representativeMakesDecisions]

example : arrangedInspectionObservesChoice true .leagueWorkingCommittee true true true = true ∧
    followsOrdinaryLocationRule false true = true := ⟨rfl, rfl⟩
example : mayArrangeInspection false .localStandingCommittee = false ∧
    representativeMakesDecisions true true false = false := ⟨rfl, rfl⟩

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会代表视察办法»
