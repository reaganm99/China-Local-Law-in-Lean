import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第二十八条（节选）　保卫生产，维护社会治安。
分项核对（生产与社会秩序）
-/
-- 限民兵、预备役人员担负本条第三项的战时任务，只核对保卫生产、维护社会治安两项是否均已落实。
def appliesTo_36f94840e319_28 (withinClause protectsProduction maintainsOrder : Bool) : Bool :=
  withinClause && (protectsProduction && maintainsOrder)
theorem rule_36f94840e319_28 (withinClause protectsProduction maintainsOrder : Bool) :
    appliesTo_36f94840e319_28 withinClause protectsProduction maintainsOrder = true ↔ withinClause = true ∧ (protectsProduction = true ∧ maintainsOrder = true) := by
  simp [appliesTo_36f94840e319_28]
example : appliesTo_36f94840e319_28 true true true = true := by decide
example : appliesTo_36f94840e319_28 true true false = false := by decide
example : appliesTo_36f94840e319_28 true false true = false := by decide
example : appliesTo_36f94840e319_28 true false false = false := by decide
example : appliesTo_36f94840e319_28 false true true = false := by decide
example : appliesTo_36f94840e319_28 false true false = false := by decide

end LocalLaw.Supplement
