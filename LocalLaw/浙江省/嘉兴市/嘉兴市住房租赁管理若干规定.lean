import Std

/- 《嘉兴市住房租赁管理若干规定》
嘉兴市人民代表大会常务委员会 · 索引公布日 2018-04-17，施行日 2018-08-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市住房租赁管理若干规定»

/- 原文
第六条　村规民约可以根据本地实际居住人口数量约定收取生活垃圾清运费。
生活垃圾清运费应当由业主交纳。住房租赁合同约定由承租人交纳生活垃圾清运费，业主负连带交纳责任的，从其约定。
-/

/- 生活垃圾清运费的租赁合同约定。清运费默认由业主交纳；合同约定承租人交纳且业主负连带交纳责任时，从其约定。 -/
inductive WasteFeePayer where
  | owner
  | tenantWithOwnerJointLiability
  deriving DecidableEq

def wasteFeePayer (tenantPaymentClause ownerJointLiabilityClause : Bool) : WasteFeePayer :=
  if tenantPaymentClause && ownerJointLiabilityClause then
    .tenantWithOwnerJointLiability
  else
    .owner

theorem wasteCollectionTenantClauseNeedsJointLiability (tenantPaymentClause : Bool) :
    wasteFeePayer tenantPaymentClause false = .owner := by
  cases tenantPaymentClause <;> rfl

example : wasteFeePayer true true = .tenantWithOwnerJointLiability := rfl
example : wasteFeePayer true false = .owner := rfl

/- 原文
第七条　实行物业服务的租赁住房，物业服务费应当由业主交纳。住房租赁合同约定由承租人交纳物业服务费，业主负连带交纳责任的，从其约定。
-/

/- 实行物业服务的租赁住房。在实行物业服务的租赁住房，业主原则上交纳物业服务费；合同约定由承租人交纳且业主负连带交纳责任时，从其约定。 -/
inductive PropertyFeePayer where
  | owner
  | tenantWithOwnerJointLiability
  deriving DecidableEq

def propertyFeePayer (hasPropertyService tenantPaymentClause ownerJointLiabilityClause : Bool) :
    Option PropertyFeePayer :=
  if hasPropertyService then
    if tenantPaymentClause && ownerJointLiabilityClause then
      some .tenantWithOwnerJointLiability
    else
      some .owner
  else
    none

theorem propertyServiceTenantPaymentRequiresService (hasPropertyService : Bool) :
    propertyFeePayer hasPropertyService true true = some .tenantWithOwnerJointLiability ↔
      hasPropertyService = true := by
  cases hasPropertyService <;> decide

example : propertyFeePayer true true true = some .tenantWithOwnerJointLiability := rfl
example : propertyFeePayer true true false = some .owner := rfl
example : propertyFeePayer false true true = none := rfl

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市住房租赁管理若干规定»
