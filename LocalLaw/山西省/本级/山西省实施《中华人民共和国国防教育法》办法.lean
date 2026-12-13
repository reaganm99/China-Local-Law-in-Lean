import Std

/- 《山西省实施《中华人民共和国国防教育法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2008-07-31
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国国防教育法》办法»

/- 原文
第六条　省和设区的市的广播电台、电视台、综合性日报、政府网站应当开设节目或者栏目，宣传国防教育，并不得收取任何费用。
-/

/- 省和设区的市所列媒体。所列媒体须以节目或栏目宣传国防教育，且不得收费。 -/
def publicityCompliant (hasProgramme hasColumn : Bool) (charge : Nat) : Prop :=
  (hasProgramme = true ∨ hasColumn = true) ∧ charge = 0

theorem publicityRequirements (hasProgramme hasColumn : Bool) (charge : Nat)
    (h : publicityCompliant hasProgramme hasColumn charge) :
    charge = 0 ∧ (hasProgramme = false → hasColumn = true) := by
  refine ⟨h.2, ?_⟩
  intro absent
  rcases h.1 with present | column
  · simp [absent] at present
  · exact column

example : publicityCompliant false true 0 := by unfold publicityCompliant; decide
example : ¬ publicityCompliant true false 1 := by unfold publicityCompliant; decide

/- 原文
第二十一条　国防教育教员分为专职教员和兼职教员。
国防教育教员应当从能够胜任国防教育工作的人员中选任，其中，专职教员还应当具备教师资格。
-/

/- 国防教育教员选任条件。专职、兼职教员均须胜任相关教育工作，专职另须具备教师资格。 -/
def instructorEligible (canPerform fullTime hasTeacherCredential : Bool) : Bool :=
  canPerform && (!fullTime || hasTeacherCredential)

theorem eligibilityWithoutCredential (canPerform fullTime : Bool) :
    instructorEligible canPerform fullTime false = true ↔
      canPerform = true ∧ fullTime = false := by
  cases canPerform <;> cases fullTime <;> decide

example : instructorEligible true false false = true := by decide
example : instructorEligible true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国国防教育法》办法»
