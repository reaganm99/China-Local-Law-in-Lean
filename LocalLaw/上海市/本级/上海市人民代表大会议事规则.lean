import Std

/- 《上海市人民代表大会议事规则》
上海市人民代表大会 · 索引公布日 2022-01-23，施行日 2022-01-23
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
-/

namespace LocalLaw.«上海市».«上海市人民代表大会议事规则»

/- 原文
第八条　市人民代表大会会议必须有三分之二以上的代表出席，始得举行。
-/

/- 市人民代表大会会议。出席代表达到全体代表三分之二是举行会议的必要人数条件。 -/
def hasMeetingQuorum (total attendees : Nat) : Prop :=
  2 * total ≤ 3 * attendees

theorem belowQuorum (total attendees : Nat)
    (h : 3 * attendees < 2 * total) : ¬ hasMeetingQuorum total attendees :=
  Nat.not_le_of_gt h

example : hasMeetingQuorum 300 200 := by unfold hasMeetingQuorum; decide
example : ¬ hasMeetingQuorum 300 199 := by unfold hasMeetingQuorum; decide

/- 原文
第二十九条　市人民代表大会代表十人以上联名或者一个代表团全体代表过半数同意，可以向市人民代表大会提出属于市人民代表大会职权范围内的议案，由主席团决定是否列入会议议程，或者先交有关的专门委员会或议案审查委员会审查，提出审查意见，再由主席团审议决定是否列入大会议程。
代表联名或者经代表团全体代表过半数同意提出议案，应当在市人民代表大会常务委员会作出召开市人民代表大会会议的决定之日起至主席团决定的代表议案截止时间之前提出。
-/

/- 市人大代表或代表团提出议案。职权范围内的议案须于规定期间提出，并且有十名代表联名或一个代表团全体代表过半数同意。 -/
def representativeProposalEligible (inScope inTime : Bool)
    (signatories delegationSize delegationApprovals : Nat) : Prop :=
  inScope = true ∧ inTime = true ∧
    (10 ≤ signatories ∨ delegationSize < 2 * delegationApprovals)

theorem lateProposalIneligible (inScope : Bool) (signatories size approvals : Nat) :
    ¬ representativeProposalEligible inScope false signatories size approvals := by
  intro h
  cases h.2.1

example : representativeProposalEligible true true 10 30 15 := by
  unfold representativeProposalEligible
  decide
example : representativeProposalEligible true true 0 30 16 := by
  unfold representativeProposalEligible
  decide
example : ¬ representativeProposalEligible true true 9 30 15 := by
  unfold representativeProposalEligible
  decide

end LocalLaw.«上海市».«上海市人民代表大会议事规则»
