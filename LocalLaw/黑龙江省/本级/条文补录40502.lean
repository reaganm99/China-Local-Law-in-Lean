import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第八条（节选）　发包方式除按政策规定已经承包给农户的耕地外，可采用招标、投标的形式进行。
招投标发包方式的排除条件
-/
-- 判断是否命中除外范围。
def appliesTo_0df572eb6a0a_8 (farmland alreadyContractedToHouseholds underPolicy : Bool) : Bool :=
  farmland && alreadyContractedToHouseholds && underPolicy
theorem rule_0df572eb6a0a_8 : appliesTo_0df572eb6a0a_8 true true true = true ∧ appliesTo_0df572eb6a0a_8 false true true = false := by decide
example : appliesTo_0df572eb6a0a_8 true true true = true := by decide
example : appliesTo_0df572eb6a0a_8 false true true = false := by decide
example : appliesTo_0df572eb6a0a_8 true false true = false := by decide
example : appliesTo_0df572eb6a0a_8 true true false = false := by decide

end LocalLaw.Supplement
