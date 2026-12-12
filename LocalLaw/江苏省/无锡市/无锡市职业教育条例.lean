import Std

/- 《无锡市职业教育条例》
无锡市人民代表大会 · 索引公布日 2025-04-09，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市职业教育条例»

/- 原文
第二十七条　教育、人力资源社会保障部门和职业学校应当建立健全“双师型”教师培养培训体系，加强具备理论教学和实践教学能力、具有相应专业技能以及行业组织、企业工作经历或者实践经验的“双师型”教师队伍建设。
对具有相关企业或者生产经营管理规定年限工作经历的专业课教师，在职务职称评聘和晋升、评优表彰等方面，同等条件下优先对待。
-/

/- 第二款。具备规定年限的相关企业或者生产经营管理工作经历的专业课教师，在同等条件下享受规定事项优先对待。 -/
def experiencePriority (professionalCourse equalConditions enterpriseTenure managementTenure : Bool) : Bool :=
  professionalCourse && equalConditions && (enterpriseTenure || managementTenure)

theorem experience_priority (enterpriseTenure managementTenure : Bool) :
    experiencePriority true true enterpriseTenure managementTenure =
      (enterpriseTenure || managementTenure) := by rfl

example : experiencePriority true true false true = true := by decide
example : experiencePriority true false true true = false := by decide

/- 原文
第二十九条　职业学校教师在履行好岗位职责、完成本职工作的前提下，经所在学校同意，可以按照合作协议约定或者有关规定，在合作企业或者其他高校、科研机构、社会组织兼职，并直接取得合法报酬。
-/

/- 全条。在履行岗位职责、完成本职工作且经所在学校同意的前提下，职业学校教师可以依据合作协议约定或者有关规定到列举的单位兼职并直接取得合法报酬。 -/
inductive PartTimeHost where
  | cooperatingEnterprise
  | otherUniversity
  | researchInstitution
  | socialOrganization
  | other

def PartTimeHost.listed : PartTimeHost → Bool
  | .cooperatingEnterprise | .otherUniversity | .researchInstitution | .socialOrganization => true
  | .other => false

def partTimePermission (dutiesPerformed workCompleted consent agreement rule : Bool)
    (host : PartTimeHost) : Bool :=
  dutiesPerformed && workCompleted && consent && (agreement || rule) && host.listed

theorem school_consent_required (dutiesPerformed workCompleted agreement rule : Bool)
    (host : PartTimeHost) :
    partTimePermission dutiesPerformed workCompleted false agreement rule host = false := by
  simp [partTimePermission]

example : partTimePermission true true true false true .researchInstitution = true := by decide
example : partTimePermission true true true true false .other = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市职业教育条例»
