import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第二十四条（节选）　禁止使用后的实验动物流入消费市场。
已使用实验动物进入市场的禁令
-/
-- 限已经使用的实验动物和消费市场两个要件同时具备。
def appliesTo_ffc39548f648_24 (usedExperimentalAnimal entersConsumerMarket : Bool) : Bool :=
  usedExperimentalAnimal && entersConsumerMarket
theorem rule_ffc39548f648_24 : appliesTo_ffc39548f648_24 true true = true ∧ appliesTo_ffc39548f648_24 false true = false := by decide
example : appliesTo_ffc39548f648_24 true true = true := by decide
example : appliesTo_ffc39548f648_24 false true = false := by decide
example : appliesTo_ffc39548f648_24 true false = false := by decide

end LocalLaw.Supplement
