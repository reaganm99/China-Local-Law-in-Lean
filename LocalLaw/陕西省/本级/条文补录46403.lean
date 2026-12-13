import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第二十三条（节选）　生产以农药为原药的卫生杀灭病媒生物药品，需进行农药登记和取得农药生产许可证。
分项核对（登记许可缺项）
-/
-- 仅译本条第二句所指生产情形欠缺农药登记或农药生产许可证的分支，是否属于本类由外部核实。
def appliesTo_ac633ebc2004_23 (withinCategory registration license : Bool) : Bool :=
  withinCategory && (!registration || !license)
theorem rule_ac633ebc2004_23 (withinCategory registration license : Bool) :
    appliesTo_ac633ebc2004_23 withinCategory registration license = true ↔ withinCategory = true ∧ (registration = false ∨ license = false) := by
  simp [appliesTo_ac633ebc2004_23]
example : appliesTo_ac633ebc2004_23 true true false = true := by decide
example : appliesTo_ac633ebc2004_23 true false true = true := by decide
example : appliesTo_ac633ebc2004_23 true false false = true := by decide
example : appliesTo_ac633ebc2004_23 true true true = false := by decide
example : appliesTo_ac633ebc2004_23 false true true = false := by decide
example : appliesTo_ac633ebc2004_23 false true false = false := by decide
example : appliesTo_ac633ebc2004_23 false false true = false := by decide
example : appliesTo_ac633ebc2004_23 false false false = false := by decide

end LocalLaw.Supplement
