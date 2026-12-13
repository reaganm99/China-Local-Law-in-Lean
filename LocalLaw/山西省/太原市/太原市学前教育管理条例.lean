import Std

/- 《太原市学前教育管理条例》
太原市人民代表大会常务委员会 · 施行日 2004-11-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
-/

namespace LocalLaw.«山西省».«太原市».«太原市学前教育管理条例»

/- 原文
第二十七条　学前教育机构的负责人除具备幼儿教师的条件外，还应当具有相应的组织管理能力。
-/

/- 学前教育机构负责人任职条件。同时要求符合幼儿教师条件和具备相应组织管理能力 -/
def preschoolHeadMeetsArticleRequirements
    (meetsTeacherRequirements hasManagementAbility : Bool) : Bool :=
  meetsTeacherRequirements && hasManagementAbility

theorem managementAbilityAloneInsufficient (hasManagementAbility : Bool)
    (h : hasManagementAbility = true) :
    preschoolHeadMeetsArticleRequirements false hasManagementAbility = false := by
  simp [preschoolHeadMeetsArticleRequirements, h]

example : preschoolHeadMeetsArticleRequirements true true = true := by decide
example : preschoolHeadMeetsArticleRequirements true false = false := by decide

/- 原文
第三十条　学前教育机构依法向家长收取的费用必须专款专用，任何单位不得调控。
-/

/- 学前教育机构依法向家长收取的费用。本条对该类费用并行要求专款专用和任何单位不得调控 -/
def preschoolFeesMeetArticleRestrictions
    (usedForDesignatedPurpose reallocatedByAnyUnit : Bool) : Bool :=
  usedForDesignatedPurpose && !reallocatedByAnyUnit

theorem earmarkedUseDoesNotPermitReallocation (usedForDesignatedPurpose : Bool)
    (h : usedForDesignatedPurpose = true) :
    preschoolFeesMeetArticleRestrictions usedForDesignatedPurpose true = false := by
  simp [preschoolFeesMeetArticleRestrictions, h]

example : preschoolFeesMeetArticleRestrictions true false = true := by decide
example : preschoolFeesMeetArticleRestrictions false false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市学前教育管理条例»
