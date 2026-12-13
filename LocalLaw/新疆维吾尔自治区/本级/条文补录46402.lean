import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第二十八条（节选）　设置人民防空警报设施的建筑物权属发生变更的，应当向所在地的县（市、区）人民防空主管部门办理备案手续。
分项核对（权属变更备案缺项）
-/
-- 限该类建筑物权属变更时未向所在地县级人民防空主管部门办理备案的情形。
def appliesTo_5696afbbb09f_28 (coveredBuilding ownershipChange filingAtLocalAuthority : Bool) : Bool :=
  coveredBuilding && (ownershipChange && !filingAtLocalAuthority)
theorem rule_5696afbbb09f_28 (coveredBuilding ownershipChange filingAtLocalAuthority : Bool) :
    appliesTo_5696afbbb09f_28 coveredBuilding ownershipChange filingAtLocalAuthority = true ↔ coveredBuilding = true ∧ (ownershipChange = true ∧ filingAtLocalAuthority = false) := by
  simp [appliesTo_5696afbbb09f_28]
example : appliesTo_5696afbbb09f_28 true true false = true := by decide
example : appliesTo_5696afbbb09f_28 true true true = false := by decide
example : appliesTo_5696afbbb09f_28 true false true = false := by decide
example : appliesTo_5696afbbb09f_28 true false false = false := by decide
example : appliesTo_5696afbbb09f_28 false true true = false := by decide
example : appliesTo_5696afbbb09f_28 false true false = false := by decide

end LocalLaw.Supplement
