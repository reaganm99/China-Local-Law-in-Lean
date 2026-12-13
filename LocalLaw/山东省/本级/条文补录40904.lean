import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第八条（节选）　用药人应当从药品上市许可持有人或者具有相应药品生产、经营资格的企业购进药品，但购进没有实施审批管理的中药材除外。
购药来源合规分支
-/
-- 限非除外中药材的购药事项，许可持有人或具有相应资格的企业。
def appliesTo_e5fa8420741b_8 (unregulatedHerbs marketingHolder qualifiedProducer qualifiedDistributor : Bool) : Bool :=
  !unregulatedHerbs && (marketingHolder || qualifiedProducer || qualifiedDistributor)
theorem rule_e5fa8420741b_8 : appliesTo_e5fa8420741b_8 false false false true = true ∧ appliesTo_e5fa8420741b_8 true false false true = false := by decide
example : appliesTo_e5fa8420741b_8 false false false true = true := by decide
example : appliesTo_e5fa8420741b_8 false false true false = true := by decide
example : appliesTo_e5fa8420741b_8 false true false false = true := by decide
example : appliesTo_e5fa8420741b_8 true false false true = false := by decide
example : appliesTo_e5fa8420741b_8 false false false false = false := by decide

end LocalLaw.Supplement
