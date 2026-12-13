import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第二十七条（节选）　医疗机构配制制剂应当取得《医疗机构制剂许可证》和医疗机构制剂批准文号，并遵守国家的相关管理规定。法律对配制中药制剂另有规定的，从其规定。
医疗机构制剂的通常许可要求
-/
-- 法律对中药制剂另有规定时不适用此一般分支，核对两项许可凭据及管理要求。
def appliesTo_85d358200c7f_27 (preparingInstitution specialStatutoryRule permit approvalNumber nationalRulesObserved : Bool) : Bool :=
  preparingInstitution && !specialStatutoryRule && permit && approvalNumber && nationalRulesObserved
theorem rule_85d358200c7f_27 : appliesTo_85d358200c7f_27 true false true true true = true ∧ appliesTo_85d358200c7f_27 false false true true true = false := by decide
example : appliesTo_85d358200c7f_27 true false true true true = true := by decide
example : appliesTo_85d358200c7f_27 false false true true true = false := by decide
example : appliesTo_85d358200c7f_27 true true true true true = false := by decide
example : appliesTo_85d358200c7f_27 true false false true true = false := by decide
example : appliesTo_85d358200c7f_27 true false true false true = false := by decide
example : appliesTo_85d358200c7f_27 true false true true false = false := by decide

end LocalLaw.Supplement
