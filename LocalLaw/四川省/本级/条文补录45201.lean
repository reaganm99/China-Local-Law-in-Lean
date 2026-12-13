import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第十三条（节选）　局部地区发生植物检疫对象的，应划为疫区，并采取封锁、消灭措施，防止植物检疫对象传出。疫区内的种子、苗木及其他繁殖材料和应施检疫的植物、植物产品，限制在疫区内种植、使用，禁止运出疫区。发生地区已比较普遍的，则应将未发生地区划为保护区，防止植物检疫对象传入。
植物检疫相关区划的保护区分支
-/
-- 仅译第三句，发生地区已比较普遍时将未发生地区划为保护区，两项认定取自外部。
def appliesTo_e3255757ff90_13 (occurrenceWidespread noLocalOccurrence : Bool) : Bool :=
  occurrenceWidespread && noLocalOccurrence
theorem rule_e3255757ff90_13 : appliesTo_e3255757ff90_13 true true = true ∧ appliesTo_e3255757ff90_13 false true = false := by decide
example : appliesTo_e3255757ff90_13 true true = true := by decide
example : appliesTo_e3255757ff90_13 false true = false := by decide
example : appliesTo_e3255757ff90_13 true false = false := by decide

end LocalLaw.Supplement
