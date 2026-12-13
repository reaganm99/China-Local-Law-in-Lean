import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第二十七条（节选）　依法需要实施检疫的林产品，应当附具检疫合格证明。
分项核对（检疫凭证缺项）
-/
-- 仅译依法需要检疫的林产品未附具检疫合格证明的情形。
def appliesTo_cf7acbb8e847_27 (forestProduct quarantineRequired hasCertificate : Bool) : Bool :=
  forestProduct && (quarantineRequired && !hasCertificate)
theorem rule_cf7acbb8e847_27 (forestProduct quarantineRequired hasCertificate : Bool) :
    appliesTo_cf7acbb8e847_27 forestProduct quarantineRequired hasCertificate = true ↔ forestProduct = true ∧ (quarantineRequired = true ∧ hasCertificate = false) := by
  simp [appliesTo_cf7acbb8e847_27]
example : appliesTo_cf7acbb8e847_27 true true false = true := by decide
example : appliesTo_cf7acbb8e847_27 true true true = false := by decide
example : appliesTo_cf7acbb8e847_27 true false true = false := by decide
example : appliesTo_cf7acbb8e847_27 true false false = false := by decide
example : appliesTo_cf7acbb8e847_27 false true true = false := by decide
example : appliesTo_cf7acbb8e847_27 false true false = false := by decide

end LocalLaw.Supplement
