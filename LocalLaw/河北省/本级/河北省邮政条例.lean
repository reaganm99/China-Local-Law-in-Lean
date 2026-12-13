import Std

/- 《河北省邮政条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-05-28，施行日 2024-05-28
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
-/

namespace LocalLaw.«河北省».«本级».«河北省邮政条例»

/- 原文
第二十八条　住所和经营场所在同一县（市、区）区域范围内的快递企业，可以凭企业法人快递业务经营许可证（副本）及所附分支机构名录，申请在营业执照上加载经营场所地址，免予办理分支机构登记。
-/

/- 同县经营场所地址加载。住所与经营场所在同一县级区域，且具备法人快递业务经营许可证副本及所附分支机构名录的，可以申请加载经营场所地址并免办分支机构登记。 -/
def simplifiedRegistrationAvailable
    (sameCounty hasPermitCopy hasAttachedBranchList : Bool) : Bool :=
  sameCounty && hasPermitCopy && hasAttachedBranchList

theorem crossCountyCannotUseSimplifiedRegistration
    (hasPermitCopy hasAttachedBranchList : Bool) :
    simplifiedRegistrationAvailable false hasPermitCopy hasAttachedBranchList = false := rfl

example : simplifiedRegistrationAvailable true true true = true := by decide
example : simplifiedRegistrationAvailable true true false = false := by decide

/- 原文
第五十八条　快递企业被吊销快递业务经营许可证的，自快递业务经营许可证被吊销之日起三年内，不得申请经营快递业务。
快递企业法定代表人对快递业务经营许可证被吊销负有个人责任的，自快递业务经营许可证被吊销之日起三年内，不得担任快递企业董事、监事、高级管理人员。
-/

/- 吊销许可后的三年限制。从快递业务经营许可证吊销日起三年内，企业不得申请经营快递业务。负个人责任的法定代表人在同一期间不得担任快递企业董事、监事、高级管理人员。以已届满周年数表示期间。 -/
def enterpriseApplicationBar (permitRevoked : Bool) (completedYears : Nat) : Bool :=
  permitRevoked && decide (completedYears < 3)

def representativeOfficeBar
    (permitRevoked personallyResponsible : Bool) (completedYears : Nat) : Bool :=
  enterpriseApplicationBar permitRevoked completedYears && personallyResponsible

theorem representativeResponsibilityDoesNotAffectEnterpriseBar
    (completedYears : Nat) (withinThreeYears : completedYears < 3) :
    enterpriseApplicationBar true completedYears = true ∧
      representativeOfficeBar true false completedYears = false := by
  simp [enterpriseApplicationBar, representativeOfficeBar, withinThreeYears]

example : representativeOfficeBar true true 2 = true := by decide
example : representativeOfficeBar true true 3 = false := by decide

end LocalLaw.«河北省».«本级».«河北省邮政条例»
