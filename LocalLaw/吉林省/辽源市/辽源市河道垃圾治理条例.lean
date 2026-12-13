import Std

/- 《辽源市河道垃圾治理条例》
辽源市人民代表大会常务委员会 · 索引公布日 2026-10-14，施行日 2026-10-14
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市河道垃圾治理条例»

/- 原文
第二十三条　违反本条例规定，造成水污染或者环境污染的，由县级以上人民政府生态环境主管部门根据有关法律、法规予以处罚。
-/

/- 违反条例并造成污染时的生态环境主管部门处罚管辖。仅刻画本条对违反条例并造成水污染或环境污染的案件指定的部门、层级及对有关法律法规的引用。 -/
def environmentalPenaltyReferral
    (violated causedWaterPollution causedEnvironmentalPollution
      countyOrAbove environmentalAuthority underRelevantLaws : Bool) : Prop :=
  violated = true ∧
    (causedWaterPollution = true ∨ causedEnvironmentalPollution = true) ∧
    countyOrAbove = true ∧ environmentalAuthority = true ∧ underRelevantLaws = true

theorem violation_causing_pollution_triggers_environmental_penalty_referral
    (violated causedWaterPollution causedEnvironmentalPollution : Bool)
    (violation : violated = true)
    (pollution : causedWaterPollution = true ∨ causedEnvironmentalPollution = true) :
    environmentalPenaltyReferral violated causedWaterPollution
      causedEnvironmentalPollution true true true :=
  ⟨violation, pollution, rfl, rfl, rfl⟩

example : environmentalPenaltyReferral true false true true true true := by
  unfold environmentalPenaltyReferral
  decide

example : ¬ environmentalPenaltyReferral true true false false true true := by
  unfold environmentalPenaltyReferral
  decide

example : ¬ environmentalPenaltyReferral false true false true true true := by
  unfold environmentalPenaltyReferral
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市河道垃圾治理条例»
