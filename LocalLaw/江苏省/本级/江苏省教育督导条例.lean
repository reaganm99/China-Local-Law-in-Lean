import Std

/- 《江苏省教育督导条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-01-14，施行日 2022-04-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
-/

namespace LocalLaw.«江苏省».«本级».«江苏省教育督导条例»

/- 原文
第九条　县级以上地方人民政府设立总督学和副总督学。总督学由教育行政部门主要负责人担任。
县级以上地方人民政府根据教育督导工作需要，任命专职督学，聘任兼职督学。兼职督学的任期为三年，可以连续任职，连续任职不得超过三个任期。
-/

/- 兼职督学连续任职的任期约束。每个任期三年，连续任职不得超过三个任期 -/
def PartTimeTenure (termYears consecutiveTerms : Nat) : Prop :=
  termYears = 3 ∧ consecutiveTerms ≤ 3

theorem partTimeTenure_totalYearsBound (termYears consecutiveTerms : Nat)
    (h : PartTimeTenure termYears consecutiveTerms) :
    consecutiveTerms * termYears ≤ 9 := by
  obtain ⟨rfl, hCount⟩ := h
  exact Nat.mul_le_mul_right 3 hCount

example : PartTimeTenure 3 3 := by unfold PartTimeTenure; decide
example : ¬ PartTimeTenure 3 4 := by unfold PartTimeTenure; decide
example : ¬ PartTimeTenure 2 2 := by unfold PartTimeTenure; decide

/- 原文
第二十四条　教育督导机构作出的督导意见书应当包括对被督导单位的评价、存在的问题、整改要求和建议等内容。
-/

/- 督导意见书的列明内容。评价、存在的问题、整改要求和建议均是应当包括的内容 -/
def OpinionContents (evaluation problems rectification recommendation : Bool) : Bool :=
  evaluation && problems && rectification && recommendation

theorem opinionContents_impliesRecommendation
    (evaluation problems rectification recommendation : Bool)
    (h : OpinionContents evaluation problems rectification recommendation = true) :
    recommendation = true := by
  cases recommendation <;> simp_all [OpinionContents]

example : OpinionContents true true true true = true := by decide
example : OpinionContents true true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省教育督导条例»
