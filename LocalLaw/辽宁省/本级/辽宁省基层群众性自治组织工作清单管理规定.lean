import Std

/- 《辽宁省基层群众性自治组织工作清单管理规定》
辽宁省人民代表大会常务委员会 · 索引公布日 2022-09-21，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省基层群众性自治组织工作清单管理规定»

/- 原文
第二条　加强基层群众性自治组织工作清单管理，应当坚持党的全面领导，完善基层减负专项工作机制，建立上下贯通、精准施策、一抓到底的工作体系，落实县（含县级市、区，下同）人民政府及相关部门、乡镇人民政府和街道办事处减负工作的主体责任，将基层群众性自治组织工作清单管理纳入绩效考核内容。
-/

/- 基层减负责任配置与绩效考核。县人民政府及相关部门、乡镇人民政府和街道办事处承担主体责任，工作清单管理纳入绩效考核。 -/
def listManagementActions (countyGovernment countyDepartments townshipGovernment
    subdistrictOffice includesAssessment : Bool) : Bool :=
  countyGovernment && countyDepartments && townshipGovernment &&
    subdistrictOffice && includesAssessment

theorem listManagementNeedsAssessment (county departments township subdistrict assessment : Bool)
    (passed : listManagementActions county departments township subdistrict assessment = true) :
    assessment = true := by
  cases assessment <;> simp_all [listManagementActions]

example : listManagementActions true true true true true = true := rfl
example : listManagementActions true true true false true = false := rfl
example : listManagementActions true true true true false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省基层群众性自治组织工作清单管理规定»
