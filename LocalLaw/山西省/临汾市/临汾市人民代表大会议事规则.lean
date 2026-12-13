import Std

/- 《临汾市人民代表大会议事规则》
临汾市人民代表大会 · 索引公布日 2024-06-13，施行日 2024-06-13
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市人民代表大会议事规则»

/- 原文
第四十条　国民经济和社会发展计划、市级预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。
-/

/- 已获市人民代表大会批准的计划、预算在执行中的部分调整。执行中必须作部分调整时，市人民政府应将方案提请市人民代表大会常务委员会审查和批准。 -/
def requiresAdjustmentSubmission (approved executing necessaryPartialChange : Bool) : Prop :=
  approved = true ∧ executing = true ∧ necessaryPartialChange = true

theorem requiresAdjustmentSubmission_iff (approved executing necessaryPartialChange : Bool) :
    requiresAdjustmentSubmission approved executing necessaryPartialChange ↔
      approved = true ∧ executing = true ∧ necessaryPartialChange = true :=
  Iff.rfl

example : requiresAdjustmentSubmission true true true := by
  unfold requiresAdjustmentSubmission
  decide

example : ¬ requiresAdjustmentSubmission true false true := by
  unfold requiresAdjustmentSubmission
  decide

/- 原文
第四十六条　市人民代表大会补选市人民代表大会常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，省人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等。
-/

/- 第四十六条所列职务或代表的补选候选人数。补选候选人数可以等于或多于应选人数。 -/
def permittedCandidateCount (candidates seats : Nat) : Prop :=
  candidates = seats ∨ seats < candidates

theorem permittedCandidateCount_iff (candidates seats : Nat) :
    permittedCandidateCount candidates seats ↔ seats ≤ candidates := by
  constructor
  · intro h
    rcases h with h | h
    · exact Nat.le_of_eq h.symm
    · exact Nat.le_of_lt h
  · intro h
    rcases Nat.lt_or_eq_of_le h with h | h
    · exact Or.inr h
    · exact Or.inl h.symm

example : permittedCandidateCount 2 2 := by
  unfold permittedCandidateCount
  decide

example : permittedCandidateCount 3 2 := by
  unfold permittedCandidateCount
  decide

example : ¬ permittedCandidateCount 1 2 := by
  unfold permittedCandidateCount
  decide

end LocalLaw.«山西省».«临汾市».«临汾市人民代表大会议事规则»


/- 《临汾市人民代表大会议事规则》
临汾市人民代表大会 · 索引公布日 2024-06-13，施行日 2024-06-13
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市人民代表大会议事规则».Extra1

/- 原文
第一条　为了保障和规范市人民代表大会依法行使职权，根据宪法、地方各级人民代表大会和地方各级人民政府组织法等法律规定，结合本市实践，制定本规则。
-/

/- 制定目的和依据。保障及规范市人大依法行使职权，依据包括宪法和地方组织法，并结合本市实践。 -/
inductive Basis where
  | constitution | localOrganizationLaw | otherLaw | localPractice
  deriving DecidableEq

def statedSource (basis : Basis) : Bool :=
  basis == .constitution || basis == .localOrganizationLaw || basis == .localPractice

theorem statedBasisIncludesNamedLaws :
    statedSource .constitution = true ∧ statedSource .localOrganizationLaw = true := by
  decide

example : statedSource .localPractice = true := by decide
example : statedSource .otherLaw = false := by decide

/- 原文
第十六条　市人民代表大会主席团成员在代表中产生。
除每届代表大会第一次会议外，市人民政府组成人员、市监察委员会、市中级人民法院和市人民检察院负责人一般不担任主席团成员职务。
-/

/- 主席团人选。成员从代表中产生。每届第一次会议以外，列举职务人员一般不担任。 -/
inductive PresidiumStatus where
  | notRepresentative | ordinarilyExcluded | withinOrdinaryPool
  deriving DecidableEq

def presidiumStatus (representative firstMeeting listedOffice : Bool) : PresidiumStatus :=
  if !representative then .notRepresentative
  else if !firstMeeting && listedOffice then .ordinarilyExcluded
  else .withinOrdinaryPool

theorem firstMeetingLiftsOrdinaryRoleRestriction :
    presidiumStatus true true true = .withinOrdinaryPool := by decide

example : presidiumStatus true false true = .ordinarilyExcluded := by decide
example : presidiumStatus false true false = .notRepresentative := by decide

end LocalLaw.«山西省».«临汾市».«临汾市人民代表大会议事规则».Extra1
