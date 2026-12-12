import Std

/- 《南京市关于禁止燃放烟花爆竹的规定》
南京市人民代表大会常务委员会 · 索引公布日 2014-08-01，施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
-/

namespace LocalLaw.«江苏省».«南京市».«南京市关于禁止燃放烟花爆竹的规定»

/- 原文
第四条　本规定由市、区人民政府组织实施。
各级公安机关是禁止燃放烟花爆竹工作的主管机关，负责本规定在辖区内的实施。
安全生产监督、工商、环境保护、交通运输、质量技术监督、城市管理、供销、教育、宣传等部门，按照各自职责，做好禁止燃放烟花爆竹相关工作。
-/

/- 组织实施与部门协作。市、区人民政府组织实施，所列部门依职责协作。 -/
def organizedAndCoordinated (cityOrganized districtOrganized departmentWork : Bool) : Bool :=
  cityOrganized && districtOrganized && departmentWork

theorem coordinationRequiresDepartmentWork :
    organizedAndCoordinated true true false = false := rfl

example : organizedAndCoordinated true true true = true := rfl
example : organizedAndCoordinated true false true = false := rfl

/- 原文
第五条　各级人民政府，各单位，新闻、宣传机构，应当在公民中开展禁止燃放烟花爆竹的宣传教育。
学校教师和家长有义务对青少年进行禁止燃放烟花爆竹的教育。
-/

/- 宣传教育职责。各级政府、单位及新闻宣传机构面向公民开展宣传教育，教师和家长还分别负有青少年教育义务。 -/
def educationDutiesMet (governmentEducation unitEducation mediaEducation
    teacherEducation parentEducation : Bool) : Bool :=
  governmentEducation && unitEducation && mediaEducation && teacherEducation && parentEducation

theorem teacherEducationDoesNotReplaceParentEducation :
    educationDutiesMet true true true true false = false := rfl

example : educationDutiesMet true true true true true = true := rfl
example : educationDutiesMet true true false true true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市关于禁止燃放烟花爆竹的规定»
