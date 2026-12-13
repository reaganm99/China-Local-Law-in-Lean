import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第三十一条（节选）　保护群众，保卫生产。
分项核对（群众和生产保障）
-/
-- 限民兵、预备役部队担负本条第三项的战时任务，只核对保护群众、保卫生产两项是否均已落实。
def appliesTo_44d0d7093bf8_31 (withinClause protectsPublic protectsProduction : Bool) : Bool :=
  withinClause && (protectsPublic && protectsProduction)
theorem rule_44d0d7093bf8_31 (withinClause protectsPublic protectsProduction : Bool) :
    appliesTo_44d0d7093bf8_31 withinClause protectsPublic protectsProduction = true ↔ withinClause = true ∧ (protectsPublic = true ∧ protectsProduction = true) := by
  simp [appliesTo_44d0d7093bf8_31]
example : appliesTo_44d0d7093bf8_31 true true true = true := by decide
example : appliesTo_44d0d7093bf8_31 true true false = false := by decide
example : appliesTo_44d0d7093bf8_31 true false true = false := by decide
example : appliesTo_44d0d7093bf8_31 true false false = false := by decide
example : appliesTo_44d0d7093bf8_31 false true true = false := by decide
example : appliesTo_44d0d7093bf8_31 false true false = false := by decide

end LocalLaw.Supplement
