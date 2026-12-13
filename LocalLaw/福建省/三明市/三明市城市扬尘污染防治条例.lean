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
