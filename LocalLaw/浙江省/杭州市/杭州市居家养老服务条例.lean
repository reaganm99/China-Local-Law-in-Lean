import Std

/- 《杭州市居家养老服务条例》
杭州市人民代表大会常务委员会 · 索引公布日 2020-04-08，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市居家养老服务条例»

/- 原文
第十二条　居家养老服务用房应当设置在建筑低层部分，不得设置在地下室、半地下室。二层以上的居家养老服务用房应当设置电梯或者无障碍坡道。
-/

/- 服务用房的楼层与通行设施。用房须位于低层且排除地下室和半地下室，二层及以上须设电梯或者无障碍坡道 -/
def roomCompliant (floor : Nat) (low basement semiBasement lift ramp : Bool) : Prop :=
  low = true ∧ basement = false ∧ semiBasement = false ∧
    (2 ≤ floor → lift = true ∨ ramp = true)

theorem rampRequiredWithoutElevator {floor : Nat} {low basement semiBasement ramp : Bool}
    (upper : 2 ≤ floor) (h : roomCompliant floor low basement semiBasement false ramp) :
    ramp = true := by
  rcases h.2.2.2 upper with lift | ramp
  · cases lift
  · exact ramp

example : roomCompliant 2 true false false false true :=
  ⟨rfl, rfl, rfl, fun _ => Or.inr rfl⟩
example : ¬ roomCompliant 2 true false false false false := by
  intro h
  have bad := rampRequiredWithoutElevator (by decide) h
  cases bad

/- 原文
第十五条　已经建成的住宅小区内的坡道、楼梯扶手、电梯、公厕等与老年人日常生活密切相关的公共设施，不符合国家无障碍设施强制性规范的，市和区、县（市）人民政府应当制定改造计划或者将其纳入老旧小区改造计划并组织实施。
鼓励老年人家庭进行日常生活设施适老化、无障碍改造。
鼓励捐赠和租赁方便老年人出行、上下楼梯、医疗护理及康复等的辅助器具，支持和推进老年人适用产品、技术的研发和应用。
3.  服务供给
-/

/- 第一款所涉已建成住宅小区公共设施改造。已建小区内与老年人日常生活密切相关的公共设施未达到强制规范时，应安排改造计划并组织实施 -/
def retrofitDutyMet
    (built relevant meetsStandard newPlan included implemented : Bool) : Prop :=
  built = true ∧ relevant = true ∧ meetsStandard = false →
    (newPlan = true ∨ included = true) ∧ implemented = true

theorem existingPlanAndImplementationSuffice {built relevant meetsStandard newPlan : Bool} :
    retrofitDutyMet built relevant meetsStandard newPlan true true :=
  fun _ => ⟨Or.inr rfl, rfl⟩

example : retrofitDutyMet true true false false true true :=
  existingPlanAndImplementationSuffice
example : ¬ retrofitDutyMet true true false false true false := by
  intro h
  have bad := (h ⟨rfl, rfl, rfl⟩).2
  cases bad

end LocalLaw.«浙江省».«杭州市».«杭州市居家养老服务条例»


/- 《杭州市居家养老服务条例》
杭州市人民代表大会常务委员会 · 索引公布日 2020-04-08，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市居家养老服务条例».Extra35

/- 原文
第三十五条　本市定期举办养老护理员技能竞赛，对成绩优秀者予以奖励。
支持优秀养老护理员参加"杭州工匠""五一劳动奖章"等评选。
-/

/- 养老护理技能竞赛奖励条件。市定期举办竞赛，优秀成绩者获奖，优秀护理员获评选支持 -/
def elderCarerCompetitionRewards (elderCarer municipalSkillsCompetition excellentResult excellentCarer recommendedAwardSelection : Bool) : Bool :=
  elderCarer && ((municipalSkillsCompetition && excellentResult) || (excellentCarer && recommendedAwardSelection))

theorem elderCarerCompetitionRewardsBoundary :
    elderCarerCompetitionRewards true true true true true = true ∧ elderCarerCompetitionRewards false true true true true = false := by decide

example : elderCarerCompetitionRewards true true true true true = true := by decide
example : elderCarerCompetitionRewards false true true true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市居家养老服务条例».Extra35
