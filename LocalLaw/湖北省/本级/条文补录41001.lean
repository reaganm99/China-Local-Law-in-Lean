import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第十九条（节选）　患者申请人体器官移植手术，其配偶、直系血亲或者三代以内旁系血亲曾经捐献遗体器官的，在同等条件下优先排序。
亲属捐献后的排序条件
-/
-- 亲属捐献后的排序条件。仅译申请移植手术时同等条件下的行政排序，亲属须曾捐献遗体器官，代数由外部给定。
def familyPriority_f66958f37e39_19 (applicant equalConditions donorSpouseOrDirect collateralDonor : Bool) (generations : Nat) : Bool :=
  applicant && equalConditions && (donorSpouseOrDirect || (collateralDonor && decide (1 ≤ generations) && decide (generations ≤ 3)))
theorem rule_f66958f37e39_19 : familyPriority_f66958f37e39_19 true true true false 0 = true ∧ familyPriority_f66958f37e39_19 true true false true 4 = false := by decide
example : familyPriority_f66958f37e39_19 true true true false 0 = true := by decide
example : familyPriority_f66958f37e39_19 true true false true 3 = true := by decide
example : familyPriority_f66958f37e39_19 true true false true 4 = false := by decide
example : familyPriority_f66958f37e39_19 true false true false 0 = false := by decide
example : familyPriority_f66958f37e39_19 true true false false 2 = false := by decide

end LocalLaw.Supplement
