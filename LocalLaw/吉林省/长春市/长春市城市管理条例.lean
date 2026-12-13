import Std

/- 《长春市城市管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2020-04-03，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
-/

namespace LocalLaw.«吉林省».«长春市».«长春市城市管理条例»

/- 原文
第二十二条　临时占道管理，应当达到下列要求：
1.  无擅自占道堆放物料，设置地桩、地锁等障碍物；
2.  无擅自占道经营；
（三）经批准的临时占道，到期及时清理现场，恢复原状。
-/

/- 经批准临时占道的到期恢复。经批准的临时占道，到期后应及时清理现场并恢复原状。 -/
def compliantTemporaryOccupation (approved expired cleanedPromptly restored : Bool) : Prop :=
  approved = true → expired = true → cleanedPromptly = true ∧ restored = true

theorem expired_approved_occupation_requires_restoration
    (approved expired cleanedPromptly restored : Bool)
    (hApproved : approved = true) (hExpired : expired = true)
    (compliant : compliantTemporaryOccupation approved expired cleanedPromptly restored) :
    cleanedPromptly = true ∧ restored = true :=
  compliant hApproved hExpired

example : compliantTemporaryOccupation true true true true := by
  unfold compliantTemporaryOccupation
  decide
example : ¬ compliantTemporaryOccupation true true true false := by
  unfold compliantTemporaryOccupation
  decide

/- 原文
第二十七条　清除冰雪管理，应当达到下列要求：
1.  明确清除区域责任人；
2.  清除后无积冰、无残雪；
（三）主要街路小雪一日内清除完毕，中雪、大雪三日内清除完毕。
-/

/- 主要街路清除小雪、中雪、大雪的期限。主要街路小雪一日内清除完毕，中雪、大雪三日内清除完毕。 -/
inductive Snowfall where
  | light | moderate | heavy
  deriving DecidableEq

def withinMainRoadSnowDeadline (fall : Snowfall) (elapsedDays : Nat) : Prop :=
  match fall with
  | .light => elapsedDays ≤ 1
  | .moderate | .heavy => elapsedDays ≤ 3

theorem snow_removal_after_first_day (fall : Snowfall) (elapsedDays : Nat)
    (lateForLight : 1 < elapsedDays) (timely : withinMainRoadSnowDeadline fall elapsedDays) :
    (fall = .moderate ∨ fall = .heavy) ∧ elapsedDays ≤ 3 := by
  cases fall with
  | light => exact False.elim (Nat.not_le_of_lt lateForLight timely)
  | moderate => exact ⟨Or.inl rfl, timely⟩
  | heavy => exact ⟨Or.inr rfl, timely⟩

example : withinMainRoadSnowDeadline .heavy 3 := by
  change 3 ≤ 3
  decide
example : ¬ withinMainRoadSnowDeadline .light 2 := by
  change ¬ (2 ≤ 1)
  decide

end LocalLaw.«吉林省».«长春市».«长春市城市管理条例»
