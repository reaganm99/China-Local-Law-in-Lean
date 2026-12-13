import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第十九条（节选）　可能危及军用通信线路安全的，应当通知有关单位采取防范措施。
分项核对（通知义务缺项）
-/
-- 仅译管理单位发现条文明列活动且可能危及线路安全而未通知有关单位的情形，不判定具体风险。
def appliesTo_aa4864d0c08a_19 (responsibleManager observesListedActivity riskEstablished notified : Bool) : Bool :=
  responsibleManager && (observesListedActivity && (riskEstablished && !notified))
theorem rule_aa4864d0c08a_19 (responsibleManager observesListedActivity riskEstablished notified : Bool) :
    appliesTo_aa4864d0c08a_19 responsibleManager observesListedActivity riskEstablished notified = true ↔ responsibleManager = true ∧ (observesListedActivity = true ∧ (riskEstablished = true ∧ notified = false)) := by
  simp [appliesTo_aa4864d0c08a_19]
example : appliesTo_aa4864d0c08a_19 true true true false = true := by decide
example : appliesTo_aa4864d0c08a_19 true true true true = false := by decide
example : appliesTo_aa4864d0c08a_19 true true false true = false := by decide
example : appliesTo_aa4864d0c08a_19 true true false false = false := by decide
example : appliesTo_aa4864d0c08a_19 true false true true = false := by decide
example : appliesTo_aa4864d0c08a_19 true false true false = false := by decide

end LocalLaw.Supplement
