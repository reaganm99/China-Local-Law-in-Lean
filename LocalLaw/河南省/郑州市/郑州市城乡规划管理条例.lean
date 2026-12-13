import Std

/- 《郑州市城乡规划管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市城乡规划管理条例»

/- 原文
第八十六条　规划许可前的公示、专家评审、听证时间不计入规划许可的办理时限。
-/

/- 办理时限扣除。审批前公示、专家评审及听证不计入。一件案件的每个时间单位以一个互斥程序类别标记，避免重复扣除。 -/
inductive PlanningPermitTime where
  | priorPublicNotice | priorExpertReview | priorHearing | ordinaryProcessing
def countsForPlanningPermit : PlanningPermitTime → Bool
  | .ordinaryProcessing => true
  | _ => false
def planningPermitCountedDays (dailyStages : List PlanningPermitTime) : Nat :=
  (dailyStages.filter countsForPlanningPermit).length
theorem excludesPrePermitProcessTime (dailyStages : List PlanningPermitTime) :
    planningPermitCountedDays (.priorPublicNotice :: .priorExpertReview :: .priorHearing :: dailyStages) =
      planningPermitCountedDays dailyStages := by
  rfl
example : planningPermitCountedDays [.priorPublicNotice, .ordinaryProcessing, .priorHearing] = 1 := by decide
example : planningPermitCountedDays [.priorPublicNotice, .priorExpertReview, .priorHearing] ≠ 3 := by decide

end LocalLaw.«河南省».«郑州市».«郑州市城乡规划管理条例»
