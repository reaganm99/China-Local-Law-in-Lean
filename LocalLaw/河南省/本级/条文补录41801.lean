import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第三十四条（节选）　无偿献血者享受下列优惠：（一）献血量累计不满八百毫升的，献血后五年以内，本人临床用血时，免费使用本人献血量三倍的血液；
无偿献血者本人第一档费用待遇
-/
-- 无偿献血者本人第一档费用待遇。限累计不满八百毫升且献血后五年以内，按外部核定的本人献血量计算免费额度，不涉及采集或临床用量。
def feeEntitlement_0b11df94ac09_34 (ownClinicalUse withinFiveYears : Bool) (totalDonated individualDonation freeAmount : Nat) : Bool :=
  ownClinicalUse && withinFiveYears && decide (totalDonated < 800) && freeAmount == 3 * individualDonation
theorem rule_0b11df94ac09_34 : feeEntitlement_0b11df94ac09_34 true true 799 200 600 = true ∧ feeEntitlement_0b11df94ac09_34 true true 800 200 600 = false := by decide
example : feeEntitlement_0b11df94ac09_34 true true 799 200 600 = true := by decide
example : feeEntitlement_0b11df94ac09_34 true true 700 300 900 = true := by decide
example : feeEntitlement_0b11df94ac09_34 true true 800 200 600 = false := by decide
example : feeEntitlement_0b11df94ac09_34 true false 700 200 600 = false := by decide
example : feeEntitlement_0b11df94ac09_34 true true 799 200 200 = false := by decide

end LocalLaw.Supplement
