import Std

/- 《山西省村民委员会选举办法》
山西省人民代表大会常务委员会 · 索引公布日 2011-07-28，施行日 2011-07-28
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
-/

namespace LocalLaw.«山西省».«本级».«山西省村民委员会选举办法»

/- 原文
第五条　村民委员会每届任期三年，届满后应当在三个月内进行换届选举。
村民委员会因特殊原因不能按时换届选举的，乡（镇）人民政府应当报县（市、区）人民政府批准，但选举工作最迟应当在上届村民委员会任期届满之日起六个月内完成。
-/

/- 换届选举完成期限。任期三年。一般应在届满后三个月内完成；因特殊原因不能按时换届的，乡镇政府应报县级政府批准，最迟期限为届满后六个月 -/
def electionTimely (monthsAfterTerm : Nat) (specialCause countyApproval : Bool) : Prop :=
  monthsAfterTerm ≤ 3 ∨
    (specialCause = true ∧ countyApproval = true ∧ monthsAfterTerm ≤ 6)

theorem lateElectionExceedsMaximum (months : Nat) (specialCause countyApproval : Bool)
    (late : 6 < months) : ¬ electionTimely months specialCause countyApproval := by
  intro timely
  rcases timely with ordinary | ⟨_, _, extension⟩
  · omega
  · omega

example : electionTimely 3 false false := by
  exact Or.inl (by decide)
example : electionTimely 6 true true := by
  exact Or.inr ⟨rfl, rfl, by decide⟩
example : ¬ electionTimely 4 true false := by
  unfold electionTimely
  decide

/- 原文
第二十三条　村民委员会成员的候选人，由本村选民直接投票提名产生。
村民委员会成员候选人的名额应当多于应选名额。主任、副主任的候选人应当分别比应选人数多一人;委员的候选人应当比应选人数多一至三人。
-/

/- 直接投票提名和候选人名额。由本村选民直接投票提名；主任、副主任候选人各比应选人数多一人，委员候选人多一至三人 -/
def nominationComplies (directVillageVote : Bool)
    (chiefSeats deputySeats memberSeats chiefCandidates deputyCandidates memberCandidates : Nat) : Prop :=
  directVillageVote = true ∧ chiefCandidates = chiefSeats + 1 ∧
    deputyCandidates = deputySeats + 1 ∧ memberSeats + 1 ≤ memberCandidates ∧
    memberCandidates ≤ memberSeats + 3

theorem nominationsExceedSeats (direct : Bool) (cs ds ms cc dc mc : Nat)
    (valid : nominationComplies direct cs ds ms cc dc mc) :
    cs < cc ∧ ds < dc ∧ ms < mc := by
  rcases valid with ⟨_, chiefs, deputies, members, _⟩
  exact ⟨by omega, by omega, by omega⟩

example : nominationComplies true 1 1 3 2 2 6 := by
  unfold nominationComplies
  decide
example : ¬ nominationComplies true 1 1 3 2 2 7 := by
  unfold nominationComplies
  decide

end LocalLaw.«山西省».«本级».«山西省村民委员会选举办法»
