import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第十二条（节选）　经营者在商品或者包装上，不得采用下列手段，对商品质量标志、产地等作引人误解的虚假表示：（一）伪造或者冒用认证标志、名优标志等质量标志；
商品标志虚假表示的首项
-/
-- 限第一项认证或名优等质量标志。
def appliesTo_3d6bc906a97c_12 (operator onProduct onPackaging misleading forgedMark misappropriatedMark : Bool) : Bool :=
  operator && (onProduct || onPackaging) && misleading && (forgedMark || misappropriatedMark)
theorem rule_3d6bc906a97c_12 : appliesTo_3d6bc906a97c_12 true false true true false true = true ∧ appliesTo_3d6bc906a97c_12 false false true true false true = false := by decide
example : appliesTo_3d6bc906a97c_12 true false true true false true = true := by decide
example : appliesTo_3d6bc906a97c_12 true false true true true false = true := by decide
example : appliesTo_3d6bc906a97c_12 true true false true false true = true := by decide
example : appliesTo_3d6bc906a97c_12 true true false true true false = true := by decide
example : appliesTo_3d6bc906a97c_12 false false true true false true = false := by decide
example : appliesTo_3d6bc906a97c_12 true false false true false true = false := by decide
example : appliesTo_3d6bc906a97c_12 true false true false false true = false := by decide
example : appliesTo_3d6bc906a97c_12 true false true true false false = false := by decide

end LocalLaw.Supplement
