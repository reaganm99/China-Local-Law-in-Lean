import Std

/- 《萍乡市立法条例》
萍乡市人民代表大会 · 索引公布日 2025-09-29，施行日 2025-09-29
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
-/

namespace LocalLaw.«江西省».«萍乡市».«萍乡市立法条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本条例。
-/

/- 地方立法活动适用范围。市人大或其常委会开展制定、修改、废止、解释地方性法规或者其他相关立法活动，适用本条例。 -/
inductive LegislativeBody where
  | congress | standingCommittee | other

inductive LegislativeActivity where
  | enactment | amendment | repeal | interpretation | related | unrelated

def legislativeScope (body : LegislativeBody) (activity : LegislativeActivity) : Bool :=
  match body, activity with
  | .other, _ => false
  | _, .unrelated => false
  | _, _ => true

theorem standingCommitteeInterpretationCovered :
    legislativeScope .standingCommittee .interpretation = true := by decide

example : legislativeScope .congress .repeal = true := by decide
example : legislativeScope .other .enactment = false := by decide

/- 原文
第四十一条　各方面提出的意见以及其他有关资料，由常务委员会法制工作机构收集整理后，分送法制委员会、有关专门委员会或者常务委员会有关工作机构，并根据需要，印发常务委员会会议。
-/

/- 意见和资料的整理、分送及印发。法制工作机构收集整理意见及有关资料后，向条文指定机构分送，并按需要印发常委会会议。 -/
def materialsDistribution (organized selectedRecipient meetingNeedsCopies : Bool) : Bool × Bool :=
  (organized && selectedRecipient, organized && meetingNeedsCopies)

theorem organizedMaterialsCirculatedWhenNeeded :
    materialsDistribution true true true = (true, true) := by decide

example : materialsDistribution true true false = (true, false) := by decide
example : materialsDistribution false true true = (false, false) := by decide

/- 原文
第六十条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
-/

/- 地方性法规解释效力。市人大常委会的地方性法规解释，与地方性法规具有同等效力。 -/
def equalForceUnderArticle60 (byStandingCommittee localRegulationInterpretation : Bool) : Bool :=
  byStandingCommittee && localRegulationInterpretation

theorem standingCommitteeInterpretationEqualForce :
    equalForceUnderArticle60 true true = true := by decide

example : equalForceUnderArticle60 true true = true := by decide
example : equalForceUnderArticle60 false true = false := by decide

/- 原文
第六十二条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定、修改和废止该法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
-/

/- 未获表决通过的法规案重新提出。交付全体会议表决未获通过且提案人认为必须制定、修改或废止的法规案，可依法定程序重新提出，由主席团或主任会议决定是否列入议程。 -/
def resubmittedBillOnAgenda
    (rejectedByPlenary proponentFindsNecessary followedProcedure agendaApproved : Bool) : Bool :=
  rejectedByPlenary && proponentFindsNecessary && followedProcedure && agendaApproved

theorem resubmissionRequiresAgendaDecision :
    resubmittedBillOnAgenda true true true false = false := by decide

example : resubmittedBillOnAgenda true true true true = true := by decide
example : resubmittedBillOnAgenda true true false true = false := by decide

end LocalLaw.«江西省».«萍乡市».«萍乡市立法条例»
