import Std

/- 《三明市城市扬尘污染防治条例》
三明市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
-/

namespace LocalLaw.«福建省».«三明市».«三明市城市扬尘污染防治条例»

/- 原文
第二十四条　市、县（市、区）人民政府应当将扬尘污染应急措施纳入污染天气应急方案。根据应急需要，责令有关施工单位停止土石方作业、建（构）筑物爆破或者拆除作业以及其他可能加重大气污染的施工活动。采取应急措施应当事先告知相关单位和个人。
-/

/- 扬尘应急措施的纳入与事前告知。市、县（市、区）人民政府应将扬尘应急措施纳入污染天气应急方案。采取应急措施前应告知相关单位和个人。 -/
def dustEmergencyAdministration
    (includedInPlan measureTaken unitsNotifiedInAdvance individualsNotifiedInAdvance : Bool) : Prop :=
  includedInPlan = true ∧
    (measureTaken = true → unitsNotifiedInAdvance = true ∧ individualsNotifiedInAdvance = true)

theorem applied_dust_emergency_measure_requires_prior_notice
    (includedInPlan measureTaken unitsNotified individualsNotified : Bool)
    (hTaken : measureTaken = true)
    (hCompliant : dustEmergencyAdministration includedInPlan measureTaken unitsNotified individualsNotified) :
    unitsNotified = true ∧ individualsNotified = true :=
  hCompliant.2 hTaken

example : dustEmergencyAdministration true false false false := by
  unfold dustEmergencyAdministration
  decide

example : ¬ dustEmergencyAdministration true true true false := by
  unfold dustEmergencyAdministration
  decide

end LocalLaw.«福建省».«三明市».«三明市城市扬尘污染防治条例»


/- 《三明市城市扬尘污染防治条例》
三明市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
-/

namespace LocalLaw.«福建省».«三明市».«三明市城市扬尘污染防治条例».Extra14

/- 原文
第十四条　建（构）筑物拆除施工，除按照第十一条规定外，还应当遵守下列扬尘污染防治规定：
（一）城市主干道、景观地区、繁华区域的拆除工程设置防护排架并外挂双层密目式安全网；
（二）采取择时、湿法作业，拆除过程中持续加压洒水或喷淋；
（三）需要采取爆破拆除作业的，在作业区外围采取洒水、喷湿等抑尘措施，并在作业的三日前以公告等形式告知周围单位和居民。
气象预报风速达到五级以上时，应当停止建（构）筑物爆破或者拆除作业。
-/

/- 节选第十四条首款第二项及第二款中普通拆除作业部分。普通拆除须择时并采取湿法，拆除过程中须持续加压洒水或持续喷淋；气象预报风速达到五级以上须停止普通拆除。 -/
def ordinaryDemolitionDustWork (selectedTime wetWork continuousPressurizedWater
    continuousSpraying : Bool) : Bool :=
  selectedTime && wetWork && (continuousPressurizedWater || continuousSpraying)

def mustStopOrdinaryDemolition (forecastWindLevel : Nat) : Bool :=
  decide (5 ≤ forecastWindLevel)

theorem fiveIsFirstForecastStopLevel (wind : Nat) :
    mustStopOrdinaryDemolition wind = true ↔ 5 ≤ wind := by
  simp [mustStopOrdinaryDemolition]

example : ordinaryDemolitionDustWork true true false true = true := by decide
example : ordinaryDemolitionDustWork true true false false = false := by decide
example : mustStopOrdinaryDemolition 5 = true := by decide
example : mustStopOrdinaryDemolition 4 = false := by decide

end LocalLaw.«福建省».«三明市».«三明市城市扬尘污染防治条例».Extra14
