import Std

/- 《盐城市安全生产条例》
盐城市人民代表大会常务委员会 · 索引公布日 2020-10-09，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市安全生产条例»

/- 原文
第九条　市、县（市、区）人民政府及其有关部门对在改善安全生产条件、防止和减少生产安全事故、参加抢险救护、报告重大事故隐患、举报安全生产违法行为、研究和推广安全生产科学技术和先进管理经验等方面取得显著成绩的单位和个人，应当给予奖励。
-/

/- 市、县（市、区）人民政府及其有关部门的奖励职责。单位或者个人须在条文所列等领域取得显著成绩。 -/
inductive SafetyRecognitionRecipient where
  | organization | individual | other

def safetyRecognitionRequired (recipient : SafetyRecognitionRecipient)
    (coveredAchievementField significantAchievement : Bool) : Bool :=
  match recipient with
  | .organization | .individual => coveredAchievementField && significantAchievement
  | .other => false

theorem safetyRecognitionRequiresAllConditions (recipient : SafetyRecognitionRecipient)
    (covered significant : Bool) :
    safetyRecognitionRequired recipient covered significant = true ↔
    (recipient = .organization ∨ recipient = .individual) ∧
      (covered = true ∧ significant = true) := by
  cases recipient <;> simp [safetyRecognitionRequired]

example : safetyRecognitionRequired .organization true true = true := rfl
example : safetyRecognitionRequired .individual true false = false := rfl

/- 原文
第五十五条　市、县（市、区）人民政府及其负有安全生产监督管理职责的部门，镇人民政府、街道办事处以及开发区、工业园区、港区等功能区的管理机构应当针对可能发生的生产安全事故的特点和危害，进行风险辨识和评估，制定相应的生产安全事故应急救援预案，每年至少组织一次生产安全事故应急救援演练，并对本行政区域内重点生产经营单位生产安全事故应急救援演练进行抽查。
-/

/- 政府及有关监管部门等机构的年度应急救援管理职责。用风险辨识及评估、制定相应预案、每年至少一次演练和重点生产经营单位演练抽查表示履职状态。 -/
def annualEmergencyDutiesMet (riskIdentifiedAndAssessed planAdopted : Bool)
    (annualDrills : Nat) (keyUnitDrillsSpotChecked : Bool) : Bool :=
  riskIdentifiedAndAssessed && planAdopted &&
    decide (1 ≤ annualDrills) && keyUnitDrillsSpotChecked

theorem annualEmergencyDutiesRequireSpotChecks
    (risk plan : Bool) (drills : Nat) :
    annualEmergencyDutiesMet risk plan drills false = false := by
  simp [annualEmergencyDutiesMet]

example : annualEmergencyDutiesMet true true 1 true = true := rfl
example : annualEmergencyDutiesMet true true 0 true = false := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市安全生产条例»
