import Std

/- 《浙江省电力条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
-/

namespace LocalLaw.«浙江省».«本级».«浙江省电力条例»

/- 原文
第二十五条　对电动汽车公共充电设施建设、运营给予财政补贴的，补贴政策应当明确设施运营年限、维护责任以及违反规定期限停用或者拆除设施的相应责任。电力管理部门或者当地人民政府确定的其他电动汽车充电设施主管部门，应当根据补贴政策与设施经营者签订书面合同，并监督履行。
-/

/- 公共充电设施财政补贴政策的必备内容。对建设或运营给予财政补贴时，政策应明确运营年限、维护责任和违规提前停用或拆除的相应责任。 -/
def publicChargingSubsidyPolicyMeetsContentRule
    (constructionSubsidy operationSubsidy statesOperatingTerm
      statesMaintenanceDuty statesEarlyClosureOrRemovalLiability : Bool) : Bool :=
  !(constructionSubsidy || operationSubsidy) ||
    (statesOperatingTerm && statesMaintenanceDuty && statesEarlyClosureOrRemovalLiability)

theorem subsidyPolicyRequiresEarlyClosureLiability
    (constructionSubsidy operationSubsidy statesOperatingTerm statesMaintenanceDuty : Bool)
    (h : constructionSubsidy || operationSubsidy) :
    publicChargingSubsidyPolicyMeetsContentRule constructionSubsidy operationSubsidy
      statesOperatingTerm statesMaintenanceDuty false = false := by
  cases constructionSubsidy <;> cases operationSubsidy <;>
    cases statesOperatingTerm <;> cases statesMaintenanceDuty <;>
    simp_all [publicChargingSubsidyPolicyMeetsContentRule]

example : publicChargingSubsidyPolicyMeetsContentRule true false true true true = true := by decide
example : publicChargingSubsidyPolicyMeetsContentRule false true true false true = false := by decide
example : publicChargingSubsidyPolicyMeetsContentRule false false false false false = true := by decide

/- 原文
第四十九条　商品交易市场、商业综合体、商业办公用房、产业园区等转供电主体向工商业用户转供电的，不得收取除电费和省规定的损耗费用外的其他费用。
-/

/- 转供电主体向工商业用户转供电时的收费限制。转供电主体向工商业用户转供电时，仅电费和省规定的损耗费用属于条文允许收取的类别。 -/
inductive ResaleCharge where
  | electricity
  | electricityLoss (prescribedByProvince : Bool)
  | other

def resaleChargeIsProhibited
    (suppliedByReseller industrialOrCommercialUser : Bool) (charge : ResaleCharge) : Bool :=
  suppliedByReseller && industrialOrCommercialUser &&
    (match charge with
    | .electricity => false
    | .electricityLoss prescribedByProvince => !prescribedByProvince
    | .other => true)

theorem unprescribedLossChargeIsProhibited :
    resaleChargeIsProhibited true true (.electricityLoss false) = true := by decide

example : resaleChargeIsProhibited true true .other = true := by decide
example : resaleChargeIsProhibited true true (.electricityLoss true) = false := by decide
example : resaleChargeIsProhibited true true .electricity = false := by decide
example : resaleChargeIsProhibited true false .other = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省电力条例»
