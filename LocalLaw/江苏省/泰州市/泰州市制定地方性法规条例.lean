import Std

/- 《泰州市制定地方性法规条例》
泰州市人民代表大会 · 索引公布日 2024-04-02，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市制定地方性法规条例»

/- 原文
第三十一条　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
-/

/- 市人民代表大会审议中的撤回。列入会议议程的法规案在交付表决前由提案人申请撤回时，书面说明理由、主席团同意并向大会报告后，审议即行终止。 -/
def article31ReviewEnds (onAgenda beforeVote requested writtenReasons consent reported : Bool) : Bool :=
  onAgenda && beforeVote && requested && writtenReasons && consent && reported

theorem article31WithdrawalNeedsPresidiumConsent (onAgenda beforeVote requested writtenReasons reported : Bool) :
    article31ReviewEnds onAgenda beforeVote requested writtenReasons false reported = false := by
  simp [article31ReviewEnds]

example : article31ReviewEnds true true true true true true = true := by decide
example : article31ReviewEnds true true true true true false = false := by decide

/- 原文
第五十二条　拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会、常务委员会工作机构进一步审议或者审查。
-/

/- 市人大常委会审议后的暂缓表决。拟提请常委会会议审议通过的法规案经会议审议后仍有重大问题需要进一步研究，主任会议提出并获联组会议或者全体会议同意的，可以暂缓表决并交有关机构进一步审查。 -/
def article52MayDefer (proposedForPassage reviewed majorIssue proposal jointConsent fullConsent : Bool) : Bool :=
  proposedForPassage && reviewed && majorIssue && proposal && (jointConsent || fullConsent)

theorem article52EitherMeetingMayConsent (jointConsent fullConsent : Bool) :
    article52MayDefer true true true true jointConsent fullConsent = (jointConsent || fullConsent) := by
  rfl

example : article52MayDefer true true true true true false = true := by decide
example : article52MayDefer true true true true false true = true := by decide
example : article52MayDefer true true true true false false = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市制定地方性法规条例»
