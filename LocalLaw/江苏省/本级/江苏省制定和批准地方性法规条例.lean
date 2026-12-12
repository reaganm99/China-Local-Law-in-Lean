import Std

/- 《江苏省制定和批准地方性法规条例》
江苏省人民代表大会 · 索引公布日 2024-01-26，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
-/

namespace LocalLaw.«江苏省».«本级».«江苏省制定和批准地方性法规条例»

/- 原文
第二十六条　省人民代表大会代表十人以上联名，可以向省人民代表大会提出地方性法规案，由主席团决定是否列入会议议程，或者先交有关专门委员会审议、提出是否列入会议议程的意见，再决定是否列入会议议程。
专门委员会审议时，可以邀请提案人列席会议，发表意见；根据需要，可以要求有关机关、组织派有关负责人说明情况。
-/

/- 省人大代表联名提出地方性法规案。省人大代表联名人数至少十人时可提出法规案；是否列入议程仍由主席团决定。 -/
def meetsJointProposalThreshold (delegateCount : Nat) : Prop :=
  10 ≤ delegateCount

theorem tenDelegatesMeetJointProposalThreshold : meetsJointProposalThreshold 10 := by
  unfold meetsJointProposalThreshold
  decide

example : meetsJointProposalThreshold 12 := by
  unfold meetsJointProposalThreshold
  decide

example : ¬ meetsJointProposalThreshold 9 := by
  unfold meetsJointProposalThreshold
  decide

/- 原文
第五十九条　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；必要时，主任会议也可以决定延期审议。
-/

/- 常委会审议的地方性法规案终止审议条件。重大问题存在较大分歧且搁置满一年，或因暂不付表决经过一年仍未再次列入会议议程时，主任会议可以决定终止审议。按已满年数计算。 -/
def mayTerminateReview
    (shelvedForMajorDisagreement voteDeferred relisted : Bool)
    (elapsedYears : Nat) : Prop :=
  1 ≤ elapsedYears ∧
    (shelvedForMajorDisagreement = true ∨ (voteDeferred = true ∧ relisted = false))

theorem unlistedDeferredVoteAllowsTermination :
    mayTerminateReview false true false 1 := by
  unfold mayTerminateReview
  decide

example : mayTerminateReview true false false 1 := by
  unfold mayTerminateReview
  decide

example : ¬ mayTerminateReview true false false 0 := by
  unfold mayTerminateReview
  decide

example : ¬ mayTerminateReview false true true 1 := by
  unfold mayTerminateReview
  decide

end LocalLaw.«江苏省».«本级».«江苏省制定和批准地方性法规条例»
