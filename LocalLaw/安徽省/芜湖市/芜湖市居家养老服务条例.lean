import Std

/- 《芜湖市居家养老服务条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2019-12-19，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市居家养老服务条例»

/- 原文
第二十三条　市、县（区）人民政府民政、应急管理等部门应当对居家养老服务机构的工作人员进行安全宣传教育，对居家养老服务场所依法进行安全检查，消除安全隐患。
-/

/- 安全宣传教育的对象。市、县（区）人民政府民政、应急管理等部门应当对居家养老服务机构的工作人员进行安全宣传教育。 -/
def mustProvideSafetyEducation
    (coveredGovernmentDepartment homeElderCareInstitutionStaff : Bool) : Bool :=
  coveredGovernmentDepartment && homeElderCareInstitutionStaff

theorem educationDutyForCoveredStaff (coveredGovernmentDepartment : Bool)
    (staff : Bool) (h : coveredGovernmentDepartment = true) :
    mustProvideSafetyEducation coveredGovernmentDepartment staff = staff := by
  simp [mustProvideSafetyEducation, h]

example : mustProvideSafetyEducation true true = true := rfl
example : mustProvideSafetyEducation true false = false := rfl
example : mustProvideSafetyEducation false true = false := rfl

end LocalLaw.«安徽省».«芜湖市».«芜湖市居家养老服务条例»
