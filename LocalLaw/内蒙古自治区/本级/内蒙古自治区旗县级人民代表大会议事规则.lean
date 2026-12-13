import Std

/- 《内蒙古自治区旗县级人民代表大会议事规则》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区旗县级人民代表大会议事规则»

/- 原文
第三十四条　人民代表大会常务委员会组成人员，旗长、副旗长，县长、副县长，市长、副市长，区长、副区长，监察委员会主任，人民法院院长，人民检察院检察长的人选，由主席团或者十人以上代表联合提名。
旗县级出席设区的市的人民代表大会代表候选人，出席自治区人民代表大会代表候选人，由各政党、各人民团体联合或者单独推荐，十人以上代表联合提名也可以推荐。
主席团提名的候选人人数，每一代表与其他代表联合提名的候选人人数，均不得超过应选名额。
-/

/- 列举职务的人选提名。主席团或者十人以上代表联合提名，主席团提名和每一代表与其他代表联合提名的人数均不得超过应选名额。 -/
inductive Nominator where
  | presidium
  | jointDelegates (count : Nat)

def nominationMeetsLimits (nominator : Nominator) (nominees seats : Nat) : Prop :=
  nominees ≤ seats ∧
    match nominator with
    | .presidium => True
    | .jointDelegates count => 10 ≤ count

theorem nominationLimits (nominator : Nominator) (nominees seats : Nat)
    (h : nominationMeetsLimits nominator nominees seats) :
    nominees ≤ seats ∧ (∀ count, nominator = .jointDelegates count → 10 ≤ count) := by
  refine ⟨h.1, ?_⟩
  intro count heq
  subst nominator
  exact h.2

example : nominationMeetsLimits (.jointDelegates 10) 2 2 := by
  unfold nominationMeetsLimits
  decide

example : ¬ nominationMeetsLimits (.jointDelegates 9) 2 2 := by
  unfold nominationMeetsLimits
  decide

example : ¬ nominationMeetsLimits .presidium 3 2 := by
  unfold nominationMeetsLimits
  decide

/- 原文
第三十六条　人民代表大会补选本级人民代表大会常务委员会组成人员，旗长、副旗长，县长、副县长，市长、副市长，区长、副区长，监察委员会主任，人民法院院长，人民检察院检察长，出席设区的市人民代表大会代表，出席自治区人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等，选举办法由本级人民代表大会决定。
-/

/- 列举补选的候选人数。候选人数可以多于应选人数，也可以与应选人数相等。 -/
def byElectionCandidateCountAllowed (candidates seats : Nat) : Prop :=
  seats < candidates ∨ candidates = seats

theorem byElectionCandidateMinimum (candidates seats : Nat) :
    byElectionCandidateCountAllowed candidates seats ↔ seats ≤ candidates := by
  constructor
  · intro h
    cases h with
    | inl h => exact Nat.le_of_lt h
    | inr h => exact Nat.le_of_eq h.symm
  · intro h
    rcases Nat.lt_or_eq_of_le h with strict | equal
    · exact Or.inl strict
    · exact Or.inr equal.symm

example : byElectionCandidateCountAllowed 2 2 := Or.inr rfl
example : byElectionCandidateCountAllowed 3 2 := Or.inl (by decide)
example : ¬ byElectionCandidateCountAllowed 1 2 := by
  unfold byElectionCandidateCountAllowed
  decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区旗县级人民代表大会议事规则»
