import Std

/-!
《九江市历史建筑保护条例》 · 2019年5月28日通过，2019年7月26日江西省人大常委会批准，2019年8月15日公布
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3

第13条　历史建筑名录应及时向社会公布，公布后应在三十个工作日内于历史建筑显著位置设置保护标志并建立档案。

模型适用于市、县（市）人民政府。及时公布、设置位置是否显著由外部核定。
保护标志设置和档案建立所用时间，以自名录公布之日起经过的工作日数表示。
-/

namespace LocalLaw.«江西省».«九江市».«历史建筑保护»

/- 原文 · 第十三条（全文）
第十三条  市、县（市）人民政府应当及时向社会公布历史建筑名录，并自公布之日起三十个工作日内，在历史建筑显著位置设置保护标志，建立档案。
-/
def meetsPublicationAndProtectionRequirements (publishedPromptly markerVisible : Bool)
    (markerWorkdays archiveWorkdays : Nat) : Prop :=
  publishedPromptly = true ∧ markerVisible = true ∧ markerWorkdays ≤ 30 ∧ archiveWorkdays ≤ 30

theorem marker_after_thirty_workdays_precludes_compliance (publishedPromptly markerVisible : Bool)
    (markerWorkdays archiveWorkdays : Nat) (late : 30 < markerWorkdays) :
    ¬ meetsPublicationAndProtectionRequirements publishedPromptly markerVisible markerWorkdays
      archiveWorkdays := by
  intro meets
  exact Nat.not_lt_of_ge meets.2.2.1 late

example : meetsPublicationAndProtectionRequirements true true 30 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true true 31 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true true 30 31 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true false 30 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

end LocalLaw.«江西省».«九江市».«历史建筑保护»
