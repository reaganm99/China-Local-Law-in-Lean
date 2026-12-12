import Std

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国农业技术推广法》办法»

/- 原文
第十三条　农业技术推广机构的专业科技人员，应具有中等以上有关专业学历，或者经县级以上人民政府农业技术推广部门专业考核达到相应的专业技术水平。
-/

/- 农业技术推广机构专业科技人员的资格条件。具有中等以上有关专业学历，或经县级以上主管部门考核达到相应水平。 -/
def qualificationMet (relevantEducation competentDepartment assessmentPassed : Bool) : Bool :=
  relevantEducation || (competentDepartment && assessmentPassed)

theorem assessment_route_requires_both_conditions (department passed : Bool) :
    qualificationMet false department passed = true ↔ department = true ∧ passed = true := by
  cases department <;> cases passed <;> decide

example : qualificationMet false true true = true := by decide
example : qualificationMet false false true = false := by decide

/- 原文
第二十四条　农业技术推广机构向农业劳动者推广农业技术，除本条第二款的规定外，实行无偿服务。
农业技术推广机构、农业科研单位、有关院校以及科技人员，以技术转让、技术服务和技术承包等形式提供农业技术的，可以实行有偿服务，其合法收入受法律保护。进行农业技术转让、技术服务和技术承包，当事人各方应当订立合同，约定各自权利和义务。
-/

/- 向农业劳动者推广农业技术的收费例外及合同义务。农业技术推广机构向农业劳动者推广农业技术原则上无偿。第二款适格主体以技术转让、服务、承包等形式提供技术可收费，进行条文明列三种活动时应当订立合同。 -/
inductive ServiceForm where
  | transfer | service | contracting | otherQualifying | generalPromotion

def paidServicePermitted (eligibleProvider : Bool) (form : ServiceForm) : Bool :=
  eligibleProvider && (match form with
    | .generalPromotion => false
    | _ => true)

def contractRequired (form : ServiceForm) : Bool :=
  match form with
  | .transfer | .service | .contracting => true
  | _ => false

theorem qualified_transfer_allows_payment_and_requires_contract :
    paidServicePermitted true .transfer = true ∧ contractRequired .transfer = true := by
  decide

example : paidServicePermitted true .contracting = true := by decide
example : paidServicePermitted true .generalPromotion = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国农业技术推广法》办法»
