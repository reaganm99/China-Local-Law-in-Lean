import Std

/- 《山西省专利实施和保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-09-28，施行日 2024-09-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
-/

namespace LocalLaw.«山西省».«本级».«山西省专利实施和保护条例»

/- 原文
第十九条　专利应当作为专业技术人员职称评审的依据之一。
-/

/- 职称评审。专利列为专业技术人员职称评审的依据之一。 -/
def professionalReviewComplies (professionalReview : Bool) (criteria : List String) : Bool :=
  !professionalReview || criteria.contains "专利"

theorem review_without_patents_fails (criteria : List String)
    (h : criteria.contains "专利" = false) :
    professionalReviewComplies true criteria = false := by
  exact h

example : professionalReviewComplies true ["专利", "业绩"] = true := by decide
example : professionalReviewComplies true ["业绩"] = false := by decide

/- 原文
第二十八条　专利行政主管部门处理专利侵权纠纷案件，应当有三名以上持有行政执法证件的人员。
-/

/- 专利行政处理人员数量。专利行政主管部门处理专利侵权纠纷案件，至少三名人员持有行政执法证件。 -/
def staffingMeetsMinimum (certificates : List Bool) : Bool :=
  decide ((certificates.filter id).length ≥ 3)

theorem uncertified_person_does_not_change_minimum (certificates : List Bool) :
    staffingMeetsMinimum (false :: certificates) = staffingMeetsMinimum certificates := by
  simp [staffingMeetsMinimum]

example : staffingMeetsMinimum [true, true, true] = true := by decide
example : staffingMeetsMinimum [true, true, false] = false := by decide

end LocalLaw.«山西省».«本级».«山西省专利实施和保护条例»
