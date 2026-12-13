import Std

/- 《眉山市地方立法条例》
眉山市人民代表大会 · 索引公布日 2016-04-08
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市地方立法条例»

/- 原文
第六十条　市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构根据第五十九条规定，向制定机关提出审查意见、研究意见，制定机关按照所提意见对其发布的规章进行修改或者废止的，审查终止。
-/

/- 审查终止。制定机关依审查或研究意见修改或废止规章时终止审查 -/
def reviewEnds (opinionIssued amendmentFollows repealFollows : Bool) : Bool :=
  opinionIssued && (amendmentFollows || repealFollows)

theorem opinionBasedRepealEndsReview (amended : Bool) :
    reviewEnds true amended true = true := by cases amended <;> decide

example : reviewEnds true true false = true := by decide
example : reviewEnds true false false = false := by decide

/- 原文
第六十一条　市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构经审查、研究认为市人民政府发布的规章同宪法、法律、法规相抵触而制定机关不予修改的，应当提出予以撤销的议案或建议，由主任会议决定提请常务委员会会议审议。
-/

/- 撤销议案或建议。审查认定抵触且制定机关不予修改时应提出撤销议案或建议，由主任会议决定是否提请审议 -/
def mustProposeRevocation (conflictFound issuerAmends : Bool) : Bool :=
  conflictFound && !issuerAmends

def revocationReferred (proposalSubmitted directorsDecideToRefer : Bool) : Bool :=
  proposalSubmitted && directorsDecideToRefer

theorem conflictRequiredForRevocationProposal (amends : Bool) :
    mustProposeRevocation false amends = false := by cases amends <;> decide

example : mustProposeRevocation true false = true := by decide
example : mustProposeRevocation true true = false := by decide
example : revocationReferred true true = true := by decide
example : revocationReferred true false = false := by decide

/- 原文
第六十二条　市人民代表大会有关的专门委员会和常务委员会工作机构应当按照规定要求，将审查、研究情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，并可以向社会公开。
7.  附 则
-/

/- 审查反馈与公开。依规定向审查建议提出者反馈，公开可选 -/
def feedbackSatisfied (submittedSuggestion receivedFeedback : Bool) : Bool :=
  !submittedSuggestion || receivedFeedback

def reviewDisclosure (submittedSuggestion receivedFeedback choosePublicDisclosure : Bool) :
    Bool × Bool :=
  (feedbackSatisfied submittedSuggestion receivedFeedback, choosePublicDisclosure)

theorem feedbackIndependentOfPublication (disclose : Bool) :
    (reviewDisclosure true true disclose).1 = true := by rfl

example : reviewDisclosure true true false = (true, false) := by decide
example : reviewDisclosure true false true = (false, true) := by decide

/- 原文
第六十五条　本条例自公布之日起施行。
-/

/- 施行起点。按本地档案所记2016年4月8日公布，采用年月日数值编码核验施行起点 -/
def reachedCommencement (day : Nat) : Bool := decide (20160408 ≤ day)

theorem publicationBoundary :
    reachedCommencement 20160407 = false ∧ reachedCommencement 20160408 = true := by decide

example : reachedCommencement 20160408 = true := by decide
example : reachedCommencement 20160407 = false := by decide

end LocalLaw.«四川省».«眉山市».«眉山市地方立法条例»
