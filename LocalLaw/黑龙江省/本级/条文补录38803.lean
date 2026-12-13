import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第十三条（节选）　发包组织分立或同其他组织合并，以及法定代表人变更，承包合同仍然有效。
发包组织变动后的合同延续
-/
-- 仅就分立、合并或者法定代表人变更本身不影响合同效力作判断。
def appliesTo_0df572eb6a0a_13 (contractInForce division merger representativeChange : Bool) : Bool :=
  contractInForce && (division || merger || representativeChange)
theorem rule_0df572eb6a0a_13 : appliesTo_0df572eb6a0a_13 true false false true = true ∧ appliesTo_0df572eb6a0a_13 false false false true = false := by decide
example : appliesTo_0df572eb6a0a_13 true false false true = true := by decide
example : appliesTo_0df572eb6a0a_13 true false true false = true := by decide
example : appliesTo_0df572eb6a0a_13 true true false false = true := by decide
example : appliesTo_0df572eb6a0a_13 false false false true = false := by decide
example : appliesTo_0df572eb6a0a_13 true false false false = false := by decide

end LocalLaw.Supplement
