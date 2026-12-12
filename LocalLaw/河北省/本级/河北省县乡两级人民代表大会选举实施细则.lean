import Std

/- 《河北省县乡两级人民代表大会选举实施细则》
河北省人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-03-31
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
-/

namespace LocalLaw.«河北省».«本级».«河北省县乡两级人民代表大会选举实施细则»

/- 原文
第十五条　选区划分要本着便于选民参加选举活动和选举的组织工作，便于选民了解代表候选人和代表联系选民，便于选民监督代表的原则，可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分，应当保持村、社区在划分选区时的完整性。选区的大小，按照每一选区选举一至三名代表划分。
-/

/- 划分方式、村和社区完整性及每选区应选代表名额。可以按居住状况或生产、事业、工作单位划分，须保持村和社区完整，每选区选一至三名代表 -/
inductive DistrictBasis where
  | residence | productionUnit | publicServiceUnit | workplace | other
  deriving DecidableEq

def districtDivision (basis : DistrictBasis)
    (villagesIntact communitiesIntact : Bool) (seats : Nat) : Prop :=
  basis ≠ .other ∧ villagesIntact = true ∧ communitiesIntact = true ∧
    1 ≤ seats ∧ seats ≤ 3

theorem districtDivisionPreservesVillagesAndCommunities (basis : DistrictBasis)
    (villagesIntact communitiesIntact : Bool) (seats : Nat)
    (h : districtDivision basis villagesIntact communitiesIntact seats) :
    villagesIntact = true ∧ communitiesIntact = true :=
  ⟨h.2.1, h.2.2.1⟩

example : districtDivision .residence true true 3 := by unfold districtDivision; decide
example : ¬ districtDivision .residence true false 3 := by unfold districtDivision; decide
example : ¬ districtDivision .workplace true true 4 := by unfold districtDivision; decide

/- 原文
第三十条　县乡两级人民代表大会代表实行差额选举。正式代表候选人应多于应选代表名额的三分之一至一倍。
-/

/- 正式代表候选人数与应选代表名额的差额。有正数名额时，正式候选人数超出名额的部分须为名额的三分之一至一倍，以整数乘法检验上下限 -/
def validCandidateCount (seats candidates : Nat) : Prop :=
  0 < seats ∧ 4 * seats ≤ 3 * candidates ∧ candidates ≤ 2 * seats

theorem validCandidateCountHasPositiveBoundedSurplus (seats candidates : Nat)
    (h : validCandidateCount seats candidates) :
    seats < candidates ∧ candidates - seats ≤ seats := by
  unfold validCandidateCount at h
  omega

example : validCandidateCount 3 4 := by unfold validCandidateCount; decide
example : ¬ validCandidateCount 4 5 := by unfold validCandidateCount; decide
example : ¬ validCandidateCount 3 7 := by unfold validCandidateCount; decide

end LocalLaw.«河北省».«本级».«河北省县乡两级人民代表大会选举实施细则»
