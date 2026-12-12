import Std

/-!
《淄博市居家养老服务条例》 · 2024年12月20日通过，2025年1月18日山东省人大常委会批准，2025年1月21日公布
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f

第13条　区县人民政府应按镇、街道分别配置至少一处综合性养老服务设施，带动周边村（社区）居家养老服务发展。

输入列表逐项记录同一区县各镇、街道的综合性养老服务设施数量，每个镇、街道各对应一项。
模型覆盖逐单位配置的最低数量，设施资格及对周边村（社区）的带动作用由外部核定。
-/

namespace LocalLaw.«山东省».«淄博市».«居家养老服务»

/- 原文 · 第十三条（全文）
第十三条　区县人民政府应当以镇、街道为单位，至少配置一处综合性养老服务设施，辐射带动周边村（社区）居家养老服务发展。
-/
def meetsMinimumFacilityCoverage (unitFacilityCounts : List Nat) : Prop :=
  ∀ count ∈ unitFacilityCounts, 1 ≤ count

theorem unserved_unit_precludes_minimum_coverage (unitFacilityCounts : List Nat)
    (unserved : 0 ∈ unitFacilityCounts) : ¬ meetsMinimumFacilityCoverage unitFacilityCounts := by
  intro meets
  exact (by decide : ¬ (1 ≤ 0)) (meets 0 unserved)

example : meetsMinimumFacilityCoverage [1, 2] := by
  intro count member
  simp at member
  rcases member with rfl | rfl <;> decide

example : ¬ meetsMinimumFacilityCoverage [5, 0, 2] := by
  apply unserved_unit_precludes_minimum_coverage
  simp

end LocalLaw.«山东省».«淄博市».«居家养老服务»
