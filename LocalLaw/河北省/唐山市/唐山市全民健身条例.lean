import Std

/- 《唐山市全民健身条例》
唐山市人民代表大会常务委员会 · 索引公布日 2006-04-03，施行日 2006-07-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市全民健身条例»

/- 原文
第八条　每年六月十日所在的周为本市“全民健身周”，在健身周内，市、县（市）区应当开展全民健身宣传教育并结合本地实际举办相关健身活动。
-/

/- 全民健身周。六月十日所在周，市、县（市）区应同时开展宣传教育并举办符合当地实际的健身活动。 -/
def FitnessWeekCompliant (inFitnessWeek localAuthority education localActivity : Bool) : Prop :=
  inFitnessWeek = true ∧ localAuthority = true →
    education = true ∧ localActivity = true

theorem educationAloneInsufficientDuringFitnessWeek :
    ¬ FitnessWeekCompliant true true true false := by
  intro compliant
  exact Bool.noConfusion (compliant ⟨rfl, rfl⟩).2

example : FitnessWeekCompliant true true true true := by
  unfold FitnessWeekCompliant
  decide

example : ¬ FitnessWeekCompliant true true false true := by
  unfold FitnessWeekCompliant
  decide

/- 原文
第十一条　市级综合性运动会每四年举办一次，县（市）区综合性运动会每两年举办一次。
工人、农民、少数民族、青少年、残疾人等特定人群的市级综合性运动会应当每四年举办一次。
乡镇和街道可以根据本地情况不定期举办多种形式的运动会。
-/

/- 综合性运动会定期举办。市级综合性运动会及特定人群市级综合性运动会的周期均为四年，县（市）区综合性运动会的周期为两年。 -/
inductive GamesCategory where
  | city | cityForSpecificGroups | county

def GamesPeriodMatches (category : GamesCategory) (years : Nat) : Prop :=
  match category with
  | .city | .cityForSpecificGroups => years = 4
  | .county => years = 2

theorem cityAndCountyPeriodsDiffer (years : Nat) :
    ¬ (GamesPeriodMatches .city years ∧ GamesPeriodMatches .county years) := by
  intro periods
  have cityPeriod : years = 4 := periods.1
  have countyPeriod : years = 2 := periods.2
  have distinctPeriods : (4 : Nat) ≠ 2 := by decide
  exact distinctPeriods (cityPeriod.symm.trans countyPeriod)

example : GamesPeriodMatches .cityForSpecificGroups 4 := by
  unfold GamesPeriodMatches
  decide

example : ¬ GamesPeriodMatches .county 4 := by
  unfold GamesPeriodMatches
  decide

end LocalLaw.«河北省».«唐山市».«唐山市全民健身条例»
