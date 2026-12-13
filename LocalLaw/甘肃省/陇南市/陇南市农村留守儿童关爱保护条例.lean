import Std

/- 《陇南市农村留守儿童关爱保护条例》
陇南市人民代表大会常务委员会 · 索引公布日 2021-05-31，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
-/

namespace LocalLaw.«甘肃省».«陇南市».«陇南市农村留守儿童关爱保护条例»

/- 原文
第十条　留守儿童的父母或者其他监护人依法履行监护职责，对留守儿童负有抚养、教育和保护的义务。
-/

/- 监护义务。父母或其他监护人对留守儿童负有法定监护义务。 -/
def owesGuardianship (leftBehind : Bool) (parent : Bool) (otherGuardian : Bool) : Bool :=
  leftBehind && (parent || otherGuardian)

theorem owesGuardianship_conditions (leftBehind : Bool) (parent : Bool) (otherGuardian : Bool) :
    owesGuardianship leftBehind parent otherGuardian = true ↔ leftBehind = true ∧ (parent = true ∨ otherGuardian = true) := by
  simp [owesGuardianship]

example : owesGuardianship true false true = true := by decide

example : owesGuardianship true false false = false := by decide

/- 原文
第二十条　市、县（区）人民政府卫生健康部门应当做好留守儿童医疗救治和卫生防疫工作，落实儿童发展规划；指导医疗机构对患病、遭受侵害或者意外伤害的留守儿童及时救治，做好身心健康状况评估等工作；指导和监督相关教育机构、照护服务机构开展卫生保健工作。
-/

/- 发展规划。市、县（区）人民政府卫生健康部门负责落实儿童发展规划。 -/
def implementsChildPlan (city : Bool) (countyOrDistrict : Bool) (healthDepartment : Bool) : Bool :=
  (city || countyOrDistrict) && healthDepartment

theorem implementsChildPlan_conditions (city : Bool) (countyOrDistrict : Bool) (healthDepartment : Bool) :
    implementsChildPlan city countyOrDistrict healthDepartment = true ↔ (city = true ∨ countyOrDistrict = true) ∧ healthDepartment = true := by
  simp [implementsChildPlan]

example : implementsChildPlan false true true = true := by decide

example : implementsChildPlan true false false = false := by decide

/- 原文
第三十条　留守儿童患有心脏病、哮喘、癫痫等特定疾病或者具有过敏等特异体质的，学校应当予以登记，在开展体育锻炼和户外活动时，给予相应照护。
-/

/- 学校登记。学校对患条文所指特定疾病或具有特异体质的留守儿童予以登记。 -/
def schoolRecordsCondition (leftBehind : Bool) (specifiedCondition : Bool) (specialConstitution : Bool) : Bool :=
  leftBehind && (specifiedCondition || specialConstitution)

theorem schoolRecordsCondition_conditions (leftBehind : Bool) (specifiedCondition : Bool) (specialConstitution : Bool) :
    schoolRecordsCondition leftBehind specifiedCondition specialConstitution = true ↔ leftBehind = true ∧ (specifiedCondition = true ∨ specialConstitution = true) := by
  simp [schoolRecordsCondition]

example : schoolRecordsCondition true false true = true := by decide

example : schoolRecordsCondition true false false = false := by decide

/- 原文
第三十四条　留守儿童遭受家庭暴力或者面临家庭暴力现实危险的，留守儿童及其近亲属、公安机关等有权申请人身安全保护令的个人和组织，可以依据《中华人民共和国反家庭暴力法》向人民法院申请。
-/

/- 保护令申请资格。符合主体资格，且留守儿童遭受家庭暴力或面临其现实危险的，可向人民法院申请。 -/
def mayApplyForProtection (eligibleApplicant : Bool) (violenceOccurred : Bool) (immediateRisk : Bool) : Bool :=
  eligibleApplicant && (violenceOccurred || immediateRisk)

theorem mayApplyForProtection_conditions (eligibleApplicant : Bool) (violenceOccurred : Bool) (immediateRisk : Bool) :
    mayApplyForProtection eligibleApplicant violenceOccurred immediateRisk = true ↔ eligibleApplicant = true ∧ (violenceOccurred = true ∨ immediateRisk = true) := by
  simp [mayApplyForProtection]

example : mayApplyForProtection true false true = true := by decide

example : mayApplyForProtection false true true = false := by decide

end LocalLaw.«甘肃省».«陇南市».«陇南市农村留守儿童关爱保护条例»
