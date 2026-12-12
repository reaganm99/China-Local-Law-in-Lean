import Std

/- 《新疆维吾尔自治区城镇供热条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区城镇供热条例»

/- 原文
第十四条　供热经营许可证有效期届满需要延续的，供热单位应当在有效期届满三十日前向发证机关提出申请。发证机关应当根据供热单位的申请，在供热经营许可证有效期届满前作出是否准予延续的决定；逾期未作决定的，视为准予延续。
-/

/- 供热经营许可延续程序。延续申请应至少提前三十日提出；发证机关逾期未作决定的，视为准予延续。 -/
def timelyRenewalApplication (daysBeforeExpiry : Nat) : Prop :=
  30 ≤ daysBeforeExpiry

def deemedRenewed (validRenewalApplication decisionByExpiry : Bool) : Prop :=
  validRenewalApplication = true ∧ decisionByExpiry = false

theorem timelyApplicationWithoutDecisionDeemedRenewed :
    timelyRenewalApplication 30 ∧ deemedRenewed true false := by
  exact ⟨by unfold timelyRenewalApplication; decide, ⟨rfl, rfl⟩⟩

example : ¬ timelyRenewalApplication 29 := by
  unfold timelyRenewalApplication
  decide

example : ¬ deemedRenewed true true := by
  unfold deemedRenewed
  decide

/- 原文
第二十四条　供热价格实行政府定价或者政府指导价。
州、市（地）人民政府（行政公署），县（市）人民政府应当遵循合理补偿成本、促进节约用热、坚持公平负担的原则，根据供热成本、当地经济社会发展水平合理确定和调整供热价格；供热价格不足以补偿正常的供热成本但又不能及时调整的，设区的市、县（市）人民政府可以对供热单位给予补贴。
确定和调整供热价格应当依法依规履行听取社会意见等程序，并应当定期进行成本监审，确保供热价格科学透明。
-/

/- 供热价格补贴条件。设区的市、县（市）政府在供热价格不足以补偿正常成本且不能及时调整时，可以给予供热单位补贴。 -/
def heatSubsidyCondition (coversNormalCosts canAdjustInTime : Bool) : Prop :=
  coversNormalCosts = false ∧ canAdjustInTime = false

theorem timelyAdjustmentPrecludesSubsidyCondition (coversNormalCosts : Bool) :
    ¬ heatSubsidyCondition coversNormalCosts true := by
  intro condition
  cases condition.2

example : heatSubsidyCondition false false := ⟨rfl, rfl⟩

example : ¬ heatSubsidyCondition true false := by
  unfold heatSubsidyCondition
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区城镇供热条例»
