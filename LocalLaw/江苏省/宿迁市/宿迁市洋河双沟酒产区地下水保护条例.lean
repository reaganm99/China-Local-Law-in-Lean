import Std

/- 《宿迁市洋河双沟酒产区地下水保护条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市洋河双沟酒产区地下水保护条例»

/- 原文
第十三条　市、有关县（区）人民政府应当对酒产区地下水保护规划的实施情况定期组织监督检查和评估。
-/

/- 酒产区地下水保护规划实施情况的定期监督检查和评估。在市政府或有关县（区）政府的适用范围内，必须同时定期组织监督检查和评估 -/
def periodicReviewSatisfied (isResponsibleGovernment inspections assessments : Prop) : Prop :=
  isResponsibleGovernment → inspections ∧ assessments

theorem periodicReview_satisfies_requirement {isResponsibleGovernment inspections assessments : Prop}
    (hInspections : inspections) (hAssessments : assessments) :
    periodicReviewSatisfied isResponsibleGovernment inspections assessments :=
  fun _ => ⟨hInspections, hAssessments⟩

example : periodicReviewSatisfied True True True :=
  periodicReview_satisfies_requirement trivial trivial

example : ¬ periodicReviewSatisfied True True False := by
  intro h
  exact (h trivial).2

/- 原文
第十六条　酒产区地下水保护区相关区域被划为地下水禁止开采区的，除法律、行政法规另有规定外，禁止取用地下水；被划为地下水限制开采区的，禁止新增取用地下水，并逐步削减地下水取水量。
-/

/- 酒产区地下水保护区内禁止开采区和限制开采区的取水约束。禁止开采区无适用法律或行政法规另有规定时禁止取水；限制开采区禁止新增取水并逐步削减取水量 -/
def groundwaterZoneCompliant
    (prohibitedArea restrictedArea legalException taking newTaking gradualReduction : Prop) : Prop :=
  (prohibitedArea → ¬ legalException → ¬ taking) ∧
  (restrictedArea → ¬ newTaking ∧ gradualReduction)

theorem groundwaterZone_constraints_follow
    {prohibitedArea restrictedArea legalException taking newTaking gradualReduction : Prop}
    (h : groundwaterZoneCompliant prohibitedArea restrictedArea legalException taking
      newTaking gradualReduction) :
    (prohibitedArea ∧ ¬ legalException → ¬ taking) ∧
    (restrictedArea → ¬ newTaking) ∧ (restrictedArea → gradualReduction) :=
  ⟨fun hArea => h.1 hArea.1 hArea.2, fun hArea => (h.2 hArea).1, fun hArea => (h.2 hArea).2⟩

example : ¬ groundwaterZoneCompliant True False False True False False := by
  intro h
  exact h.1 trivial (fun hException => hException) trivial

example : ¬ groundwaterZoneCompliant False True False True False False := by
  intro h
  exact (h.2 trivial).2

example : groundwaterZoneCompliant True False True True False False :=
  ⟨fun _ hNoException => False.elim (hNoException trivial), fun hArea => False.elim hArea⟩

end LocalLaw.«江苏省».«宿迁市».«宿迁市洋河双沟酒产区地下水保护条例»
