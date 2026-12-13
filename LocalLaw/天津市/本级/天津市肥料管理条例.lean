import Std

/- 《天津市肥料管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2009-11-19，施行日 2010-02-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
-/

namespace LocalLaw.«天津市».«本级».«天津市肥料管理条例»

/- 原文
第十五条　肥料登记部门及其工作人员对在登记中所获知的技术秘密、试验数据等负有保密义务。
-/

/- 肥料登记秘密保护义务。登记机关及工作人员对登记获知的技术秘密试验数据等负保密义务 -/
def fertilizerDataConfidentiality (registrationDepartmentOrStaff acquiredDuringRegistration technicalSecret trialData : Bool) : Bool :=
  registrationDepartmentOrStaff && acquiredDuringRegistration && (technicalSecret || trialData)

theorem fertilizerDataConfidentialityBoundary :
    fertilizerDataConfidentiality true true true true = true ∧ fertilizerDataConfidentiality true false true true = false := by decide

example : fertilizerDataConfidentiality true true true true = true := by decide
example : fertilizerDataConfidentiality true false true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市肥料管理条例»
