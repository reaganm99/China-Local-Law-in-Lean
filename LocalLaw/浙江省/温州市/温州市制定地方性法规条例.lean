import Std

/- 《温州市制定地方性法规条例》
温州市人民代表大会 · 索引公布日 2016-04-19
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
-/

namespace LocalLaw.«浙江省».«温州市».«温州市制定地方性法规条例»

/- 原文
第三十条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经常务委员会主任会议决定，可以经过一次常务委员会会议审议后交付表决。
实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于法规草案审议结果的报告，由分组会议进行审议；提案人为法制委员会的，不再听取法规草案审议结果的报告。
-/

/- 地方性法规案一次审议及会议报告。调整事项较为单一或仅部分修改、各方面意见比较一致且经主任会议决定时，可以一次审议后交付表决。一次审议中，依法制委员会是否为提案人确定是否另听取审议结果报告。 -/
def canVoteAfterOneReview (singleSubject partialRevision generalAgreement directorsDecision : Bool) : Bool :=
  (singleSubject || partialRevision) && generalAgreement && directorsDecision

def hearReviewResultsAtSingleReview (legalCommitteeProposed : Bool) : Bool :=
  !legalCommitteeProposed

theorem single_review_requires_directors_decision (singleSubject partialRevision generalAgreement : Bool) :
    canVoteAfterOneReview singleSubject partialRevision generalAgreement false = false := by
  simp [canVoteAfterOneReview]

example : canVoteAfterOneReview false true true true = true := by decide
example : canVoteAfterOneReview true false false true = false := by decide
example : hearReviewResultsAtSingleReview true = false := by decide
example : hearReviewResultsAtSingleReview false = true := by decide

/- 原文
第四十五条　地方性法规被废止的，除由其他地方性法规规定废止该法规的以外，由市人民代表大会常务委员会发布公告予以公布。
地方性法规被修改的，应当公布新的法规文本。
-/

/- 地方性法规废止公告及修改后文本公布。废止一般由市人大常委会公告；由其他地方性法规规定废止时适用例外。修改后应公布新的法规文本。 -/
def repealAnnouncementRequired (repealed repealedByOtherLaw : Bool) : Bool :=
  repealed && !repealedByOtherLaw

def revisedTextPublicationRequired (amended : Bool) : Bool := amended

theorem repeal_exception_preserves_publication_rule :
    repealAnnouncementRequired true true = false ∧ revisedTextPublicationRequired true = true := by
  decide

example : repealAnnouncementRequired true false = true := by decide
example : repealAnnouncementRequired true true = false := by decide
example : revisedTextPublicationRequired false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市制定地方性法规条例»
