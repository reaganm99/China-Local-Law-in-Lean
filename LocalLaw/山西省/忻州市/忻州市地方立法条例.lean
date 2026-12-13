import Std

/- 《忻州市地方立法条例》
忻州市人民代表大会 · 索引公布日 2024-08-06，施行日 2024-08-06
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市地方立法条例»

/- 原文
第四十二条　法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究。
-/

/- 暂不交付表决的条件。经两次常委会会议审议仍有重大问题需要研究的，经主任会议提出及全体会议同意后可以暂不交付表决 -/
def art42MayDeferVote (twoReviews majorIssuesRemain directorsProposed plenaryAgreed : Bool) : Bool :=
  twoReviews && majorIssuesRemain && directorsProposed && plenaryAgreed

theorem deferralRequiresPlenaryApproval (twoReviews majorIssuesRemain directorsProposed : Bool) :
    art42MayDeferVote twoReviews majorIssuesRemain directorsProposed false = false := by
  simp [art42MayDeferVote]

example : art42MayDeferVote true true true true = true := by decide
example : art42MayDeferVote true true true false = false := by decide
example : art42MayDeferVote false true true true = false := by decide

/- 原文
第五十条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在忻州人大网等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。
-/

/- 法规草案公开征求意见义务。列入常委会会议议程的法规草案在首次审议并修改后应当通过媒体公布征求意见，主任会议决定不公布的除外 -/
def art50MustPublishForComment (onAgenda firstReviewComplete revisedAfterReview
    directorsDecidedAgainstPublication : Bool) : Bool :=
  onAgenda && firstReviewComplete && revisedAfterReview && !directorsDecidedAgainstPublication

theorem agendaDraftRequiresPublicCommentAfterRevision :
    art50MustPublishForComment true true true false = true := by decide

example : art50MustPublishForComment true true true false = true := by decide
example : art50MustPublishForComment true true true true = false := by decide
example : art50MustPublishForComment true true false false = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市地方立法条例»


/- 《忻州市地方立法条例》
忻州市人民代表大会 · 索引公布日 2024-08-06，施行日 2024-08-06
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市地方立法条例».Extra32

/- 原文
第三十二条　经市人民代表大会全体会议表决未获通过的法规，如果提案人认为必须制定该法规，应当按照本章规定的程序重新提出。
-/

/- 大会全体会议未通过后的重新提出义务。全体会议未通过且提案人仍认为必须制定时，应按本章程序重新提出。 -/
def mustResubmitUnderCongressChapter (passed proposerDeemsNecessary : Bool) : Bool :=
  !passed && proposerDeemsNecessary

theorem rejectedCongressDraftMustBeResubmitted :
    mustResubmitUnderCongressChapter false true = true := rfl

example : mustResubmitUnderCongressChapter true true = false := rfl
example : mustResubmitUnderCongressChapter false false = false := rfl

/- 原文
第五十八条　经常务委员会全体会议表决未获通过的法规，如果提案人认为必须制定该法规，可以按照本章规定的程序重新提出。
-/

/- 常委会全体会议未通过后的重新提出权限。全体会议未通过且提案人仍认为必须制定时，可以按本章程序重新提出。 -/
def mayResubmitUnderCommitteeChapter (passed proposerDeemsNecessary : Bool) : Bool :=
  !passed && proposerDeemsNecessary

theorem rejectedCommitteeDraftMayBeResubmitted :
    mayResubmitUnderCommitteeChapter false true = true := rfl

example : mayResubmitUnderCommitteeChapter false false = false := rfl
example : mayResubmitUnderCommitteeChapter true true = false := rfl

end LocalLaw.«山西省».«忻州市».«忻州市地方立法条例».Extra32
