import Std

/- 《山西省民营经济发展促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
-/

namespace LocalLaw.«山西省».«本级».«山西省民营经济发展促进条例»

/- 原文
第十二条　县级以上人民政府及其有关部门实施下列行为，不得因所有制形式不同设置或者变相设置差别化标准或者条件：
（一）制定、实施规划和产业政策；
（二）供应土地；
（三）实施公共数据开放；
（四）分配产能、能耗指标；
（五）法律、法规规定的其他行为。
-/

/- 公共管理中的所有制平等。具体事项中因所有制形式设置或变相设置差别化标准或条件，属于本条禁止行为 -/
inductive PublicAction where
  | planningOrIndustrialPolicy | landSupply | openPublicData
  | allocateCapacityOrEnergyQuota | otherStatutoryAction | outsideScope

def coveredAction : PublicAction → Bool
  | .outsideScope => false
  | _ => true

def discriminatoryAdministration (coveredAuthority : Bool) (action : PublicAction)
    (ownershipBased expressDifference disguisedDifference : Bool) : Bool :=
  coveredAuthority && coveredAction action && ownershipBased &&
    (expressDifference || disguisedDifference)

theorem landSupplyDisguisedDiscrimination :
    discriminatoryAdministration true .landSupply true false true = true := by decide

example : discriminatoryAdministration true .openPublicData true true false = true := by decide
example : discriminatoryAdministration true .landSupply false true true = false := by decide
example : discriminatoryAdministration true .outsideScope true true true = false := by decide

/- 原文
第四十三条　国家机关、事业单位和国有企业不得违反法律、法规的规定和合同的约定，迟延支付民营企业和个体工商户的货物、工程、服务等账款，不得要求民营企业和个体工商户接受不合理的付款期限、方式、条件和违约责任等交易条件。
-/

/- 民营企业和个体工商户账款保护。对本条覆盖的付款主体和收款主体，违规迟延支付或要求接受不合理交易条件分别触发禁止 -/
def forbiddenPaymentConduct (coveredPayer coveredPayee coveredAccount : Bool)
    (latePayment violatesGoverningTerms demandsUnreasonableTerms : Bool) : Bool :=
  coveredPayer && coveredPayee &&
    ((coveredAccount && latePayment && violatesGoverningTerms) || demandsUnreasonableTerms)

theorem unreasonablePaymentTermsIndependentlyForbidden (coveredAccount : Bool) :
    forbiddenPaymentConduct true true coveredAccount false false true = true := by
  cases coveredAccount <;> decide

example : forbiddenPaymentConduct true true true true true false = true := by decide
example : forbiddenPaymentConduct true true true true false false = false := by decide
example : forbiddenPaymentConduct true false true true true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省民营经济发展促进条例»
