import Std

/- 《山西省实施《中华人民共和国职业教育法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国职业教育法》办法»

/- 原文
第十六条　举办职业学校和职业培训机构应当按照下列规定办理审批手续：
（一）中等职业学校（技工学校除外）由所在地设区的市人民政府审批并向省人民政府教育行政部门备案；
（二）技工学校由省人民政府人力资源社会保障行政部门审批；
（三）技师学院由省人民政府审批；
（四）职业培训机构由省人民政府人力资源社会保障行政部门、设区的市人民政府行政审批服务管理部门、县级人民政府行政审批服务管理部门按照有关规定审批；
（五）高等职业学校按照国家和省有关规定办理。
本办法实施前设立的中等职业学校的变更和终止，由原审批机关按照程序办理。
-/

/- 中等职业学校审批。新举办的非技工类中等职业学校由所在地设区的市人民政府审批，并向省人民政府教育行政部门备案 -/
def ordinarySecondaryVocationalSchoolProcedure
    (approvedByLocalCityGovernment filedWithProvincialEducationDepartment : Bool) : Bool :=
  approvedByLocalCityGovernment && filedWithProvincialEducationDepartment

theorem ordinarySecondaryVocationalSchoolRequiresBoth (approved filed : Bool) :
    ordinarySecondaryVocationalSchoolProcedure approved filed = true ↔
      approved = true ∧ filed = true := by
  cases approved <;> cases filed <;> decide

example : ordinarySecondaryVocationalSchoolProcedure true true = true := rfl
example : ordinarySecondaryVocationalSchoolProcedure true false = false := rfl
example : ordinarySecondaryVocationalSchoolProcedure false true = false := rfl

/- 原文
第三十五条　职业学校的教学设施建设符合条件的，按照有关规定免缴城市基础设施配套费。
-/

/- 城市基础设施配套费。职业学校的教学设施建设符合规定条件时免缴城市基础设施配套费 -/
def qualifiesForInfrastructureFeeExemption
    (vocationalSchool teachingFacilityConstruction meetsConditions : Bool) : Bool :=
  vocationalSchool && teachingFacilityConstruction && meetsConditions

theorem teachingConstructionQualifiesWhenConditionsMet (meetsConditions : Bool) :
    qualifiesForInfrastructureFeeExemption true true meetsConditions = meetsConditions := rfl

example : qualifiesForInfrastructureFeeExemption true true true = true := rfl
example : qualifiesForInfrastructureFeeExemption true true false = false := rfl
example : qualifiesForInfrastructureFeeExemption true false true = false := rfl

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国职业教育法》办法»
