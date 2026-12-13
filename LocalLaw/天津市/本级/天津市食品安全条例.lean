import Std

/- 《天津市食品安全条例》
天津市人民代表大会常务委员会 · 索引公布日 2023-11-29，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
-/

namespace LocalLaw.«天津市».«本级».«天津市食品安全条例»

/- 原文
第九十三条　本条例施行前已经取得的食品小作坊登记证、食品摊贩备案证，在其有效期内继续有效。
-/

/- 新条例施行前的登记备案证件有效期。食品小作坊登记证及摊贩备案证于2024年5月1日施行前已取得的，在其有效期内继续有效；按有效年月日整数传入颁证日 -/
inductive LegacyFoodCredential where
  | workshopRegistration | vendorFiling | other

def legacyFoodCredentialTransition (credential : LegacyFoodCredential)
    (issuedOn : Nat) (stillWithinValidity : Bool) : Bool :=
  stillWithinValidity && decide (issuedOn < 20240501) &&
    match credential with
    | .workshopRegistration | .vendorFiling => true
    | .other => false

theorem previousFoodCredentialsTransitionDate :
    legacyFoodCredentialTransition .workshopRegistration 20240430 true = true ∧
    legacyFoodCredentialTransition .workshopRegistration 20240501 true = false := by decide

example : legacyFoodCredentialTransition .vendorFiling 20240430 true = true := by decide
example : legacyFoodCredentialTransition .vendorFiling 20240430 false = false := by decide

end LocalLaw.«天津市».«本级».«天津市食品安全条例»
