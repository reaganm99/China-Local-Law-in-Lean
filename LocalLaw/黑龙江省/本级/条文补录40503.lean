import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第二十二条（节选）　承包方未履行承包合同义务，有下列行为之一的，根据情节轻重，发包方有权对承包方进行批评教育，索赔经济损失，直至收回发包项目:\（一）对承包资源进行破坏性、掠夺性生产或放弃经营的;\（二）对承包的生产设备、设施、机具和其它生产资料，使用管理不当，造成损坏或丢失的;\（三）对承包的耕地未按承包合同规定投入，造成土地肥力下降或荒芜的;\（四）有能力按承包合同规定交纳承包款和产品而拒不交纳的;\（五）擅自转包承包项目给发包方造成损失的。
承包合同未履行的第一类情形
-/
-- 仅适用于承包资源的破坏性或掠夺性生产或放弃经营，不预定处理结果。
def appliesTo_0df572eb6a0a_22 (unfulfilled destructive predatory abandoned : Bool) : Bool :=
  unfulfilled && (destructive || predatory || abandoned)
theorem rule_0df572eb6a0a_22 : appliesTo_0df572eb6a0a_22 true false false true = true ∧ appliesTo_0df572eb6a0a_22 false false false true = false := by decide
example : appliesTo_0df572eb6a0a_22 true false false true = true := by decide
example : appliesTo_0df572eb6a0a_22 true false true false = true := by decide
example : appliesTo_0df572eb6a0a_22 true true false false = true := by decide
example : appliesTo_0df572eb6a0a_22 false false false true = false := by decide
example : appliesTo_0df572eb6a0a_22 true false false false = false := by decide

end LocalLaw.Supplement
