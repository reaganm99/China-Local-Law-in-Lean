import Std

/- 《苏州市中小学生心理健康促进条例》
苏州市人民代表大会常务委员会 · 索引公布日 2026-01-29，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市中小学生心理健康促进条例»

/- 原文
第十三条　妇女联合会应当通过家庭教育指导机构、社区家长学校、文明家庭建设等多种渠道组织开展家庭教育实践活动，加强家庭教育志愿者队伍建设，增进家庭与学校的有效沟通，为学生心理健康等家庭教育提供指导服务。
-/

/- 妇联组织家庭教育实践和志愿者队伍建设。通过多种渠道开展家庭教育实践活动，并加强家庭教育志愿者队伍建设。 -/
def familyEducationOrganization (practiceThroughMultipleChannels volunteerDevelopment : Bool) : Bool :=
  practiceThroughMultipleChannels && volunteerDevelopment

theorem practiceAndVolunteerWorkRequired (practice volunteers : Bool) :
    familyEducationOrganization practice volunteers = true ↔
      practice = true ∧ volunteers = true := by
  cases practice <;> cases volunteers <;> decide

example : familyEducationOrganization true true = true := by decide
example : familyEducationOrganization true false = false := by decide

/- 原文
第二十八条　未经学校允许，学生不得将手机等智能终端产品带入课堂，带入学校的应当统一管理。
学校应当在公共区域设置公用电话供学生应急联系父母或者其他监护人。
-/

/- 校园智能终端进入课堂与带入学校管理。未经学校允许不得将智能终端带入课堂；设备带入学校即应统一管理。 -/
def schoolDeviceRules (entersClassroom schoolPermission entersSchool centrallyManaged : Bool) : Bool :=
  (!entersClassroom || schoolPermission) && (!entersSchool || centrallyManaged)

theorem classroomPermissionDoesNotWaiveManagement (centrallyManaged : Bool) :
    schoolDeviceRules true true true centrallyManaged = centrallyManaged := by
  rfl

example : schoolDeviceRules true true true true = true := by decide
example : schoolDeviceRules true false true true = false := by decide
example : schoolDeviceRules false false true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市中小学生心理健康促进条例»
