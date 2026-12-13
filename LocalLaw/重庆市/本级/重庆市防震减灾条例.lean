import Std

/- 《重庆市防震减灾条例》
重庆市人民代表大会常务委员会 · 索引公布日 2010-10-12，施行日 2011-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
-/

namespace LocalLaw.«重庆市».«本级».«重庆市防震减灾条例»

/- 原文
第五条　市、区县（自治县）人民政府地震工作主管部门和发展改革、财政、城乡建设、交通、公安、民政、国土、规划、水利、教育、卫生等部门，按照职责分工，各负其责，密切配合，共同做好防震减灾工作。
-/

/- 防震减灾部门协作。市区县地震主管部门及相关部门依分工担责、密切配合。 -/
def earthquakeInteragencyResponsibilities (cityAndCountyCovered earthquakeAuthorityParticipates relatedDepartmentsParticipate actsWithinAssignedDuties coordinatesClosely : Bool) : Bool :=
  cityAndCountyCovered && earthquakeAuthorityParticipates && relatedDepartmentsParticipate && actsWithinAssignedDuties && coordinatesClosely

theorem earthquakeInteragencyResponsibilitiesIff (cityAndCountyCovered earthquakeAuthorityParticipates relatedDepartmentsParticipate actsWithinAssignedDuties coordinatesClosely : Bool) :
    earthquakeInteragencyResponsibilities cityAndCountyCovered earthquakeAuthorityParticipates relatedDepartmentsParticipate actsWithinAssignedDuties coordinatesClosely = true ↔ cityAndCountyCovered = true ∧ earthquakeAuthorityParticipates = true ∧ relatedDepartmentsParticipate = true ∧ actsWithinAssignedDuties = true ∧ coordinatesClosely = true := by
  simp [earthquakeInteragencyResponsibilities, Bool.and_eq_true, and_assoc]

example : earthquakeInteragencyResponsibilities true true true true true = true := by decide
example : earthquakeInteragencyResponsibilities false true true true true = false := by decide
example : earthquakeInteragencyResponsibilities true false true true true = false := by decide
example : earthquakeInteragencyResponsibilities true true false true true = false := by decide
example : earthquakeInteragencyResponsibilities true true true false true = false := by decide
example : earthquakeInteragencyResponsibilities true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市防震减灾条例»
