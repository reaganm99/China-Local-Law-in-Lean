import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第十四条（节选）　军事管理区管理单位以外的人员、车辆、船舶、潜航器等进入军事管理区，应当经军事管理区管理单位批准。
分项核对（批准要件）
-/
-- 仅核对末句所列外部主体进入该款区域时欠缺管理单位批准的情形，批准不等于满足全部要求。
def appliesTo_1e6ac418b375_14 (outsideParty coveredEntry approvalByManager : Bool) : Bool :=
  outsideParty && (coveredEntry && !approvalByManager)
theorem rule_1e6ac418b375_14 (outsideParty coveredEntry approvalByManager : Bool) :
    appliesTo_1e6ac418b375_14 outsideParty coveredEntry approvalByManager = true ↔ outsideParty = true ∧ (coveredEntry = true ∧ approvalByManager = false) := by
  simp [appliesTo_1e6ac418b375_14]
example : appliesTo_1e6ac418b375_14 true true false = true := by decide
example : appliesTo_1e6ac418b375_14 true true true = false := by decide
example : appliesTo_1e6ac418b375_14 true false true = false := by decide
example : appliesTo_1e6ac418b375_14 true false false = false := by decide
example : appliesTo_1e6ac418b375_14 false true true = false := by decide
example : appliesTo_1e6ac418b375_14 false true false = false := by decide

end LocalLaw.Supplement
