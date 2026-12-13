import Std

/- 《内蒙古自治区人才发展促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人才发展促进条例»

/- 原文
第三十四条　按照“统一领导、分级管理”的原则，各地可在统筹盘活本地区事业编制的基础上，设立人才编制，专门用于引进高层次急需紧缺人才。
-/

/- 设立人才编制及专门用途。各地按照统一领导、分级管理原则，在统筹盘活本地区事业编制的基础上，可以设立专门用于引进高层次急需紧缺人才的人才编制 -/
def dedicatedTalentPostsAuthorized
    (unifiedLeadership tieredManagement existingPostsCoordinated
      recruitment highLevel urgentlyNeededAndScarce : Bool) : Prop :=
  unifiedLeadership = true ∧ tieredManagement = true ∧ existingPostsCoordinated = true ∧
    recruitment = true ∧ highLevel = true ∧ urgentlyNeededAndScarce = true

theorem dedicatedTalentPosts_onlyForQualifyingRecruitment
    {unifiedLeadership tieredManagement existingPostsCoordinated
      recruitment highLevel urgentlyNeededAndScarce : Bool}
    (authorized : dedicatedTalentPostsAuthorized unifiedLeadership tieredManagement
      existingPostsCoordinated recruitment highLevel urgentlyNeededAndScarce) :
    recruitment = true ∧ highLevel = true ∧ urgentlyNeededAndScarce = true :=
  authorized.2.2.2

example : dedicatedTalentPostsAuthorized true true true true true true := by
  unfold dedicatedTalentPostsAuthorized
  decide
example : ¬ dedicatedTalentPostsAuthorized true true false true true true := by
  unfold dedicatedTalentPostsAuthorized
  decide
example : ¬ dedicatedTalentPostsAuthorized true true true true true false := by
  unfold dedicatedTalentPostsAuthorized
  decide

/- 原文
第五十六条　旗县级以上人民政府应当配齐配强人才工作力量，人力资源社会保障、教育、科学技术、卫生健康、农牧、工业和信息化等重点领域主管部门应当配备专职人才工作人员，提高服务保障能力，做好重大政策落实、重要工作推进、重点人才服务等工作。
-/

/- 政府和重点领域主管部门的人才工作人员配置职责。旗县级以上人民政府应当配齐配强人才工作力量，重点领域主管部门应当配备专职人才工作人员 -/
def talentStaffingCompliant
    (governmentAtOrAboveBannerCounty priorityFieldAuthority
      adequateTalentWorkforce fullTimeTalentStaff : Bool) : Prop :=
  (governmentAtOrAboveBannerCounty = true → adequateTalentWorkforce = true) ∧
    (priorityFieldAuthority = true → fullTimeTalentStaff = true)

theorem talentStaffingRequiresBothDuties
    {governmentAtOrAboveBannerCounty priorityFieldAuthority
      adequateTalentWorkforce fullTimeTalentStaff : Bool}
    (compliant : talentStaffingCompliant governmentAtOrAboveBannerCounty
      priorityFieldAuthority adequateTalentWorkforce fullTimeTalentStaff)
    (governmentCovered : governmentAtOrAboveBannerCounty = true)
    (departmentCovered : priorityFieldAuthority = true) :
    adequateTalentWorkforce = true ∧ fullTimeTalentStaff = true :=
  ⟨compliant.1 governmentCovered, compliant.2 departmentCovered⟩

example : talentStaffingCompliant true true true true := by
  unfold talentStaffingCompliant
  decide
example : ¬ talentStaffingCompliant true true true false := by
  unfold talentStaffingCompliant
  decide
example : ¬ talentStaffingCompliant true false false false := by
  unfold talentStaffingCompliant
  decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人才发展促进条例»
