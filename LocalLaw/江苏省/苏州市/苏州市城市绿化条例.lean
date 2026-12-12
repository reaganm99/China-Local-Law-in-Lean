import Std

/- 《苏州市城市绿化条例》
苏州市人民代表大会常务委员会 · 索引公布日 2022-12-06，施行日 2023-03-12
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市城市绿化条例»

/- 原文
第十六条　建设工程项目的附属绿化工程，应当与主体工程同时规划、同时建设、同时完成。附属绿化工程确因季节原因或者其他不可抗力因素不能同时完成的，完成绿化的时间不得迟于主体工程建成后的第一个绿化季节。
-/

/- 建设工程项目的附属绿化工程。应当同步规划、建设和完成；确因季节或其他不可抗力无法同步完成的，最迟在主体工程建成后的第一个绿化季节完成。 -/
def greeningScheduleCompliant (plannedTogether builtTogether completedTogether
    seasonalObstacle otherForceMajeure completedByFirstGreeningSeason : Bool) : Bool :=
  plannedTogether && builtTogether &&
    (completedTogether ||
      ((seasonalObstacle || otherForceMajeure) && completedByFirstGreeningSeason))

theorem late_completion_fails_even_with_exception (plannedTogether builtTogether
    seasonalObstacle otherForceMajeure : Bool) :
    greeningScheduleCompliant plannedTogether builtTogether false seasonalObstacle
      otherForceMajeure false = false := by
  simp [greeningScheduleCompliant]

example : greeningScheduleCompliant true true false true false true = true := by decide
example : greeningScheduleCompliant true true false false false true = false := by decide

/- 原文
第三十七条　违反本条例第十六条规定，附属绿化工程未按期完成的，由城市绿化行政主管部门责令限期完成；逾期不完成的，按照未完成建设的绿地建设预算费用的一倍以上三倍以下处以罚款。
-/

/- 附属绿化工程违反第十六条未按期完成。先由城市绿化行政主管部门责令限期完成，责令期限届满仍不完成的，处未完成建设的绿地建设预算费用一倍以上三倍以下罚款。 -/
def greeningFinePermitted (originalDeadlineMissed orderOverdueAndIncomplete : Bool)
    (unfinishedBudget fine : Nat) : Prop :=
  originalDeadlineMissed = true ∧ orderOverdueAndIncomplete = true ∧
    unfinishedBudget ≤ fine ∧ fine ≤ 3 * unfinishedBudget

theorem no_fine_before_order_is_overdue (unfinishedBudget fine : Nat) :
    ¬ greeningFinePermitted true false unfinishedBudget fine := by
  simp [greeningFinePermitted]

example : greeningFinePermitted true true 100 300 := by
  unfold greeningFinePermitted
  decide
example : ¬ greeningFinePermitted true true 100 301 := by
  unfold greeningFinePermitted
  decide

end LocalLaw.«江苏省».«苏州市».«苏州市城市绿化条例»
