import Std

/- 《常州市制定地方性法规条例》
常州市人民代表大会 · 索引公布日 2024-04-10，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
-/

namespace LocalLaw.«江苏省».«常州市».«常州市制定地方性法规条例»

/- 原文
第二十八条　常务委员会决定提请市人民代表大会会议审议的地方性法规案，常务委员会办公室应当在会议举行的十日前将法规草案发给代表，并可以适时组织代表研读讨论，征求代表的意见。
-/

/- 提请大会审议的草案发送期限。以会前天数记录常务委员会办公室向代表发送草案的时间，适用于常务委员会决定提请大会审议的法规案。 -/
def draftDeadlineSatisfied (referredByStandingCommittee : Bool)
    (daysBeforeMeeting : Nat) : Prop :=
  referredByStandingCommittee = true → 10 ≤ daysBeforeMeeting

theorem nine_days_misses_draft_deadline : ¬ draftDeadlineSatisfied true 9 := by
  unfold draftDeadlineSatisfied
  decide

example : draftDeadlineSatisfied true 10 := by
  unfold draftDeadlineSatisfied
  decide

example : ¬ draftDeadlineSatisfied true 8 := by
  unfold draftDeadlineSatisfied
  decide

/- 原文
第五十七条　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年，或者因暂不付表决满一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；必要时，主任会议也可以决定延期审议。
-/

/- 主任会议决定终止审议的两类事由。以是否列入常务委员会会议审议、分歧搁置或暂不付表决的完整年数，以及暂不付表决后有无再次列入会议议程审议，刻画终止审议的授权条件。 -/
def mayTerminateDeliberation (onAgenda reconsidered : Bool)
    (yearsShelvedForMajorDisagreement yearsDeferredWithoutVote : Nat) : Prop :=
  onAgenda = true ∧
    (1 ≤ yearsShelvedForMajorDisagreement ∨
      (1 ≤ yearsDeferredWithoutVote ∧ reconsidered = false))

theorem relisting_blocks_vote_deferral_ground (yearsDeferred : Nat) :
    ¬ mayTerminateDeliberation true true 0 yearsDeferred := by
  simp [mayTerminateDeliberation]

example : mayTerminateDeliberation true false 0 1 := by
  unfold mayTerminateDeliberation
  decide

example : ¬ mayTerminateDeliberation true false 0 0 := by
  unfold mayTerminateDeliberation
  decide

end LocalLaw.«江苏省».«常州市».«常州市制定地方性法规条例»
