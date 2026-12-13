import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第四十八条（节选）　关键信息基础设施的运营者应当自行或者委托网络安全服务机构对其网络的安全性和可能存在的风险每年至少进行一次检测评估，并将检测评估情况和改进措施报送相关负责关键信息基础设施安全保护工作的部门。
年度评估与报送
-/
-- 年度评估与报送。限关键信息基础设施运营者，委托须为网络安全服务机构，按同一年度合格评估次数与报给相关负责部门的两项材料判断。
def annualReview_c9b994ca9f88_48 (selfReview commissionedQualifiedService resultsReported improvementsReported : Bool) (checks : Nat) : Bool :=
  (selfReview || commissionedQualifiedService) && decide (1 ≤ checks) && resultsReported && improvementsReported
theorem rule_c9b994ca9f88_48 : annualReview_c9b994ca9f88_48 true false true true 1 = true ∧ annualReview_c9b994ca9f88_48 false false true true 1 = false := by decide
example : annualReview_c9b994ca9f88_48 true false true true 1 = true := by decide
example : annualReview_c9b994ca9f88_48 false true true true 2 = true := by decide
example : annualReview_c9b994ca9f88_48 false false true true 1 = false := by decide
example : annualReview_c9b994ca9f88_48 true false true true 0 = false := by decide
example : annualReview_c9b994ca9f88_48 false true false true 1 = false := by decide
example : annualReview_c9b994ca9f88_48 false true true false 1 = false := by decide

end LocalLaw.Supplement
