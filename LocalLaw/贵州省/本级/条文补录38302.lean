import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第十六条（节选）　除法律、法规另有规定或者涉及国家秘密等情形外,政务服务事项应当纳入在线政务服务平台办理,实现政务服务事项全流程网上办理，方便申请人在线咨询、预约、申请、办理、查询和评价。
政务服务全流程网上办理
-/
-- 核对一般纳入在线政务服务平台的范围，其他例外须依法核定。
def appliesTo_8c04426c8c57_16 (governmentService legalOverride stateSecret otherException : Bool) : Bool :=
  governmentService && !legalOverride && !stateSecret && !otherException
theorem rule_8c04426c8c57_16 : appliesTo_8c04426c8c57_16 true false false false = true ∧ appliesTo_8c04426c8c57_16 false false false false = false := by decide
example : appliesTo_8c04426c8c57_16 true false false false = true := by decide
example : appliesTo_8c04426c8c57_16 false false false false = false := by decide
example : appliesTo_8c04426c8c57_16 true true false false = false := by decide
example : appliesTo_8c04426c8c57_16 true false true false = false := by decide
example : appliesTo_8c04426c8c57_16 true false false true = false := by decide

end LocalLaw.Supplement
