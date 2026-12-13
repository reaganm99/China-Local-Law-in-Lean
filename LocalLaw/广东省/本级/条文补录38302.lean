import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第六十七条（节选）　[司法鉴定机构、司法鉴定人在受到停业处罚期限内，或者本条例规定的不得开展执业活动期间，实施鉴定执业活动的，依法吊销许可证件。
司法鉴定许可吊销的期间条件
-/
-- 判定在停业处罚期或者本条例禁业期间实施鉴定执业所触发的吊证情形。
def appliesTo_30a0141263f9_67 (institution practitioner suspensionPeriod otherBarredPeriod practiced : Bool) : Bool :=
  (institution || practitioner) && (suspensionPeriod || otherBarredPeriod) && practiced
theorem rule_30a0141263f9_67 : appliesTo_30a0141263f9_67 false true false true true = true ∧ appliesTo_30a0141263f9_67 false false false true true = false := by decide
example : appliesTo_30a0141263f9_67 false true false true true = true := by decide
example : appliesTo_30a0141263f9_67 false true true false true = true := by decide
example : appliesTo_30a0141263f9_67 true false false true true = true := by decide
example : appliesTo_30a0141263f9_67 true false true false true = true := by decide
example : appliesTo_30a0141263f9_67 false false false true true = false := by decide
example : appliesTo_30a0141263f9_67 false true false false true = false := by decide
example : appliesTo_30a0141263f9_67 false true false true false = false := by decide

end LocalLaw.Supplement
