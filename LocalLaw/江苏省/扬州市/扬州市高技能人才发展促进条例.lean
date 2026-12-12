import Std

/- 《扬州市高技能人才发展促进条例》
扬州市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-07-15
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市高技能人才发展促进条例»

/- 原文
第二条　本市高技能人才培养、引进、使用、评价、激励、保障等工作，适用本条例。
本条例所称高技能人才，是指熟练掌握专门知识和操作技能，取得高级工以上职业技能等级（职业资格）或者具有相应技能水平的人员。
-/

/- 高技能人才定义。熟练掌握专门知识和操作技能，并取得高级工以上职业技能等级或职业资格，或者具有相应技能水平 -/
def highSkilledTalent (specializedKnowledge operationalSkill
    seniorOrHigherCredential equivalentSkill : Bool) : Bool :=
  specializedKnowledge && operationalSkill &&
    (seniorOrHigherCredential || equivalentSkill)

theorem equivalentSkillCanSubstituteForCredential :
    highSkilledTalent true true false true = true := by decide

example : highSkilledTalent true true true false = true := by decide
example : highSkilledTalent true true false false = false := by decide
example : highSkilledTalent true false true true = false := by decide

/- 原文
第十九条　市、县（市、区）人民政府应当动态发布高技能人才薪酬价位信息，引导企业建立健全基于岗位价值、能力素质和业绩贡献的技能人才薪酬分配制度。
发挥国有企业或者国有控股企业在工资分配方面向高技能人才倾斜的示范引领作用。鼓励企业依法在工资结构中设置体现技术技能价值的工资单元，或者对高技能人才实施年薪制、协议工资制、项目工资制等分配形式，对有特殊贡献的高技能人才实行特岗特酬。
职业学校的教师在不影响本职工作的情况下，可以跨区域参与或者组建技术技能攻关团队，依法获取报酬。
-/

/- 第三款职业学校教师跨区域技术技能攻关。职业学校教师在不影响本职工作时可以跨区域参与或者组建技术技能攻关团队 -/
inductive TeamActivity where
  | participate | form | other

def eligibleTeamActivity : TeamActivity → Bool
  | .participate | .form => true
  | .other => false

def crossRegionTeamPermission (vocationalSchoolTeacher affectsPrimaryWork : Bool)
    (activity : TeamActivity) : Bool :=
  vocationalSchoolTeacher && !affectsPrimaryWork && eligibleTeamActivity activity

theorem interferencePrecludesPermission (teacher : Bool) (activity : TeamActivity) :
    crossRegionTeamPermission teacher true activity = false := by
  simp [crossRegionTeamPermission]

example : crossRegionTeamPermission true false .participate = true := by decide
example : crossRegionTeamPermission true false .form = true := by decide
example : crossRegionTeamPermission false false .form = false := by decide
example : crossRegionTeamPermission true true .participate = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市高技能人才发展促进条例»
