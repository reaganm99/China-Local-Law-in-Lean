import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第十八条（节选）　民族乡的乡长由建立民族乡的少数民族公民担任。
民族乡乡长资格
-/
-- 仅核对应属于建立该民族乡的少数民族，不覆盖其他任职条件。
def appliesTo_9b97a36c3f65_18 (citizen belongsToFoundingMinority : Bool) : Bool :=
  citizen && belongsToFoundingMinority
theorem rule_9b97a36c3f65_18 : appliesTo_9b97a36c3f65_18 true true = true ∧ appliesTo_9b97a36c3f65_18 false true = false := by decide
example : appliesTo_9b97a36c3f65_18 true true = true := by decide
example : appliesTo_9b97a36c3f65_18 false true = false := by decide
example : appliesTo_9b97a36c3f65_18 true false = false := by decide

end LocalLaw.Supplement
