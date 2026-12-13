import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第二十一条（节选）　非煤矿山企业不得使用国家和省明令淘汰、禁止使用的技术工艺、设备。
被明令淘汰的技术与设备
-/
-- 限非煤矿山企业使用国家和省明令淘汰或禁止使用的技术工艺或设备。
def appliesTo_9a6a6185dab3_21 (nonCoalMine technology equipment explicitlyObsolete prohibited inUse : Bool) : Bool :=
  nonCoalMine && (technology || equipment) && (explicitlyObsolete || prohibited) && inUse
theorem rule_9a6a6185dab3_21 : appliesTo_9a6a6185dab3_21 true false true false true true = true ∧ appliesTo_9a6a6185dab3_21 false false true false true true = false := by decide
example : appliesTo_9a6a6185dab3_21 true false true false true true = true := by decide
example : appliesTo_9a6a6185dab3_21 true false true true false true = true := by decide
example : appliesTo_9a6a6185dab3_21 true true false false true true = true := by decide
example : appliesTo_9a6a6185dab3_21 true true false true false true = true := by decide
example : appliesTo_9a6a6185dab3_21 false false true false true true = false := by decide
example : appliesTo_9a6a6185dab3_21 true false false false true true = false := by decide
example : appliesTo_9a6a6185dab3_21 true false true false false true = false := by decide
example : appliesTo_9a6a6185dab3_21 true false true false true false = false := by decide

end LocalLaw.Supplement
