import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第八十七条（节选）　业主缴存的维修资金属于全体业主所有；从公有住房售房款中提取的维修资金属于公有住房售房单位所有。
维修资金来源对应所有权
-/
-- 核对单笔资金来源和主张的权属是否对应一项明示配对。款源及主张各自按单一类别提供。
def repairFundTitle_8fbd45f5ed53_87 (ownerDeposit extractedPublicSale allOwners publicSeller : Bool) : Bool :=
  (ownerDeposit && allOwners) || (extractedPublicSale && publicSeller)
theorem rule_8fbd45f5ed53_87 : repairFundTitle_8fbd45f5ed53_87 true false true false = true ∧ repairFundTitle_8fbd45f5ed53_87 true false false true = false := by decide
example : repairFundTitle_8fbd45f5ed53_87 true false true false = true := by decide
example : repairFundTitle_8fbd45f5ed53_87 true false false true = false := by decide
example : repairFundTitle_8fbd45f5ed53_87 false true true false = false := by decide
example : repairFundTitle_8fbd45f5ed53_87 false false true true = false := by decide

end LocalLaw.Supplement
