import Std

/- 《新疆塔城重点开发开放试验区条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-12-06，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆塔城重点开发开放试验区条例»

/- 原文
第二十条　经批准的详细规划及相关专项规划应当严格执行，未经法定程序不得擅自更改。确需更改的，应当依照规划编制程序报原批准机关批准。
-/

/- 已批准规划的更改。确需更改已批准详细规划或相关专项规划的，应履行规划编制程序并报原批准机关批准。 -/
def approvedPlanChangeFits
    (approvedPlan necessaryChange followedPreparation originalApproval : Bool) : Bool :=
  approvedPlan && necessaryChange && followedPreparation && originalApproval

theorem approval_does_not_replace_procedure (approvedPlan necessaryChange : Bool) :
    approvedPlanChangeFits approvedPlan necessaryChange false true = false := by
  cases approvedPlan <;> cases necessaryChange <;> rfl

example : approvedPlanChangeFits true true true true = true := rfl
example : approvedPlanChangeFits true true true false = false := rfl

/- 原文
第四十八条　除国家和自治区规定外，不得设置对试验区的考核、检查和评比项目。对依照国家和自治区规定开展的考核、检查和评比，应当简化程序、减少频次。
-/

/- 对试验区的考核检查评比。无国家或自治区规定不得设置考核、检查和评比项目；依规定开展的应简化程序、减少频次。 -/
def hasAssessmentBasis (nationalRule regionalRule : Bool) : Bool :=
  nationalRule || regionalRule

def assessmentDuties (nationalRule regionalRule conducted : Bool) : Bool × Bool :=
  let governed := hasAssessmentBasis nationalRule regionalRule && conducted
  (governed, governed)

theorem either_basis_triggers_both_duties (nationalRule regionalRule : Bool)
    (basis : nationalRule = true ∨ regionalRule = true) :
    assessmentDuties nationalRule regionalRule true = (true, true) := by
  rcases basis with h | h
  · simp [assessmentDuties, hasAssessmentBasis, h]
  · simp [assessmentDuties, hasAssessmentBasis, h]

example : assessmentDuties false true true = (true, true) := rfl
example : assessmentDuties false false true = (false, false) := rfl
example : assessmentDuties true false false = (false, false) := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆塔城重点开发开放试验区条例»
