import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第十七条（节选）　野外（室外）使用国家规定的Ⅰ类、Ⅱ类、Ⅲ类放射源，运输国家规定的一类、二类放射性物品的单位，应当建立放射源或者放射性物品运输在线监控系统。
分项核对（监控系统设置义务）
-/
-- 两类主体分别按原文中不同分类的适用范围独立认定，仅译适用单位未建立相应系统的情形，技术内容另计。
def appliesTo_a693e8884dc3_17 (listedOutdoorUse listedTransport establishedRequiredSystem : Bool) : Bool :=
  (listedOutdoorUse || listedTransport) && !establishedRequiredSystem
theorem rule_a693e8884dc3_17 (listedOutdoorUse listedTransport establishedRequiredSystem : Bool) :
    appliesTo_a693e8884dc3_17 listedOutdoorUse listedTransport establishedRequiredSystem = true ↔ (listedOutdoorUse = true ∨ listedTransport = true) ∧ establishedRequiredSystem = false := by
  simp [appliesTo_a693e8884dc3_17]
example : appliesTo_a693e8884dc3_17 true true false = true := by decide
example : appliesTo_a693e8884dc3_17 true false false = true := by decide
example : appliesTo_a693e8884dc3_17 false true false = true := by decide
example : appliesTo_a693e8884dc3_17 true true true = false := by decide
example : appliesTo_a693e8884dc3_17 true false true = false := by decide
example : appliesTo_a693e8884dc3_17 false true true = false := by decide
example : appliesTo_a693e8884dc3_17 false false true = false := by decide
example : appliesTo_a693e8884dc3_17 false false false = false := by decide

end LocalLaw.Supplement
