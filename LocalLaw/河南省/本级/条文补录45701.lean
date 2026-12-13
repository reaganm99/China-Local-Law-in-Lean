import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第二条（节选）　本条例所称非医学需要的胎儿性别鉴定和选择性别人工终止妊娠，是指除怀疑胎儿可能有伴性遗传病外，所进行的胎儿性别鉴定和选择性别人工终止妊娠。
非医学需要的性别鉴定与终止妊娠定义
-/
-- 仅核对本条例定义的范围，伴性遗传病疑虑由外部认定，不推导医学建议或许可。
def appliesTo_009fc2d4fca4_2 (fetalSexIdentification sexSelectiveTermination suspectedSexLinkedCondition : Bool) : Bool :=
  (fetalSexIdentification || sexSelectiveTermination) && !suspectedSexLinkedCondition
theorem rule_009fc2d4fca4_2 : appliesTo_009fc2d4fca4_2 false true false = true ∧ appliesTo_009fc2d4fca4_2 false false false = false := by decide
example : appliesTo_009fc2d4fca4_2 false true false = true := by decide
example : appliesTo_009fc2d4fca4_2 true false false = true := by decide
example : appliesTo_009fc2d4fca4_2 false false false = false := by decide
example : appliesTo_009fc2d4fca4_2 false true true = false := by decide

end LocalLaw.Supplement
