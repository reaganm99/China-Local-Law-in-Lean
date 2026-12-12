import Std

/- 《新疆维吾尔自治区街道人大工作条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-06-07，施行日 2022-06-07
https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区街道人大工作条例»

/- 原文
第四条　人大街道工作委员会设主任一名，根据工作需要设副主任一名、委员若干名，主任、副主任应当有一名专职人员，由区市人大常委会主任会议提名，区市人大常委会任免。
人大街道工作委员会主任或者副主任应当为区市人大代表。
人大街道工作委员会应当配备专职工作人员。
-/

/- 工委组成。主任一名，副主任至多一名，主任或副主任中至少有一名专职人员和一名区市人大代表，另配专职工作人员。 -/
def committeeComposition (chairs deputies : Nat)
    (chairFull deputyFull chairDelegate deputyDelegate dedicatedStaff : Bool) : Bool :=
  (chairs == 1) && (deputies ≤ 1) &&
    (chairFull || (deputies == 1 && deputyFull)) &&
    (chairDelegate || (deputies == 1 && deputyDelegate)) && dedicatedStaff

theorem singleChairRequirements (chairFull deputyFull chairDelegate deputyDelegate : Bool) :
    committeeComposition 1 0 chairFull deputyFull chairDelegate deputyDelegate true =
      (chairFull && chairDelegate) := by
  simp [committeeComposition]

example : committeeComposition 1 1 true false false true true = true := by decide
example : committeeComposition 1 0 true true false true true = false := by decide

/- 原文
第十一条　人大街道工作委员会的工作经费应当纳入街道部门预算，列入区市财政预算予以保障。街道辖区内的区市人大代表活动经费，由区市人大常委会下拨，人大街道工作委员会统筹安排，专款专用。
-/

/- 预算与代表活动经费。工作经费同时纳入街道部门预算和区市财政预算。代表活动经费由区市人大常委会下拨、由工委统筹并专款专用。 -/
def fundingArrangements
    (streetBudget districtBudget standingCommitteeAllocation coordinated earmarked : Bool) : Bool :=
  streetBudget && districtBudget && standingCommitteeAllocation && coordinated && earmarked

theorem activityFundingRequirements (allocation coordinated earmarked : Bool) :
    fundingArrangements true true allocation coordinated earmarked =
      (allocation && coordinated && earmarked) := by
  simp [fundingArrangements]

example : fundingArrangements true true true true true = true := by decide
example : fundingArrangements true true true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区街道人大工作条例»
