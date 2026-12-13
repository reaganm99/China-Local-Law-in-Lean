import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第二十条（节选）　应当报告所在地军事设施管理单位，
分项核对（属地报告缺项）
-/
-- 限第二款所指活动，核对是否欠缺向所在地管理单位的报告，不涉及设施细节或后续审批。
def appliesTo_aa4864d0c08a_20 (coveredActivity reportedToLocalManager : Bool) : Bool :=
  coveredActivity && !reportedToLocalManager
theorem rule_aa4864d0c08a_20 (coveredActivity reportedToLocalManager : Bool) :
    appliesTo_aa4864d0c08a_20 coveredActivity reportedToLocalManager = true ↔ coveredActivity = true ∧ reportedToLocalManager = false := by
  simp [appliesTo_aa4864d0c08a_20]
example : appliesTo_aa4864d0c08a_20 true false = true := by decide
example : appliesTo_aa4864d0c08a_20 true true = false := by decide
example : appliesTo_aa4864d0c08a_20 false true = false := by decide
example : appliesTo_aa4864d0c08a_20 false false = false := by decide

end LocalLaw.Supplement
