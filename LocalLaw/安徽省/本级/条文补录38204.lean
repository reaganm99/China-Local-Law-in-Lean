import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第四十九条（节选）　建筑区划内的道路，属于业主共有，但是属于城镇公共道路的除外。建筑区划内的绿地，属于业主共有，但是属于城镇公共绿地或者明示属于个人的除外。
建筑区划内道路和绿地共有
-/
-- 道路和绿地按实际类别二选一，核对适用业主共有的分支，未处理其他公共场所。
def appliesTo_4e5abe519af4_49 (insideZone road publicRoad green publicGreen expressPrivate : Bool) : Bool :=
  insideZone && ((road && !publicRoad) || (green && !publicGreen && !expressPrivate))
theorem rule_4e5abe519af4_49 : appliesTo_4e5abe519af4_49 true false false true false false = true ∧ appliesTo_4e5abe519af4_49 false false false true false false = false := by decide
example : appliesTo_4e5abe519af4_49 true false false true false false = true := by decide
example : appliesTo_4e5abe519af4_49 true true false false false false = true := by decide
example : appliesTo_4e5abe519af4_49 false false false true false false = false := by decide
example : appliesTo_4e5abe519af4_49 true false false false false false = false := by decide
example : appliesTo_4e5abe519af4_49 true true true false false false = false := by decide
example : appliesTo_4e5abe519af4_49 true false false true true false = false := by decide
example : appliesTo_4e5abe519af4_49 true false false true false true = false := by decide

end LocalLaw.Supplement
