import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第二十六条（节选）　小餐饮不得经营裱花蛋糕、生食水产品以及国家和省、设区的市规定禁止经营的其他食品。
小餐饮不得经营的类别
-/
-- 城市禁止范围限设区的市。仅判断本条经营限制。
def appliesTo_9ca261700e48_26 (smallCatering decoratedCake rawAquatic nationalBan provincialBan cityBan : Bool) : Bool :=
  smallCatering && (decoratedCake || rawAquatic || nationalBan || provincialBan || cityBan)
theorem rule_9ca261700e48_26 : appliesTo_9ca261700e48_26 true false false false false true = true ∧ appliesTo_9ca261700e48_26 false false false false false true = false := by decide
example : appliesTo_9ca261700e48_26 true false false false false true = true := by decide
example : appliesTo_9ca261700e48_26 true false false false true false = true := by decide
example : appliesTo_9ca261700e48_26 true false false true false false = true := by decide
example : appliesTo_9ca261700e48_26 true false true false false false = true := by decide
example : appliesTo_9ca261700e48_26 true true false false false false = true := by decide
example : appliesTo_9ca261700e48_26 false false false false false true = false := by decide
example : appliesTo_9ca261700e48_26 true false false false false false = false := by decide

end LocalLaw.Supplement
