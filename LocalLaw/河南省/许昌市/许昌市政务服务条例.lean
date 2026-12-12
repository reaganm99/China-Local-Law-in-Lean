import Std

/-
《许昌市政务服务条例》 · 2025-10-20公布，自2026-01-01施行
制定机关　许昌市人民代表大会常务委员会
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市政务服务条例»

/- 原文 · 第三十一条（全文）
第三十一条　除法律、法规另有规定外，政务服务部门办理政务服务事项不得收取任何费用。依法需要收取费用的，政务服务部门应当公开收费依据和标准，提供现金、银行卡、电子支付等多元化支付方式，并出具合法收费凭证。
-/

-- 对适用本条的政务服务，charge 表示实际收费。
-- 其余命题分别表示法律或法规规定需要收费、收费依据和标准均已公开、
-- 已提供多元支付方式、已出具合法收费凭证。
def meetsFeeRule (charge legalBasis published multiplePayments lawfulReceipt : Prop) : Prop :=
  charge → legalBasis ∧ published ∧ multiplePayments ∧ lawfulReceipt

theorem chargeRequiresLegalBasis
    {charge legalBasis published multiplePayments lawfulReceipt : Prop}
    (compliant : meetsFeeRule charge legalBasis published multiplePayments lawfulReceipt)
    (charged : charge) : legalBasis :=
  (compliant charged).1

example : meetsFeeRule False False False False False := by simp [meetsFeeRule]
example : meetsFeeRule True True True True True := by simp [meetsFeeRule]
example : ¬ meetsFeeRule True True True True False := by simp [meetsFeeRule]
example : ¬ meetsFeeRule True False True True True :=
  fun compliant => chargeRequiresLegalBasis compliant True.intro

end LocalLaw.«河南省».«许昌市».«许昌市政务服务条例»
