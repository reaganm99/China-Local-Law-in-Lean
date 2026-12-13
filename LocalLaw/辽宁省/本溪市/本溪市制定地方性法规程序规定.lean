import Std

/- 《本溪市制定地方性法规程序规定》
本溪市人民代表大会 · 国家库快照版本 4028abcc6127779301612801648d42de
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市制定地方性法规程序规定»

/- 原文
第二十一条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，进行初步审议。
常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，对法规草案修改稿进行审议。
-/

/- 常委会会议前两次审议。全体会议第一次听取提案人说明并初审，第二次听取法制委员会审议结果报告并审议修改稿。 -/
inductive ReadingStage where
  | first | second
  deriving DecidableEq

inductive PlenaryStep where
  | sponsorExplanation | preliminaryReview
  | legalCommitteeResultsReport | revisedDraftReview
  deriving DecidableEq

def plenarySteps : ReadingStage → List PlenaryStep
  | .first => [.sponsorExplanation, .preliminaryReview]
  | .second => [.legalCommitteeResultsReport, .revisedDraftReview]

theorem firstExplanationSecondRevisedDraft :
    PlenaryStep.sponsorExplanation ∈ plenarySteps .first ∧
    PlenaryStep.revisedDraftReview ∈ plenarySteps .second := by decide

example : PlenaryStep.legalCommitteeResultsReport ∈ plenarySteps .second := by decide
example : PlenaryStep.sponsorExplanation ∉ plenarySteps .second := by decide

/- 原文
第三十八条　在常务委员会公报上刊登的地方性法规文本为标准文本。
-/

/- 地方性法规文本。在常务委员会公报刊登的地方性法规文本属于标准文本。 -/
inductive PublicationVenue where
  | standingCommitteeBulletin | other
  deriving DecidableEq

def qualifiesAsStandardText (isLocalRegulation : Bool) (venue : PublicationVenue) : Bool :=
  isLocalRegulation && decide (venue = .standingCommitteeBulletin)

theorem bulletinTextQualifiesAsStandard :
    qualifiesAsStandardText true .standingCommitteeBulletin = true := rfl

example : qualifiesAsStandardText true .standingCommitteeBulletin = true := rfl
example : qualifiesAsStandardText true .other = false := rfl
example : qualifiesAsStandardText false .standingCommitteeBulletin = false := rfl

end LocalLaw.«辽宁省».«本溪市».«本溪市制定地方性法规程序规定»
