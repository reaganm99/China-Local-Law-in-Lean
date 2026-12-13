import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第十六条（节选）　做好狂犬病患者的隔离、监护工作，
分项核对（照护职责）
-/
-- 仅译条文所列两项职责是否均已履行，患者认定和履行事实由外部给定，不涉及诊疗措施。
def appliesTo_875c5f4972a4_16 (withinScope isolation care : Bool) : Bool :=
  withinScope && (isolation && care)
theorem rule_875c5f4972a4_16 (withinScope isolation care : Bool) :
    appliesTo_875c5f4972a4_16 withinScope isolation care = true ↔ withinScope = true ∧ (isolation = true ∧ care = true) := by
  simp [appliesTo_875c5f4972a4_16]
example : appliesTo_875c5f4972a4_16 true true true = true := by decide
example : appliesTo_875c5f4972a4_16 true true false = false := by decide
example : appliesTo_875c5f4972a4_16 true false true = false := by decide
example : appliesTo_875c5f4972a4_16 true false false = false := by decide
example : appliesTo_875c5f4972a4_16 false true true = false := by decide
example : appliesTo_875c5f4972a4_16 false true false = false := by decide

end LocalLaw.Supplement
