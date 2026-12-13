import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第二十八条（节选）　（二）凭有效的检疫证明、畜禽标识接收动物；
分项核对（接收凭证不全）
-/
-- 限动物定点或集中屠宰场所接收动物时缺少有效检疫证明或畜禽标识的第二项情形。
def appliesTo_3e6731c08208_28 (designatedOrCentralSite receivesAnimal validCertificate livestockIdentification : Bool) : Bool :=
  designatedOrCentralSite && (receivesAnimal && (!validCertificate || !livestockIdentification))
theorem rule_3e6731c08208_28 (designatedOrCentralSite receivesAnimal validCertificate livestockIdentification : Bool) :
    appliesTo_3e6731c08208_28 designatedOrCentralSite receivesAnimal validCertificate livestockIdentification = true ↔ designatedOrCentralSite = true ∧ (receivesAnimal = true ∧ (validCertificate = false ∨ livestockIdentification = false)) := by
  simp [appliesTo_3e6731c08208_28]
example : appliesTo_3e6731c08208_28 true true true false = true := by decide
example : appliesTo_3e6731c08208_28 true true false true = true := by decide
example : appliesTo_3e6731c08208_28 true true false false = true := by decide
example : appliesTo_3e6731c08208_28 true true true true = false := by decide
example : appliesTo_3e6731c08208_28 true false true true = false := by decide
example : appliesTo_3e6731c08208_28 true false true false = false := by decide
example : appliesTo_3e6731c08208_28 true false false true = false := by decide
example : appliesTo_3e6731c08208_28 true false false false = false := by decide

end LocalLaw.Supplement
