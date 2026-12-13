import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第三十条（节选）　公安机关应当在依法查清双方当事人身份关系、查明家庭暴力事实的情形下，出具告诫书，并向加害人宣读告诫书内容，由其在告诫书上签名。
告诫书出具的两项前提
-/
-- 限公安机关依法查清双方身份关系并查明事实的情形。
def appliesTo_056e36bc6b07_30 (relationshipVerified domesticViolenceEstablished : Bool) : Bool :=
  relationshipVerified && domesticViolenceEstablished
theorem rule_056e36bc6b07_30 : appliesTo_056e36bc6b07_30 true true = true ∧ appliesTo_056e36bc6b07_30 false true = false := by decide
example : appliesTo_056e36bc6b07_30 true true = true := by decide
example : appliesTo_056e36bc6b07_30 false true = false := by decide
example : appliesTo_056e36bc6b07_30 true false = false := by decide

end LocalLaw.Supplement
