import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第八十条（节选）　退回的基金退回原医疗保障基金财政专户；罚款、没收的违法所得依法上缴国库。
医疗保障基金与罚没款项归集
-/
-- 核对单笔资金的类型和应缴账户。款项及收款账户按各自的唯一分类输入。
def fundDestination_270edf5e71bd_80 (fundReturned fine confiscatedIncome originalAccount treasury : Bool) : Bool :=
  (fundReturned && originalAccount) || ((fine || confiscatedIncome) && treasury)
theorem rule_270edf5e71bd_80 : fundDestination_270edf5e71bd_80 true false false true false = true ∧ fundDestination_270edf5e71bd_80 true false false false true = false := by decide
example : fundDestination_270edf5e71bd_80 true false false true false = true := by decide
example : fundDestination_270edf5e71bd_80 true false false false true = false := by decide
example : fundDestination_270edf5e71bd_80 false true false true false = false := by decide
example : fundDestination_270edf5e71bd_80 false false true true false = false := by decide

end LocalLaw.Supplement
