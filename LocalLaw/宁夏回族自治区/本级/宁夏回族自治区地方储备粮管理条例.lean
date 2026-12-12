import Std

/- 《宁夏回族自治区地方储备粮管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2023-08-02，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区地方储备粮管理条例»

/- 原文
第十一条　自治区人民政府根据国家规定，结合自治区经济社会发展和人口变化情况，确定和调整自治区储备粮规模和品种。自治区发展改革、粮食和储备行政管理部门应当会同财政部门提出自治区储备粮规模、品种和总体布局方案，每三至五年核定一次，报自治区人民政府批准后实施。
-/

/- 自治区储备粮规模、品种和总体布局方案核定实施。以整年表示核定间隔，三至五年核定一次，须经自治区人民政府批准后实施。 -/
def regionalPlanReview (years : Nat) (governmentApproved : Prop) : Prop :=
  3 ≤ years ∧ years ≤ 5 ∧ governmentApproved

theorem six_year_interval_outside_review_cycle (governmentApproved : Prop) :
    ¬ regionalPlanReview 6 governmentApproved :=
  fun h => (by decide : ¬ (6 ≤ 5)) h.2.1

example : regionalPlanReview 3 True := by simp [regionalPlanReview]

example : ¬ regionalPlanReview 5 False := by simp [regionalPlanReview]

/- 原文
第二十八条　储备粮原粮轮换出库后，轮换架空期不得超过四个月；因特殊情况超过四个月的，应当报请县级以上人民政府粮食和储备行政管理部门批准，最多可以延长二个月，延长期内承储主体不享受保管费用补贴。
-/

/- 原粮轮换出库后的架空期及保管费用补贴。以整月表示架空期，通常不超过四个月。特殊情况经有权粮食和储备行政管理部门批准可延长至六个月，延长期内不享受保管费用补贴。 -/
def rotationVacancyRequirements (months : Nat)
    (special approved extensionSubsidized : Prop) : Prop :=
  months ≤ 4 ∨
    (4 < months ∧ months ≤ 6 ∧ special ∧ approved ∧ ¬ extensionSubsidized)

theorem extended_vacancy_conditions (months : Nat) (special approved extensionSubsidized : Prop)
    (extended : 4 < months)
    (h : rotationVacancyRequirements months special approved extensionSubsidized) :
    months ≤ 6 ∧ special ∧ approved ∧ ¬ extensionSubsidized :=
  h.elim (fun within => False.elim (Nat.not_le_of_gt extended within)) And.right

example : rotationVacancyRequirements 6 True True False := by
  simp [rotationVacancyRequirements]

example : ¬ rotationVacancyRequirements 6 True True True := by
  simp [rotationVacancyRequirements]

example : ¬ rotationVacancyRequirements 7 True True False := by
  simp [rotationVacancyRequirements]

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区地方储备粮管理条例»
