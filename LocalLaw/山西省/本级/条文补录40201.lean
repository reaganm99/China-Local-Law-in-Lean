import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第六条（节选）　在工程管理范围以外，为保障引黄工程安全运行和正常的维护工作所需要的土地，属于工程保护范围。
引黄工程保护范围的界定
-/
-- 仅处理首句管理范围外土地的保护归属，不计算具体边界。
def appliesTo_8e94426cd2ad_6 (outsideManagement neededForSafeOperationAndMaintenance : Bool) : Bool :=
  outsideManagement && neededForSafeOperationAndMaintenance
theorem rule_8e94426cd2ad_6 : appliesTo_8e94426cd2ad_6 true true = true ∧ appliesTo_8e94426cd2ad_6 false true = false := by decide
example : appliesTo_8e94426cd2ad_6 true true = true := by decide
example : appliesTo_8e94426cd2ad_6 false true = false := by decide
example : appliesTo_8e94426cd2ad_6 true false = false := by decide

end LocalLaw.Supplement
