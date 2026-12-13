import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第十七条（节选）　禁止非法猎捕、收购、运输和销售农作物害虫天敌（人工饲养的除外），并保护其栖息、繁殖场所。
农作物害虫天敌的保护
-/
-- 限农作物害虫天敌，排除人工饲养者；违法性由外部确认。
def appliesTo_41386f0ad75b_17 (artificiallyRaised unlawful capture purchase transport sell : Bool) : Bool :=
  !artificiallyRaised && unlawful && (capture || purchase || transport || sell)
theorem rule_41386f0ad75b_17 : appliesTo_41386f0ad75b_17 false true false false false true = true ∧ appliesTo_41386f0ad75b_17 true true false false false true = false := by decide
example : appliesTo_41386f0ad75b_17 false true false false false true = true := by decide
example : appliesTo_41386f0ad75b_17 false true false false true false = true := by decide
example : appliesTo_41386f0ad75b_17 false true false true false false = true := by decide
example : appliesTo_41386f0ad75b_17 false true true false false false = true := by decide
example : appliesTo_41386f0ad75b_17 true true false false false true = false := by decide
example : appliesTo_41386f0ad75b_17 false false false false false true = false := by decide
example : appliesTo_41386f0ad75b_17 false true false false false false = false := by decide

end LocalLaw.Supplement
