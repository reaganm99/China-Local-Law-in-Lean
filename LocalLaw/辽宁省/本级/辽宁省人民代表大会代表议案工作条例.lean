import Std

/- 《辽宁省人民代表大会代表议案工作条例》
辽宁省人民代表大会 · 国家库快照版本 4028abcc612777930161280d971c4e0b
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会代表议案工作条例»

/- 原文
第三条　本条例所称代表议案，是指省人民代表大会会议期间，代表十人以上联名，在规定的时间，向省人民代表大会提出的属于省人民代表大会职权范围内的议事原案。
-/

/- 代表议案定义。以会议期间、提交时限、提交对象、职权范围和十人联名为条件，预设提交的是议事原案 -/
def article3Motion (numberOfDeputies : Nat)
    (duringSession onTime submittedToCongress withinJurisdiction : Bool) : Bool :=
  decide (10 ≤ numberOfDeputies) && duringSession && onTime &&
    submittedToCongress && withinJurisdiction

theorem article3_signatureBoundary :
    article3Motion 9 true true true true = false ∧
    article3Motion 10 true true true true = true := by decide

example : article3Motion 12 true true true true = true := by decide
example : article3Motion 12 true true true false = false := by decide

/- 原文
第六条　代表联名提出议案，应当有领衔人，一事一案，使用统一印制的代表议案专用纸。
-/

/- 联名议案的提交形式。将领衔人、一事一案和统一印制专用纸作为并列条件 -/
def article6Form (hasLead usesOfficialPaper : Bool) (matterCount : Nat) : Bool :=
  hasLead && decide (matterCount = 1) && usesOfficialPaper

theorem article6_multipleMattersFail (matterCount : Nat) (multiple : 1 < matterCount) :
    article6Form true true matterCount = false := by
  have distinct : matterCount ≠ 1 := by omega
  simp [article6Form, distinct]

example : article6Form true true 1 = true := by decide
example : article6Form true false 1 = false := by decide

/- 原文
第七条　代表议案应当有案由、案据和方案。
制定地方性法规的议案，应附法规草案和法律依据。不附法规草案的，应当说明需
要规范的主要内容和法律根据。修订地方性法规的议案，应当有修订草案及其说明。
-/

/- 制定及修订地方性法规议案的材料。两类议案均须具备案由、案据和方案。制定类须有法律依据，并提供草案或在无草案时说明主要规范内容。修订类须提供修订草案及说明 -/
def article7General (reasons grounds plan : Bool) : Bool :=
  reasons && grounds && plan

def article7Enactment (reasons grounds plan legalBasis draft mainContents : Bool) : Bool :=
  article7General reasons grounds plan && legalBasis && (draft || mainContents)

def article7Revision (reasons grounds plan revisionDraft explanation : Bool) : Bool :=
  article7General reasons grounds plan && revisionDraft && explanation

theorem article7_noDraftStillNeedsLegalBasis (reasons grounds plan : Bool) :
    article7Enactment reasons grounds plan false false true = false := by
  simp [article7Enactment]

example : article7Enactment true true true true false true = true := by decide
example : article7Enactment true true true true false false = false := by decide
example : article7Revision true true true true true = true := by decide
example : article7Revision true true true true false = false := by decide

/- 原文
第十三条　列入会议议程的代表议案，在交付大会表决前，提案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止。
代表要求撤回所提议案，应当采用书面形式。
-/

/- 议案撤回要求与终止审议。列入议程的议案，表决前提案人书面要求撤回，经主席团同意，终止审议 -/
def article13EndsReview (onAgenda beforeVote writtenRequestByProposer
    presidiumConsent : Bool) : Bool :=
  onAgenda && beforeVote && writtenRequestByProposer && presidiumConsent

theorem article13_requiresPresidiumConsent
    (onAgenda beforeVote writtenRequestByProposer : Bool) :
    article13EndsReview onAgenda beforeVote writtenRequestByProposer false = false := by
  simp [article13EndsReview]

example : article13EndsReview true true true true = true := by decide
example : article13EndsReview true false true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会代表议案工作条例»
