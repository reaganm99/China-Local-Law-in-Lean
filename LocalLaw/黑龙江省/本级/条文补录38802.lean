import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第二条（节选）　农村合作经济承包合同（以下简称承包合同）是农村合作经济组织与承包者之间为实现一定的经济目的，明确相互权利义务而订立的书面协议。
农村合作经济承包合同要素
-/
-- 核对双方主体、特定经济目的、相互权利义务及书面约定。
def appliesTo_0df572eb6a0a_2 (ruralOrganizationAndContractor economicPurpose rightsAndDuties written : Bool) : Bool :=
  ruralOrganizationAndContractor && economicPurpose && rightsAndDuties && written
theorem rule_0df572eb6a0a_2 : appliesTo_0df572eb6a0a_2 true true true true = true ∧ appliesTo_0df572eb6a0a_2 false true true true = false := by decide
example : appliesTo_0df572eb6a0a_2 true true true true = true := by decide
example : appliesTo_0df572eb6a0a_2 false true true true = false := by decide
example : appliesTo_0df572eb6a0a_2 true false true true = false := by decide
example : appliesTo_0df572eb6a0a_2 true true false true = false := by decide
example : appliesTo_0df572eb6a0a_2 true true true false = false := by decide

end LocalLaw.Supplement
