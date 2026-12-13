import Std

/- 《内蒙古自治区人民代表大会代表议案处理办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-09-19，施行日 2026-09-19
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会代表议案处理办法»

/- 原文
第八条　代表议案应当有案由、案据和方案。案由应当明确清楚，案据应当充分合理，方案应当具体可行。
制定、修改地方性法规和自治条例、单行条例的议案，应当附法规草案文本或者说明立法的主要内容和法律依据。
-/

/- 第八条议案材料。议案一般材料须合格，制定或修改法规另附草案文本或说明主要内容与法律依据 -/
def proposalMaterialsMeetArticle8
    (clearCause sufficientGrounds feasiblePlan draftsOrAmends hasDraft
      explainsMainContent explainsLegalBasis : Bool) : Bool :=
  clearCause && sufficientGrounds && feasiblePlan &&
    (!draftsOrAmends || hasDraft || (explainsMainContent && explainsLegalBasis))

theorem draftingProposalWithoutDraftNeedsBothExplanations
    (clearCause sufficientGrounds feasiblePlan explainsMainContent explainsLegalBasis : Bool)
    (h : proposalMaterialsMeetArticle8 clearCause sufficientGrounds feasiblePlan
      true false explainsMainContent explainsLegalBasis = true) :
    explainsMainContent = true ∧ explainsLegalBasis = true := by
  cases explainsMainContent <;> cases explainsLegalBasis <;>
    simp_all [proposalMaterialsMeetArticle8, Bool.and_assoc]

example : proposalMaterialsMeetArticle8 true true true true false true true = true := by decide
example : proposalMaterialsMeetArticle8 true true true true false true false = false := by decide

/- 原文
第二十三条　列入会议议程的代表议案，在审议中有重大问题需要进一步研究的，由大会主席团提出，经大会全体会议决定，可以授权自治区人民代表大会常务委员会在大会闭会期间审议决定，并报自治区人民代表大会下一次会议备案或者提请自治区人民代表大会下一次会议审议。
-/

/- 第二十三条闭会期间授权。已列入议程并需进一步研究重大问题的议案，由主席团提出并经全体会议决定后可以授权闭会期间审议决定 -/
def article23DelegationAvailable
    (onAgenda majorIssueNeedsStudy presidiumProposes plenaryDecides : Bool) : Bool :=
  onAgenda && majorIssueNeedsStudy && presidiumProposes && plenaryDecides

theorem delegationRequiresBothAssemblySteps
    (a m p d : Bool) (h : article23DelegationAvailable a m p d = true) :
    p = true ∧ d = true := by
  cases p <;> cases d <;> simp_all [article23DelegationAvailable]

example : article23DelegationAvailable true true true true = true := by decide
example : article23DelegationAvailable true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会代表议案处理办法»
