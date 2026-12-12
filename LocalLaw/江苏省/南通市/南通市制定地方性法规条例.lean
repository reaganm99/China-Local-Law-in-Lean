import Std

/- 《南通市制定地方性法规条例》
南通市人民代表大会 · 索引公布日 2024-04-03，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
-/

namespace LocalLaw.«江苏省».«南通市».«南通市制定地方性法规条例»

/- 原文
第二十一条　市人民代表大会代表十人以上联名，可以向市人民代表大会提出地方性法规案，由主席团决定是否列入会议议程，或者先交有关专门委员会审议、提出是否列入会议议程的意见，再决定是否列入会议议程。
-/

/- 联名提案。市人大代表达到十人联名门槛时可以提出法规案。 -/
def meetsJointProposalThreshold (representatives : Nat) : Prop :=
  10 ≤ representatives

theorem jointProposalThreshold (n extra : Nat) (h : meetsJointProposalThreshold n) :
    meetsJointProposalThreshold (n + extra) := by
  unfold meetsJointProposalThreshold at *
  exact Nat.le_trans h (Nat.le_add_right n extra)

example : meetsJointProposalThreshold 10 := by unfold meetsJointProposalThreshold; decide
example : ¬ meetsJointProposalThreshold 9 := by unfold meetsJointProposalThreshold; decide

/- 原文
第四十九条　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；必要时，主任会议也可以决定延期审议。
-/

/- 主任会议可以决定终止审议的事由。因重大问题意见分歧搁置审议满一年，或者暂不付表决满一年仍未再列入议程，构成终止审议事由。 -/
def mayDecideToEndReview (onStandingCommitteeAgenda : Bool)
    (shelvedForMajorDisagreementMonths deferredWithoutVoteMonths : Option Nat)
    (relistedForReview : Bool) : Bool :=
  onStandingCommitteeAgenda &&
    (shelvedForMajorDisagreementMonths.any (fun months => 12 ≤ months) ||
      (deferredWithoutVoteMonths.any (fun months => 12 ≤ months) && !relistedForReview))

theorem relistedBillLacksDeferredGround (months : Nat) :
    mayDecideToEndReview true none (some months) true = false := by
  simp [mayDecideToEndReview]

example : mayDecideToEndReview true (some 12) none false = true := by decide
example : mayDecideToEndReview true none (some 12) false = true := by decide
example : mayDecideToEndReview true none (some 11) false = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市制定地方性法规条例»
