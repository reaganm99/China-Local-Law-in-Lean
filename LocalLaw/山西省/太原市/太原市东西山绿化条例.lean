import Std

/- 《太原市东西山绿化条例》
太原市人民代表大会常务委员会 · 施行日 2006-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
-/

namespace LocalLaw.«山西省».«太原市».«太原市东西山绿化条例»

/- 原文
第十一条　绿化东西山是本市全民义务植树的组成部分。
市人民政府应当安排本市市区的适龄公民（除丧失劳动能力者外）每人每年在东西山植树造林基地完成不少于两株的义务植树任务。
-/

/- 市区公民年度任务。市区适龄且未丧失劳动能力的公民应由市政府安排在东西山基地完成每年至少两株的任务 -/
def annualTaskAtBaseOk (urban eligible lostCapacity atBase : Bool) (trees : Nat) : Prop :=
  (urban && eligible && !lostCapacity) = true → atBase = true ∧ 2 ≤ trees

theorem annualTaskAtBase (trees : Nat) (h : annualTaskAtBaseOk true true false true trees) :
    2 ≤ trees :=
  (h rfl).2

example : annualTaskAtBaseOk true true false true 2 := by unfold annualTaskAtBaseOk; decide
example : ¬ annualTaskAtBaseOk true true false true 1 := by unfold annualTaskAtBaseOk; decide
example : annualTaskAtBaseOk true true true false 0 := by unfold annualTaskAtBaseOk; decide

/- 原文
第十五条　凡符合绿化规划，在条件许可的范围内，并在规定期限完成造林绿化任务，林草覆盖率不低于80%的绿化单位和个人，可以兴办种植、养殖、加工、旅游、服务等养林企业。
-/

/- 养林企业设立条件。同时检查规划、许可条件、完成期限和覆盖率 -/
def forestryEnterpriseEligible (plan conditions onTime : Bool) (coveragePercent : Nat) : Prop :=
  plan = true ∧ conditions = true ∧ onTime = true ∧ 80 ≤ coveragePercent

theorem coverageBelowThreshold (plan conditions onTime : Bool) (coverage : Nat)
    (h : coverage < 80) : ¬ forestryEnterpriseEligible plan conditions onTime coverage :=
  fun eligible => Nat.not_le_of_lt h eligible.2.2.2

example : forestryEnterpriseEligible true true true 80 := by unfold forestryEnterpriseEligible; decide
example : ¬ forestryEnterpriseEligible true true true 79 := by unfold forestryEnterpriseEligible; decide
example : ¬ forestryEnterpriseEligible true true false 80 := by unfold forestryEnterpriseEligible; decide

end LocalLaw.«山西省».«太原市».«太原市东西山绿化条例»
