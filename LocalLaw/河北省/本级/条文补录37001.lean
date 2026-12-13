import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第九条（节选）　乡(镇)域规划期限为十年至十五年，集镇建设规划和村庄建设规划期限为五年至十年。
规划年限因规划类别而异
-/
-- 只核对三类规划的整年期限，两端均包含。
def localPlan_b963c3a0416f_9 (plan : String) (years : Nat) : Bool :=
  (plan == "乡(镇)域" && decide (10 ≤ years ∧ years ≤ 15)) ||
    ((plan == "集镇建设" || plan == "村庄建设") && decide (5 ≤ years ∧ years ≤ 10))
theorem rule_b963c3a0416f_9 : localPlan_b963c3a0416f_9 "乡(镇)域" 15 = true ∧ localPlan_b963c3a0416f_9 "集镇建设" 11 = false := by decide
example : localPlan_b963c3a0416f_9 "乡(镇)域" 15 = true := by decide
example : localPlan_b963c3a0416f_9 "集镇建设" 5 = true := by decide
example : localPlan_b963c3a0416f_9 "村庄建设" 10 = true := by decide
example : localPlan_b963c3a0416f_9 "集镇建设" 11 = false := by decide
example : localPlan_b963c3a0416f_9 "乡(镇)域" 9 = false := by decide
example : localPlan_b963c3a0416f_9 "乡(镇)域" 16 = false := by decide
example : localPlan_b963c3a0416f_9 "村庄建设" 4 = false := by decide

end LocalLaw.Supplement
