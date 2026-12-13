import Std

/- 《乌海市养犬管理条例》
乌海市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市养犬管理条例»

/- 原文
第十条　任何单位和个人有权对违法养犬行为进行投诉举报，相关部门应当予以处理。
-/

/- 犬只管理的投诉举报及部门处理。单位和个人均可就违法养犬行为投诉或举报，相关部门应当予以处理。 -/
inductive Reporter where
  | organization
  | individual

inductive SubmissionKind where
  | complaint
  | report

def maySubmit (_ : Reporter) (concernsUnlawfulDogKeeping : Bool) : Bool :=
  concernsUnlawfulDogKeeping

def mustHandle (reporter : Reporter) (submission : Option SubmissionKind)
    (concernsUnlawfulDogKeeping isRelevantDepartment : Bool) : Bool :=
  (submission.isSome && maySubmit reporter concernsUnlawfulDogKeeping) && isRelevantDepartment

theorem reportAndComplaintBothRequireHandling
    (concernsUnlawfulDogKeeping isRelevantDepartment : Bool) :
    (mustHandle .organization (some .report) concernsUnlawfulDogKeeping isRelevantDepartment &&
      mustHandle .individual (some .complaint) concernsUnlawfulDogKeeping isRelevantDepartment) =
      (concernsUnlawfulDogKeeping && isRelevantDepartment) := by
  cases concernsUnlawfulDogKeeping <;> cases isRelevantDepartment <;> decide

example : mustHandle .individual (some .complaint) true true = true := by decide
example : mustHandle .organization none true true = false := by decide
example : mustHandle .organization (some .report) true false = false := by decide
example : mustHandle .organization (some .report) false true = false := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市养犬管理条例»


/- 《乌海市养犬管理条例》
乌海市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市养犬管理条例».Extra33

/- 原文
第三十三条　违反本条例规定的行为，《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 处罚法规适用。违反本条例行为已有相关法律法规具体处罚规定的，从其规定。 -/
def usesExistingDogPenalty (violatesLocalRules animalHealthSpecificPenalty publicSecuritySpecificPenalty
    otherRelevantSpecificPenalty : Bool) : Bool :=
  violatesLocalRules && (animalHealthSpecificPenalty || publicSecuritySpecificPenalty || otherRelevantSpecificPenalty)

theorem dogViolationExistingPenaltyIff (violatesLocalRules animalHealthSpecificPenalty
    publicSecuritySpecificPenalty otherRelevantSpecificPenalty : Bool) :
    usesExistingDogPenalty violatesLocalRules animalHealthSpecificPenalty publicSecuritySpecificPenalty
      otherRelevantSpecificPenalty = true ↔
    violatesLocalRules = true ∧ (animalHealthSpecificPenalty = true ∨ publicSecuritySpecificPenalty = true ∨
      otherRelevantSpecificPenalty = true) := by
  simp [usesExistingDogPenalty, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : usesExistingDogPenalty true false true false = true := by decide
example : usesExistingDogPenalty true false false false = false := by decide
example : usesExistingDogPenalty false true false false = false := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市养犬管理条例».Extra33
