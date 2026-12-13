import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第二十二条（节选）　失业前参加生育保险并连续缴费的女职工，在领取失业救济金期间发生的符合规定的生育医疗费用，从生育保险基金中支付。
生育保险基金支付情形
-/
-- 判定给定费用是否符合本条从生育保险基金支付的情形，连续缴费等事实由外部认定。
def fundPays_3dd6d638f74d_22 (femaleWorker insuredBeforeJobLoss paidContinuously duringRelief qualifyingBirthCare : Bool) : Bool :=
  femaleWorker && insuredBeforeJobLoss && paidContinuously && duringRelief && qualifyingBirthCare
theorem rule_3dd6d638f74d_22 : fundPays_3dd6d638f74d_22 true true true true true = true ∧ fundPays_3dd6d638f74d_22 true true true false true = false := by decide
example : fundPays_3dd6d638f74d_22 true true true true true = true := by decide
example : fundPays_3dd6d638f74d_22 true true true false true = false := by decide
example : fundPays_3dd6d638f74d_22 true true false true true = false := by decide
example : fundPays_3dd6d638f74d_22 true true true true false = false := by decide
example : fundPays_3dd6d638f74d_22 true false true true true = false := by decide

end LocalLaw.Supplement
