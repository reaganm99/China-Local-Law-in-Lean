import Std

/- 《苏州市住宅区物业管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市住宅区物业管理条例»

/- 原文
第五十八条　业主与物业使用人约定由物业使用人支付物业费的，从其约定。物业使用人拒不支付物业费的，由业主承担。
物业所有权发生转移时，业主应当与物业服务人结清物业费。
-/

/- 第一款物业费约定及拒付。业主与物业使用人约定由物业使用人支付物业费的，依其约定。物业使用人拒不支付的，由业主承担。 -/
def ownerBearsUnderUserPaymentAgreement (userPaymentAgreed userRefuses : Bool) : Bool :=
  userPaymentAgreed && userRefuses

theorem ownerBearsAfterUserRefusal (userPaymentAgreed userRefuses : Bool)
    (agreement : userPaymentAgreed = true) (refusal : userRefuses = true) :
    ownerBearsUnderUserPaymentAgreement userPaymentAgreed userRefuses = true := by
  simp [ownerBearsUnderUserPaymentAgreement, agreement, refusal]

example : ownerBearsUnderUserPaymentAgreement true true = true := by decide
example : ownerBearsUnderUserPaymentAgreement true false = false := by decide
example : ownerBearsUnderUserPaymentAgreement false true = false := by decide

/- 原文
第六十二条　保障性住房的改造和基本物业服务，参照本条例第六十条、第六十一条规定执行。
集中建设的保障性住房应当配置物业服务经营性用房，收益用于补充物业费。具体配置标准由市人民政府制定。
-/

/- 第二款保障性住房物业服务经营性用房和收益用途。集中建设的保障性住房应当配置物业服务经营性用房，收益用于补充物业费。 -/
def compliesWithServicePremisesRequirements
    (centralized premisesProvided proceedsSupplementFees : Bool) : Bool :=
  !centralized || (premisesProvided && proceedsSupplementFees)

theorem centralizedHousingMeetsBothRequirements
    (premisesProvided proceedsSupplementFees : Bool) :
    compliesWithServicePremisesRequirements true premisesProvided proceedsSupplementFees = true ↔
      premisesProvided = true ∧ proceedsSupplementFees = true := by
  simp [compliesWithServicePremisesRequirements]

example : compliesWithServicePremisesRequirements true true true = true := by decide
example : compliesWithServicePremisesRequirements true true false = false := by decide
example : compliesWithServicePremisesRequirements true false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市住宅区物业管理条例»
