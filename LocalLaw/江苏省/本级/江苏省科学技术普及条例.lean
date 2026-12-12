import Std

/- 《江苏省科学技术普及条例》
江苏省人民代表大会常务委员会 · 索引公布日 2001-10-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
-/

namespace LocalLaw.«江苏省».«本级».«江苏省科学技术普及条例»

/- 原文
第十六条　企业应当采取多种形式对全体职工进行各类科普教育；结合技术革新、新产品开发和新技术、新工艺推广应用，组织开展职工岗位技能培训、技术竞赛等活动。
-/

/- 企业职工科普教育与技能活动。企业须以多种形式对全体职工开展各类科普教育，并结合相关技术和产品活动组织岗位技能培训、技术竞赛等活动。 -/
def employeeOutreach (multipleFormats allEmployees variedEducation linkedSkillsActivities : Bool) :
    Prop :=
  multipleFormats = true ∧ allEmployees = true ∧ variedEducation = true ∧
    linkedSkillsActivities = true

theorem employeeOutreachWithSkills_iff
    (multipleFormats allEmployees variedEducation : Bool) :
    employeeOutreach multipleFormats allEmployees variedEducation true ↔
      multipleFormats = true ∧ allEmployees = true ∧ variedEducation = true := by
  simp [employeeOutreach]

example : employeeOutreach true true true true := by
  simp [employeeOutreach]

example : ¬ employeeOutreach true false true true := by
  simp [employeeOutreach]

/- 原文
第三十一条　政府有关部门、社会团体和企业事业单位应当安排必要的人力、物力和财力用于科普工作，保证科普事业的发展。
-/

/- 科普工作资源配置。政府有关部门、社会团体和企业事业单位须安排必要的人力、物力和财力用于科普工作。 -/
def scienceOutreachResources (staff materials funding : Bool) : Prop :=
  staff = true ∧ materials = true ∧ funding = true

theorem scienceOutreachMaterialResourcesRequired (staff materials funding : Bool)
    (compliant : scienceOutreachResources staff materials funding) : materials = true :=
  compliant.2.1

example : scienceOutreachResources true true true := by
  simp [scienceOutreachResources]

example : ¬ scienceOutreachResources true false true := by
  simp [scienceOutreachResources]

end LocalLaw.«江苏省».«本级».«江苏省科学技术普及条例»
