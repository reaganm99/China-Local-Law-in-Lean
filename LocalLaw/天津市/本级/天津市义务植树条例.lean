import Std

/- 《天津市义务植树条例》
天津市人民代表大会常务委员会 · 索引公布日 2010-09-25，施行日 2010-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
-/

namespace LocalLaw.«天津市».«天津市义务植树条例»

/- 原文
第四条　本条例所称适龄公民，是指年满11岁至60岁的男性公民和年满11岁至55岁的女性公民。但丧失劳动能力的除外。
-/

/- 适龄公民的年龄界限和劳动能力例外。使用周岁及劳动能力状态判断，男性上限六十周岁、女性五十五周岁。 -/
def treePlantingAgeEligible (age : Nat) (male lostWorkCapacity : Bool) : Prop :=
  lostWorkCapacity = false ∧ 11 ≤ age ∧ age ≤ (if male then 60 else 55)

theorem female_over_upper_age_ineligible (age : Nat) (lostWorkCapacity : Bool)
    (above : 55 < age) : ¬ treePlantingAgeEligible age false lostWorkCapacity := by
  intro eligible
  have upper : age ≤ 55 := eligible.2.2
  omega

example : treePlantingAgeEligible 60 true false := by
  unfold treePlantingAgeEligible
  decide

example : ¬ treePlantingAgeEligible 55 false true := by
  unfold treePlantingAgeEligible
  decide

/- 原文
第二十四条　不完成下达的义务植树任务，又拒不缴纳绿化费的单位，由义务植树主管部门处以应缴绿化费数额三倍以下罚款。
-/

/- 单位未完成义务植树任务且拒缴绿化费的罚款上限。同时核对任务完成和拒缴状态，并以应缴费的三倍限定罚款。 -/
def plantingFineWithinArticle (completed refusesPayment : Bool) (fee fine : Nat) : Prop :=
  completed = false ∧ refusesPayment = true ∧ fine ≤ 3 * fee

theorem fine_above_three_times_fee_excluded (completed refusesPayment : Bool)
    (fee fine : Nat) (above : 3 * fee < fine) :
    ¬ plantingFineWithinArticle completed refusesPayment fee fine := by
  intro admissible
  exact Nat.not_lt_of_ge admissible.2.2 above

example : plantingFineWithinArticle false true 100 300 := by
  unfold plantingFineWithinArticle
  decide

example : ¬ plantingFineWithinArticle false false 100 200 := by
  unfold plantingFineWithinArticle
  decide

end LocalLaw.«天津市».«天津市义务植树条例»
