import Std

/- 《包头市科学技术普及条例》
包头市人民代表大会常务委员会 · 索引公布日 2023-01-03，施行日 2023-01-03
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市科学技术普及条例»

/- 原文
第十条　各级各类科研机构、大中专院校，应当根据自身条件有组织地向公众开放科技园区、实验室、陈列室和其他科研场所，举办科普讲座和提供科普咨询，有条件的应当建立科普教育基地和科普示范基地。
科技工作者和教育工作者应当发挥自身优势和专长，积极参与和支持科普活动。
-/

/- 科研机构及院校建立科普基地。各级各类科研机构和大中专院校有条件时应当建立科普教育基地和科普示范基地 -/
inductive Institution where
  | researchInstitution
  | higherOrSecondarySpecializedSchool
  | other
  deriving DecidableEq

def requiredScienceBases (institution : Institution) (hasConditions : Bool) :
    Bool × Bool :=
  match institution with
  | .researchInstitution | .higherOrSecondarySpecializedSchool =>
      (hasConditions, hasConditions)
  | .other => (false, false)

theorem eligibleInstitutionsMustEstablishBothBases
    (institution : Institution) (hasConditions : Bool) :
    requiredScienceBases institution hasConditions = (true, true) ↔
      (institution = .researchInstitution ∨
        institution = .higherOrSecondarySpecializedSchool) ∧ hasConditions = true := by
  cases institution <;> cases hasConditions <;> decide

example : requiredScienceBases .researchInstitution true = (true, true) := by decide
example : requiredScienceBases .higherOrSecondarySpecializedSchool false = (false, false) := by decide
example : requiredScienceBases .other true ≠ (true, true) := by decide

/- 原文
第二十四条　科普经费和社会组织、个人资助科普事业的财物，必须用于科普事业，任何单位或者个人不得挤占、截留、挪用。
-/

/- 科普经费与资助财物的用途。科普经费及社会组织或个人资助科普事业的财物须用于科普事业，并禁止挤占、截留、挪用 -/
inductive ResourceSource where
  | scienceFunding
  | organizationDonation
  | individualDonation
  deriving DecidableEq

def scienceResourceUseAllowed (_source : ResourceSource)
    (usedForScience encroached withheld diverted : Bool) : Bool :=
  usedForScience && !encroached && !withheld && !diverted

theorem protectedResourcesRequireProperUse (source : ResourceSource)
    (usedForScience encroached withheld diverted : Bool) :
    scienceResourceUseAllowed source usedForScience encroached withheld diverted = true ↔
      usedForScience = true ∧ encroached = false ∧ withheld = false ∧ diverted = false := by
  unfold scienceResourceUseAllowed
  cases usedForScience <;> cases encroached <;> cases withheld <;> cases diverted <;> decide

example : scienceResourceUseAllowed .scienceFunding true false false false = true := by decide
example : scienceResourceUseAllowed .organizationDonation true false true false = false := by decide
example : scienceResourceUseAllowed .individualDonation false false false false = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市科学技术普及条例»
