import Std

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2022-05-31，施行日 2022-05-31
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国母婴保健法》办法»

/- 原文
第十九条　机关、企业事业单位、社会组织以及有雇工的个体工商户（以下简称用人单位）应当按照国家有关规定，为女职工孕产期保健提供必要的条件和保障。人力资源社会保障部门应当监督用人单位依法履行维护女职工健康权益的义务。
-/

/- 女职工孕产期劳动权益。机关、企业事业单位、社会组织和有雇工的个体工商户应依国家规定提供必要的条件和保障。 -/
inductive Employer where
  | publicOrgan | enterpriseOrInstitution | socialOrganization | individualBusiness (hasEmployees : Bool)

def coveredEmployer : Employer → Bool
  | .individualBusiness hasEmployees => hasEmployees
  | _ => true

def employmentProtectionMet (employer : Employer) (pregnancyOrMaternity conditions protections : Bool) : Bool :=
  !(coveredEmployer employer && pregnancyOrMaternity) || (conditions && protections)

theorem individualEmployerMustProvideBoth (conditions protections : Bool) :
    employmentProtectionMet (.individualBusiness true) true conditions protections =
      (conditions && protections) := by
  cases conditions <;> cases protections <;> decide

example : employmentProtectionMet .publicOrgan true true true = true := by decide
example : employmentProtectionMet .socialOrganization true true false = false := by decide
example : employmentProtectionMet (.individualBusiness false) true false false = true := by decide

/- 原文
第三十三条　县级以上地方人民政府不得以租赁、合作、组建医疗集团等形式改变妇幼保健计划生育服务机构的独立法人资格和所有权性质，不得以其他名称进行执业登记。设区的市、县（市、区）妇幼保健计划生育服务机构变更应当告知省卫生健康行政部门。
-/

/- 机构变更行政告知。设区的市、县（市、区）妇幼保健计划生育服务机构发生变更，应告知省卫生健康行政部门。 -/
inductive ServiceLevel where
  | province | districtDividedCity | county

def changeNoticeMet (level : ServiceLevel) (changed notifiedProvince : Bool) : Bool :=
  match level with
  | .province => true
  | .districtDividedCity | .county => !changed || notifiedProvince

theorem changesAtBothLocalLevelsRequireNotice (notified : Bool) :
    changeNoticeMet .districtDividedCity true notified = notified ∧
      changeNoticeMet .county true notified = notified := by
  cases notified <;> decide

example : changeNoticeMet .districtDividedCity true true = true := by decide
example : changeNoticeMet .county true false = false := by decide
example : changeNoticeMet .county false false = true := by decide

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国母婴保健法》办法»
