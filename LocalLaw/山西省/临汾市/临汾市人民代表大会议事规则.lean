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
