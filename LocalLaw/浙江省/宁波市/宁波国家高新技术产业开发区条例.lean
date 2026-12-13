import Std

/- 《宁波国家高新技术产业开发区条例》
宁波市人民代表大会常务委员会 · 国家库快照版本 2c90e5b9692e82530169c23dc8d86bc8
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波国家高新技术产业开发区条例»

/- 原文
第九条　组织和个人可以依法在高新区投资、兴办企业。
在高新区设立企业，凡具备设立条件的，市场监督管理部门应当依法核准登记。除法律、法规规定限制经营的项目外，对高科技企业的经营范围不作限制。
-/

/- 第九条第二款高科技企业经营范围。对高科技企业经营范围原则上不设限制，法律、法规限制经营的项目除外 -/
def unrestrictedProjectUnderArticle9 (highTech restrictedByLaw restrictedByRegulation : Bool) :
    Bool :=
  highTech && !(restrictedByLaw || restrictedByRegulation)

theorem statutoryRestrictionPrecludesUnrestrictedScope
    (highTech restrictedByLaw restrictedByRegulation : Bool)
    (h : (restrictedByLaw || restrictedByRegulation) = true) :
    unrestrictedProjectUnderArticle9 highTech restrictedByLaw restrictedByRegulation = false := by
  simp [unrestrictedProjectUnderArticle9, h]

example : unrestrictedProjectUnderArticle9 true false false = true := by decide
example : unrestrictedProjectUnderArticle9 true false true = false := by decide

/- 原文
第二十二条　高新区内原以协议方式取得的土地使用权及其地上建筑物，在土地使用权出让合同中有明确限定转让条件的，不得擅自转让。
前款规定的土地使用权依法转让的，高新区管理委员会根据国家有关规定享有优先购买权。
-/

/- 第二十二条两款的转让限制及优先购买权。高新区内原以协议取得且合同明确限定转让条件的土地使用权及其地上建筑物不得擅自转让。该范围的土地使用权依法转让时，管委会依国家规定享有优先购买权 -/
def inRestrictedTransferScope (inZone acquiredByAgreement contractLimitsTransfer : Bool) :
    Bool :=
  inZone && acquiredByAgreement && contractLimitsTransfer

def unauthorizedTransferProhibited (inZone acquiredByAgreement contractLimitsTransfer
    unauthorized : Bool) : Bool :=
  inRestrictedTransferScope inZone acquiredByAgreement contractLimitsTransfer && unauthorized

def committeePurchasePriority (inZone acquiredByAgreement contractLimitsTransfer
    lawfulTransfer nationalRulesAllow : Bool) : Bool :=
  inRestrictedTransferScope inZone acquiredByAgreement contractLimitsTransfer &&
    lawfulTransfer && nationalRulesAllow

theorem unlawfulTransferDoesNotTriggerPriority
    (inZone acquiredByAgreement contractLimitsTransfer nationalRulesAllow : Bool) :
    committeePurchasePriority inZone acquiredByAgreement contractLimitsTransfer
      false nationalRulesAllow = false := by
  simp [committeePurchasePriority]

example : unauthorizedTransferProhibited true true true true = true := by decide
example : unauthorizedTransferProhibited true true false true = false := by decide
example : committeePurchasePriority true true true true true = true := by decide
example : committeePurchasePriority true true true false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波国家高新技术产业开发区条例»


/- 《宁波国家高新技术产业开发区条例》
宁波市人民代表大会常务委员会 · 国家库快照版本 2c90e5b9692e82530169c23dc8d86bc8
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波国家高新技术产业开发区条例».Extra7

/- 原文
第七条　市场监督管理、税务、公安、海关、出入境检验检疫、质量技术监督等行政管理部门可以根据需要在高新区设立派出机构或者派出工作人员。
-/

/- 行政部门派出机构或人员的权限。所列行政管理部门可根据需要在高新区设立派出机构或派出工作人员 -/
def dispatchToDevelopmentZonePermitted (coveredAdministrativeDepartment demonstratedNeed inHighTechZone branchOffice dispatchedStaff : Bool) : Bool :=
  coveredAdministrativeDepartment && demonstratedNeed && inHighTechZone && (branchOffice || dispatchedStaff)

theorem dispatchToDevelopmentZonePermittedBoundary :
    dispatchToDevelopmentZonePermitted true true true true true = true ∧ dispatchToDevelopmentZonePermitted true true false true true = false := by decide

example : dispatchToDevelopmentZonePermitted true true true true true = true := by decide
example : dispatchToDevelopmentZonePermitted true true false true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波国家高新技术产业开发区条例».Extra7
