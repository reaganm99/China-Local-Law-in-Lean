import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第二十四条（节选）　在保持道地种性前提下，鼓励利用现代科学技术进行保护种类的种质资源创新、品种复壮、品种改良等培育活动。
分项核对（道地种性与保护种类）
-/
-- 只译受鼓励的保护种类培育活动，须保持道地种性并采用现代科学技术，活动类别由外部按列举核定。
def appliesTo_9a527fc6e3f4_24 (preservesLocalTraits protectedType modernTechnology listedActivity : Bool) : Bool :=
  preservesLocalTraits && (protectedType && (modernTechnology && listedActivity))
theorem rule_9a527fc6e3f4_24 (preservesLocalTraits protectedType modernTechnology listedActivity : Bool) :
    appliesTo_9a527fc6e3f4_24 preservesLocalTraits protectedType modernTechnology listedActivity = true ↔ preservesLocalTraits = true ∧ (protectedType = true ∧ (modernTechnology = true ∧ listedActivity = true)) := by
  simp [appliesTo_9a527fc6e3f4_24]
example : appliesTo_9a527fc6e3f4_24 true true true true = true := by decide
example : appliesTo_9a527fc6e3f4_24 true true true false = false := by decide
example : appliesTo_9a527fc6e3f4_24 true true false true = false := by decide
example : appliesTo_9a527fc6e3f4_24 true true false false = false := by decide
example : appliesTo_9a527fc6e3f4_24 true false true true = false := by decide
example : appliesTo_9a527fc6e3f4_24 true false true false = false := by decide

end LocalLaw.Supplement
